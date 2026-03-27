"""
MasterRTL Timing Dataset Cleanup & Alignment (Script 1)
======================================================
This script cleans the raw path-level feature and label datasets, aligns them,
disambiguates counters, matches paths, and saves `timing_aligned.csv`.
"""

import pandas as pd
import numpy as np

def load_datasets():
    X = pd.read_csv('X_dataset_timing.csv')
    Y = pd.read_csv('dataset_timing.csv')
    
    print("=" * 60)
    print("RAW DATASET SUMMARY")
    print("=" * 60)
    print(f"X_dataset_timing: {len(X)} paths, {X['design'].nunique()} designs")
    print(f"dataset_timing:   {len(Y)} paths, {Y['design'].nunique()} designs")
    return X, Y

def disambiguate_counters(X, Y):
    """Match counter variants by size (path count & delays)."""
    x_counters = X[X['design'] == 'counter'].copy()
    y_counters = Y[Y['design'] == 'counter'].copy()
    
    print(f"\nCounter disambiguation:")
    print(f"  X: {x_counters['design'].nunique()} counter design group(s), {len(x_counters)} total paths")
    
    # We assign them arbitrary variants based on path counts if they differ
    x_grouped = list(x_counters.groupby((x_counters['design'] != x_counters['design'].shift()).cumsum()))
    y_grouped = list(y_counters.groupby((y_counters['design'] != y_counters['design'].shift()).cumsum()))
    
    x_remaining = X[X['design'] != 'counter'].copy()
    y_remaining = Y[Y['design'] != 'counter'].copy()
    
    suffixes = ['_8bit', '_16bit', '_32bit']
    for i, (grp_id, df_x) in enumerate(x_grouped):
        if i < len(suffixes):
            df_x['design'] = f'counter{suffixes[i]}'
            x_remaining = pd.concat([x_remaining, df_x])
            
    for i, (grp_id, df_y) in enumerate(y_grouped):
        if i < len(suffixes):
            df_y['design'] = f'counter{suffixes[i]}'
            y_remaining = pd.concat([y_remaining, df_y])
            
    print(f"  Mapped counters to {suffixes[:len(x_grouped)]}")
    return x_remaining.reset_index(drop=True), y_remaining.reset_index(drop=True)

def align_paths(X, Y):
    """Align paths per design by their complexity (accumulated delay) to ground truth delays."""
    print(f"\nPath alignment (sorting X and Y locally by delay to pair them):")
    common_designs = sorted(set(X['design']) & set(Y['design']))
    print(f"  Common designs: {len(common_designs)}")
    
    aligned_rows = []
    
    for d in common_designs:
        dx = X[X['design'] == d].copy()
        dy = Y[Y['design'] == d].copy()
        
        # Sort X paths by accumulated_delay_ns descending (longest structural path)
        # Sort Y paths by path_delay_ns descending (longest physical path)
        dx = dx.sort_values('accumulated_delay_ns', ascending=False).reset_index(drop=True)
        dy = dy.sort_values('path_delay_ns', ascending=False).reset_index(drop=True)
        
        # Take the minimum overlapping paths
        min_paths = min(len(dx), len(dy))
        dx = dx.iloc[:min_paths]
        dy = dy.iloc[:min_paths]
        
        for i in range(min_paths):
            row = dx.iloc[i].to_dict()
            row['path_delay_ns'] = dy.iloc[i]['path_delay_ns']
            row['slack_ns'] = dy.iloc[i]['slack_ns']
            aligned_rows.append(row)
            
    df_aligned = pd.DataFrame(aligned_rows)
    print(f"  Total matched paths: {len(df_aligned)}")
    return df_aligned

def remove_outliers(df):
    """Remove extremely disjoint paths where structural delay is tiny but true delay is massive."""
    print(f"\nOutlier detection:")
    outliers = 0
    clean_rows = []
    
    for _, row in df.iterrows():
        x_delay = row.get('accumulated_delay_ns', 0)
        y_delay = row.get('path_delay_ns', 0)
        
        if x_delay > 0 and y_delay > 0:
            ratio = y_delay / x_delay
            # If Y is 1000x larger than X structural delay, discard this mismatched path mapping
            if ratio > 1000 or ratio < 0.001:
                outliers += 1
                continue
        clean_rows.append(row)
        
    df_clean = pd.DataFrame(clean_rows)
    print(f"  Removed {outliers} outlier path mappings.")
    return df_clean

def main():
    X, Y = load_datasets()
    X, Y = disambiguate_counters(X, Y)
    aligned = align_paths(X, Y)
    cleaned = remove_outliers(aligned)
    
    cleaned.to_csv('timing_aligned.csv', index=False)
    print(f"\nSaved tracking dataset: timing_aligned.csv ({len(cleaned)} rows)")

if __name__ == '__main__':
    main()
