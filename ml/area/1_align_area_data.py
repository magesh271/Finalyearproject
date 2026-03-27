"""
MasterRTL Area Dataset Cleanup & Alignment (Script 1)
======================================================
This script cleans the raw feature and label datasets, aligns them,
removes outliers, and saves the result as `area_aligned.csv`.
"""

import pandas as pd
import numpy as np

# ============================================================
# 1. LOAD DATASETS
# ============================================================
def load_datasets():
    X = pd.read_csv('X_dataset_area.csv')
    Y = pd.read_csv('dataset_area_scale.csv')
    
    print("=" * 60)
    print("RAW DATASET SUMMARY")
    print("=" * 60)
    print(f"X_dataset_area.csv:    {X.shape[0]} rows, {X.shape[1]} cols, {X['design'].nunique()} unique designs")
    print(f"dataset_area_scale.csv: {Y.shape[0]} rows, {Y.shape[1]} cols, {Y['design'].nunique()} unique designs")
    return X, Y

# ============================================================
# 2. CLEAN Y DATASET
# ============================================================
def clean_Y(Y):
    """Remove empty columns and handle duplicates in Y."""
    empty_cols = [c for c in Y.columns if Y[c].isna().all()]
    if empty_cols:
        print(f"\nDropping empty columns from Y: {empty_cols}")
        Y = Y.drop(columns=empty_cols)
    
    b14_rows = Y[Y['design'] == 'b14']
    if len(b14_rows) > 1:
        print(f"b14 has {len(b14_rows)} rows in Y - keeping first row")
        b14_idx_to_drop = b14_rows.index[1:]
        Y = Y.drop(index=b14_idx_to_drop)
    
    return Y.reset_index(drop=True)

# ============================================================
# 3. DISAMBIGUATE COUNTER VARIANTS
# ============================================================
def disambiguate_counters(X, Y):
    """Match counter variants by size."""
    x_counters = X[X['design'] == 'counter'].copy()
    y_counters = Y[Y['design'] == 'counter'].copy()
    
    print(f"\nCounter disambiguation:")
    print(f"  X: {len(x_counters)} rows (DFF: {sorted(x_counters['num_DFF'].tolist())})")
    print(f"  Y: {len(y_counters)} rows (Areas: {sorted(y_counters['Total_Area_um2'].tolist())})")
    
    x_counters = x_counters.sort_values('num_DFF').reset_index(drop=True)
    y_counters = y_counters.sort_values('Total_Area_um2').reset_index(drop=True)
    
    suffixes = ['_8bit', '_16bit', '_32bit']
    
    x_remaining = X[X['design'] != 'counter'].copy()
    for i, suffix in enumerate(suffixes):
        row = x_counters.iloc[[i]].copy()
        row['design'] = f'counter{suffix}'
        x_remaining = pd.concat([x_remaining, row], ignore_index=True)
    
    y_remaining = Y[Y['design'] != 'counter'].copy()
    y_match_indices = [0, 2, 3] if len(y_counters) >= 4 else list(range(min(len(y_counters), 3)))
    for i, suffix in enumerate(suffixes):
        if i < len(y_match_indices):
            row = y_counters.iloc[[y_match_indices[i]]].copy()
            row['design'] = f'counter{suffix}'
            y_remaining = pd.concat([y_remaining, row], ignore_index=True)
    
    dropped = len(y_counters) - len(suffixes)
    if dropped > 0:
        print(f"  Dropped {dropped} extra Y counter row(s)")
    print(f"  Renamed to: {['counter' + s for s in suffixes]}")
    
    return x_remaining.reset_index(drop=True), y_remaining.reset_index(drop=True)

# ============================================================
# 4. ALIGN DATASETS
# ============================================================
def align_datasets(X, Y):
    """Keep only designs present in both X and Y."""
    x_designs = set(X['design'].unique())
    y_designs = set(Y['design'].unique())
    
    only_in_x = sorted(x_designs - y_designs)
    only_in_y = sorted(y_designs - x_designs)
    common = sorted(x_designs & y_designs)
    
    print(f"\nDesign alignment:")
    print(f"  Common designs: {len(common)}")
    if only_in_x:
        print(f"  Dropped from X (no Y labels): {only_in_x}")
    if only_in_y:
        print(f"  Dropped from Y (no X features): {only_in_y}")
    
    X = X[X['design'].isin(common)].reset_index(drop=True)
    Y = Y[Y['design'].isin(common)].reset_index(drop=True)
    
    X = X.sort_values('design').reset_index(drop=True)
    Y = Y.sort_values('design').reset_index(drop=True)
    
    assert list(X['design']) == list(Y['design']), "Design order mismatch!"
    return X, Y

# ============================================================
# 5. DETECT & REMOVE OUTLIER DESIGNS
# ============================================================
def remove_outlier_designs(X, Y):
    """Remove designs where X features and Y labels are grossly inconsistent."""
    print(f"\nOutlier detection:")
    outlier_designs = []
    
    for idx in range(len(X)):
        d = X.iloc[idx]['design']
        x_comb = X.iloc[idx]['calc_comb_area']
        y_total = Y.iloc[idx]['Total_Area_um2']
        
        is_outlier, reason = False, ""
        
        if x_comb > 0 and y_total > 0:
            ratio = x_comb / y_total
            if ratio > 50:
                is_outlier, reason = True, f"X_comb/Y_total={ratio:.1f} (X massively larger)"
            elif ratio < 0.01:
                is_outlier, reason = True, f"X_comb/Y_total={ratio:.4f} (X massively smaller)"
        
        x_dff, y_seq = X.iloc[idx]['num_DFF'], Y.iloc[idx]['Seq_Area_um2']
        if x_dff > 100 and y_seq < 20:
            is_outlier, reason = True, f"DFF={x_dff} but Y_seq={y_seq:.1f}"
        
        if is_outlier:
            outlier_designs.append(d)
            print(f"  OUTLIER: {d:25s} - {reason}")
    
    if outlier_designs:
        print(f"\n  Removing {len(outlier_designs)} outlier designs")
        mask = ~X['design'].isin(outlier_designs)
        X = X[mask].reset_index(drop=True)
        Y = Y[mask].reset_index(drop=True)
    else:
        print(f"  No outliers detected")
    
    return X, Y

# ============================================================
# MAIN
# ============================================================
def main():
    print("+======================================================+")
    print("|   MasterRTL Area Dataset Cleanup & Alignment         |")
    print("+======================================================+\n")
    
    X, Y = load_datasets()
    Y = clean_Y(Y)
    X, Y = disambiguate_counters(X, Y)
    X, Y = align_datasets(X, Y)
    X, Y = remove_outlier_designs(X, Y)
    
    # Save aligned dataset
    aligned = pd.merge(X, Y[['design', 'Comb_Area_um2', 'Seq_Area_um2', 'Total_Area_um2',
                              'Comb_Cells', 'Seq_Cells', 'Total_Cells']], on='design')
    aligned.to_csv('area_aligned.csv', index=False)
    
    print(f"\n{'=' * 60}")
    print("FINAL CLEANED DATASET")
    print(f"{'=' * 60}")
    print(f"  Designs: {len(X)}")
    print(f"  Saved to: area_aligned.csv")

if __name__ == '__main__':
    main()
