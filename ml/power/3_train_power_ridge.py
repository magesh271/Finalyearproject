import pandas as pd
import numpy as np
import xgboost as xgb
from sklearn.linear_model import Ridge
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
from sklearn.model_selection import KFold, cross_val_predict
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
    print("MasterRTL - ALIGNED Power ML Training (Stage 1 & 2)")
    print("============================================================")
    
    df = pd.read_csv('power_aligned.csv')
    print(f"Loaded power_aligned.csv: {len(df)} modules from {df['design'].nunique()} designs.")
    
    label_col = 'module_total_power_W'
    feature_cols = [c for c in df.columns if c not in ['design', 'sub_module', label_col]]
    
    X = df[feature_cols].values
    y = df[label_col].values
    
    xgb_m1 = make_pipeline(StandardScaler(), Ridge(alpha=10.0))
    kf = KFold(n_splits=10, shuffle=True, random_state=42)
    
    # 1. Module Level
    y_pred_mod = np.zeros(len(y))
    for train_idx, test_idx in kf.split(X):
        xgb_m1.fit(X[train_idx], y[train_idx])
        y_pred_mod[test_idx] = xgb_m1.predict(X[test_idx])
        
    print("\n[Stage 1] Module-Level Power Model (Ridge Regression - 10-Fold CV)")
    print(f"  R:    {correlation_r(y, y_pred_mod):.4f}")
    print(f"  MAPE: {mape(y, y_pred_mod):.2f}%")
    
    df['pred_module_power'] = y_pred_mod
    
    # 2. Design Level
    design_agg = df.groupby('design').agg({
        'pred_module_power': 'sum',
        label_col: 'sum',
        'total_nodes': 'sum',
    })
    for c in [c for c in feature_cols if c.startswith('num_')]:
        design_agg[c] = df.groupby('design')[c].sum()
        
    design_agg = design_agg.reset_index()
    X_calib = design_agg[[c for c in design_agg.columns if c not in ['design', label_col]]].values
    y_calib = design_agg[label_col].values
    
    xgb_m2 = make_pipeline(StandardScaler(), Ridge(alpha=10.0))
    kf2 = KFold(n_splits=10, shuffle=True, random_state=42)
    
    y_pred_d = np.zeros(len(y_calib))
    for train_idx, test_idx in kf2.split(X_calib):
        xgb_m2.fit(X_calib[train_idx], y_calib[train_idx])
        y_pred_d[test_idx] = xgb_m2.predict(X_calib[test_idx])
        
    print("\n[Stage 2] Design-Level Calibration (Ridge Regression - 10-Fold CV)")
    print(f"  R:    {correlation_r(y_calib, y_pred_d):.4f}")
    print(f"  MAPE: {mape(y_calib, y_pred_d):.2f}%")

if __name__ == '__main__':
    main()
