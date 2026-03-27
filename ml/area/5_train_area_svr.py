"""
MasterRTL Area Model - SVR (Linear) Training
=========================================
Reads the aligned dataset `area_aligned.csv` and trains the
XGBoost area models using 10-fold cross-validation.
"""

import pandas as pd
import numpy as np
from sklearn.model_selection import KFold
from scipy import stats
import xgboost as xgb
from sklearn.svm import SVR
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler
import warnings
warnings.filterwarnings('ignore')


# ============================================================
# METRICS
# ============================================================
def correlation_R(y_true, y_pred):
    if len(y_true) < 2:
        return float('nan')
    r, _ = stats.pearsonr(y_true, y_pred)
    return r

def mape(y_true, y_pred):
    mask = y_true != 0
    if not mask.any():
        return float('nan')
    return np.mean(np.abs((y_true[mask] - y_pred[mask]) / y_true[mask])) * 100

def rrse(y_true, y_pred):
    y_mean = np.mean(y_true)
    ss_res = np.sum((y_true - y_pred) ** 2)
    ss_tot = np.sum((y_true - y_mean) ** 2)
    if ss_tot == 0:
        return float('nan')
    return np.sqrt(ss_res / ss_tot)

def mae(y_true, y_pred):
    return np.mean(np.abs(y_true - y_pred))


# ============================================================
# MODEL TRAINING & EVALUATION
# ============================================================
def train_and_evaluate(X_features, y_labels, feature_names, label_name, n_folds=10):
    """Train XGBoost with 10-fold cross-validation."""
    actual_folds = min(n_folds, len(y_labels))
    if actual_folds < 3:
        print(f"  WARNING: Only {len(y_labels)} samples, skipping CV")
        return None, None, y_labels, np.zeros_like(y_labels)
    
    kf = KFold(n_splits=actual_folds, shuffle=True, random_state=42)
    
    all_y_true = np.zeros(len(y_labels))
    all_y_pred = np.zeros(len(y_labels))
    fold_metrics = []
    
    for fold, (train_idx, test_idx) in enumerate(kf.split(X_features)):
        X_train, X_test = X_features[train_idx], X_features[test_idx]
        y_train, y_test = y_labels[train_idx], y_labels[test_idx]
        
        model = make_pipeline(StandardScaler(), SVR(kernel='linear', C=10.0))
        model.fit(X_train, y_train)
        y_pred = model.predict(X_test)
        y_pred = np.maximum(y_pred, 0)
        
        all_y_true[test_idx] = y_test
        all_y_pred[test_idx] = y_pred
        
        if len(y_test) >= 2:
            fold_metrics.append({
                'fold': fold + 1,
                'R': correlation_R(y_test, y_pred),
                'MAPE': mape(y_test, y_pred),
                'RRSE': rrse(y_test, y_pred)
            })
    
    overall = {
        'R': correlation_R(all_y_true, all_y_pred),
        'MAPE': mape(all_y_true, all_y_pred),
        'RRSE': rrse(all_y_true, all_y_pred),
        'MAE': mae(all_y_true, all_y_pred)
    }
    
    return overall, fold_metrics, all_y_true, all_y_pred


def print_results(label_name, overall, fold_metrics):
    print(f"\n{'-' * 50}")
    print(f"  {label_name} Prediction Results (10-fold CV)")
    print(f"{'-' * 50}")
    
    if fold_metrics:
        print(f"  {'Fold':<6} {'R':>8} {'MAPE%':>10} {'RRSE':>10}")
        print(f"  {'-'*6} {'-'*8} {'-'*10} {'-'*10}")
        for fm in fold_metrics:
            print(f"  {fm['fold']:<6} {fm['R']:>8.4f} {fm['MAPE']:>9.2f}% {fm['RRSE']:>10.4f}")
    
    print(f"  {'-'*6} {'-'*8} {'-'*10} {'-'*10}")
    print(f"  {'OVERALL':<6} {overall['R']:>8.4f} {overall['MAPE']:>9.2f}% {overall['RRSE']:>10.4f}")
    print(f"  MAE: {overall['MAE']:.2f}")
    print()


def train_full_and_importance(X_features, y_labels, feature_names, label_name):
    model = make_pipeline(StandardScaler(), SVR(kernel='linear', C=10.0))
    model.fit(X_features, y_labels)
    
    importances = np.abs(model.named_steps['svr'].coef_[0]) if len(model.named_steps['svr'].coef_.shape) > 1 else np.abs(model.named_steps['svr'].coef_)
    sorted_idx = np.argsort(importances)[::-1]
    
    print(f"  Feature Importance for {label_name}:")
    for i in sorted_idx:
        bar = '#' * int(importances[i] * 40)
        print(f"    {feature_names[i]:<20} {importances[i]:.4f} {bar}")
    print()
    return model


