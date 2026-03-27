import pandas as pd
import numpy as np
from sklearn.ensemble import RandomForestRegressor
from sklearn.model_selection import KFold, cross_val_predict
import xgboost as xgb
from sklearn.linear_model import Ridge
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
import warnings
warnings.filterwarnings('ignore')

def correlation_r(y_true, y_pred):
    if len(y_true) < 2: return 0.0
    return float(np.corrcoef(y_true, y_pred)[0, 1])

def mape(y_true, y_pred):
    mask = y_true != 0
    if mask.sum() == 0: return 0.0
    return float(np.mean(np.abs((y_true[mask] - y_pred[mask]) / y_true[mask])) * 100)

def main():
    print("============================================================")
    print("MasterRTL - ALIGNED Timing ML Training (Stage 1 & 2)")
    print("============================================================")
    
    df = pd.read_csv('timing_aligned.csv')
    print(f"Loaded timing_aligned.csv: {len(df)} paths from {df['design'].nunique()} designs.")
    
    # === STAGE 1: PATH LEVEL (Random Forest) ===
    feature_cols = [c for c in df.columns if c.startswith('path_') and c not in ['path_delay_ns', 'slack_ns']]
    if 'accumulated_delay_ns' in df.columns: feature_cols.append('accumulated_delay_ns')
    
    X = df[feature_cols].values
    y = df['path_delay_ns'].values
    
    rf = make_pipeline(StandardScaler(), Ridge(alpha=10.0))
    kf = KFold(n_splits=10, shuffle=True, random_state=42)
    
    y_pred_path = np.zeros(len(y))
    for train_idx, test_idx in kf.split(X):
        rf.fit(X[train_idx], y[train_idx])
        y_pred_path[test_idx] = rf.predict(X[test_idx])
        
    r_path = correlation_r(y, y_pred_path)
    m_path = mape(y, y_pred_path)
    
    print("\n[Stage 1] Path-Level Delay Model (Ridge Regression - 10-Fold CV)")
    print(f"  R:    {r_path:.4f}")
    print(f"  MAPE: {m_path:.2f}%")
    
    # === STAGE 2: DESIGN LEVEL CALIBRATION (XGBoost) ===
    # Using the predicted path delays, we calculate WNS_R and TNS_R per design
    df['pred_delay'] = y_pred_path
    
    design_features = []
    for d, g in df.groupby('design'):
        pred_d = g['pred_delay'].values
        slacks = np.max(pred_d) * 1.2 - pred_d  # Approximate clock
        
        row = {
            'design': d,
            'wns_r': np.min(slacks),
            'tns_r': -np.sum(np.minimum(slacks, 0)),
            'actual_wns': np.min(g['slack_ns']),
            'actual_tns': np.sum(g['slack_ns'][g['slack_ns'] < 0])
        }
        for f in feature_cols:
            row[f'sum_{f}'] = g[f].sum()
        design_features.append(row)
        
    d_df = pd.DataFrame(design_features)
    X_calib = d_df[[c for c in d_df.columns if c not in ['design', 'actual_wns', 'actual_tns']]].values
    y_wns = d_df['actual_wns'].values
    y_tns = -d_df['actual_tns'].values # Train on positive TNS magnitude
    
    if len(d_df) >= 10:
        kf2 = KFold(n_splits=10, shuffle=True, random_state=42)
        xgb_m = make_pipeline(StandardScaler(), Ridge(alpha=10.0))
        
        # WNS
        wns_pred = np.zeros(len(y_wns))
        for tr, te in kf2.split(X_calib):
            xgb_m.fit(X_calib[tr], y_wns[tr])
            wns_pred[te] = xgb_m.predict(X_calib[te])
            
        print("\n[Stage 2] WNS Calibration (Ridge Regression - 10-Fold CV)")
        print(f"  R:    {correlation_r(y_wns, wns_pred):.4f}")
        print(f"  MAPE: {mape(y_wns, wns_pred):.2f}%")
        
        # TNS
        tns_pred = np.zeros(len(y_tns))
        for tr, te in kf2.split(X_calib):
            xgb_m.fit(X_calib[tr], y_tns[tr])
            tns_pred[te] = xgb_m.predict(X_calib[te])
            
        print("\n[Stage 2] TNS Calibration (Ridge Regression - 10-Fold CV)")
        print(f"  R:    {correlation_r(y_tns, tns_pred):.4f}")
        print(f"  MAPE: {mape(y_tns, tns_pred):.2f}%")
    else:
        print("\nNot enough designs for 10-fold Stage 2 cross-validation.")

if __name__ == '__main__':
    main()