# ============================================================
# MAIN
# ============================================================
def main():
    print("+======================================================+")
    print("|   MasterRTL Area Model - SVR (Linear)            |")
    print("+======================================================+\n")
    
    try:
        aligned = pd.read_csv('area_aligned.csv')
    except FileNotFoundError:
        print("ERROR: area_aligned.csv not found. Please run 1_align_area_data.py first.")
        return
        
    print(f"Loaded area_aligned.csv with {len(aligned)} designs.")
    
    # Feature matrix
    feature_cols = ['calc_comb_area', 'calc_seq_area', 'total_nodes', 'total_edges',
                    'num_AND', 'num_OR', 'num_XOR', 'num_NOT', 'num_MUX', 'num_DFF']
    X_feat = aligned[feature_cols].values
    feature_names = feature_cols
    
    # === SEQUENTIAL AREA (Direct Calculation) ===
    print(f"\n{'=' * 60}")
    print("SEQUENTIAL AREA (Direct Calculation)")
    print(f"{'=' * 60}")
    
    dff_counts = aligned['num_DFF'].values
    actual_seq = aligned['Seq_Area_um2'].values
    
    valid_mask = (dff_counts > 0) & (actual_seq > 0)
    if valid_mask.any():
        ratios = actual_seq[valid_mask] / dff_counts[valid_mask]
        median_ratio = np.median(ratios)
        reasonable = np.abs(ratios - median_ratio) / median_ratio < 0.5
        dff_area = np.mean(ratios[reasonable]) if reasonable.any() else median_ratio
        print(f"  DFF area constant: {dff_area:.3f} um2/bit ({reasonable.sum()} consistent designs)")
    else:
        dff_area = 5.32
    
    seq_pred = dff_counts * dff_area
    seq_r = correlation_R(actual_seq, seq_pred)
    seq_m = mape(actual_seq, seq_pred)
    print(f"  Sequential Area: R={seq_r:.4f}, MAPE={seq_m:.2f}%")
    
    # === COMBINATIONAL AREA (XGBoost) ===
    print(f"\n{'=' * 60}")
    print("COMBINATIONAL AREA (XGBoost Model)")
    print(f"{'=' * 60}")
    
    y_comb = aligned['Comb_Area_um2'].values
    overall_comb, fold_comb, y_true_comb, y_pred_comb = train_and_evaluate(
        X_feat, y_comb, feature_names, "Combinational Area"
    )
    if overall_comb:
        print_results("Combinational Area", overall_comb, fold_comb)
        train_full_and_importance(X_feat, y_comb, feature_names, "Combinational Area")
    
    # === TOTAL AREA (XGBoost) ===
    print(f"\n{'=' * 60}")
    print("TOTAL AREA (XGBoost Model)")
    print(f"{'=' * 60}")
    
    y_total = aligned['Total_Area_um2'].values
    overall_total, fold_total, y_true_total, y_pred_total = train_and_evaluate(
        X_feat, y_total, feature_names, "Total Area"
    )
    if overall_total:
        print_results("Total Area", overall_total, fold_total)
        train_full_and_importance(X_feat, y_total, feature_names, "Total Area")
    
    # === COMPOSITE: seq(calc) + comb(XGBoost) ===
    print(f"\n{'=' * 60}")
    print("COMPOSITE AREA (Seq=Direct + Comb=XGBoost)")
    print(f"{'=' * 60}")
    
    composite_pred = seq_pred + y_pred_comb
    comp_r = correlation_R(y_total, composite_pred)
    comp_mape = mape(y_total, composite_pred)
    comp_rrse = rrse(y_total, composite_pred)
    print(f"  Composite Total Area: R={comp_r:.4f}, MAPE={comp_mape:.2f}%, RRSE={comp_rrse:.4f}")
    
    # === PAPER COMPARISON ===
    print(f"\n{'=' * 60}")
    print("COMPARISON WITH PAPER (Table III)")
    print(f"{'=' * 60}")
    print(f"  {'Metric':<20} {'Paper':>10} {'Ours(Total)':>15} {'Ours(Composite)':>18}")
    print(f"  {'-'*20} {'-'*10} {'-'*15} {'-'*18}")
    if overall_total:
        print(f"  {'R':.<20} {'~0.99':>10} {overall_total['R']:>15.4f} {comp_r:>18.4f}")
        print(f"  {'MAPE (%)':.<20} {'~low':>10} {overall_total['MAPE']:>15.2f} {comp_mape:>18.2f}")
        print(f"  {'RRSE':.<20} {'~0.17':>10} {overall_total['RRSE']:>15.4f} {comp_rrse:>18.4f}")
    
    print(f"\n{'=' * 60}")
    print("DONE")
    print(f"{'=' * 60}")
    
    # Worst predictions
    if overall_total:
        errors = np.abs(y_true_total - y_pred_total)
        pct_errors = np.where(y_true_total != 0, errors / y_true_total * 100, 0)
        worst_idx = np.argsort(pct_errors)[::-1][:10]
        
        print(f"\n  Top 10 Worst Total Area Predictions:")
        print(f"  {'Design':<25} {'True':>12} {'Predicted':>12} {'Error%':>10}")
        print(f"  {'-'*25} {'-'*12} {'-'*12} {'-'*10}")
        designs = aligned['design'].values
        for i in worst_idx:
            print(f"  {designs[i]:<25} {y_true_total[i]:>12.2f} {y_pred_total[i]:>12.2f} {pct_errors[i]:>9.1f}%")


if __name__ == '__main__':
    main()
