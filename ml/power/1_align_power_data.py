"""
MasterRTL Power Dataset Cleanup & Alignment (Script 1)
======================================================
"""
import pandas as pd
import numpy as np

def load_datasets():
    X = pd.read_csv('X_dataset_power.csv')
    Y = pd.read_csv('dataset_power.csv')
    
    print("=" * 60)
    print("RAW DATASET SUMMARY")
    print("=" * 60)
    print(f"X_dataset_power: {len(X)} modules, {X['design'].nunique()} designs")
    print(f"dataset_power:   {len(Y)} modules, {Y['design'].nunique()} designs")
    return X, Y

def align_and_clean(X, Y):
    # Match on design and sub_module
    df = pd.merge(X, Y, on=['design', 'sub_module'], how='inner')
    print(f"\nMatched on design & sub_module: {len(df)} modules from {df['design'].nunique()} designs")
    
    # Outlier removal (e.g. extremely low toggle rate but massive power)
    clean_rows = []
    outliers = 0
    for idx, row in df.iterrows():
        t_rate = row.get('accumulated_toggle_rate', 0)
        power = row.get('module_total_power_W', 0)
        
        # If power is huge but toggle rate is 0
        if t_rate < 0.001 and power > 0.01:
            outliers += 1
            continue
        clean_rows.append(row)
        
    df_clean = pd.DataFrame(clean_rows)
    print(f"Removed {outliers} structural outlier modules.")
    return df_clean

def main():
    X, Y = load_datasets()
    aligned = align_and_clean(X, Y)
    aligned.to_csv('power_aligned.csv', index=False)
    print(f"\nSaved tracking dataset: power_aligned.csv ({len(aligned)} rows)")

if __name__ == '__main__':
    main()
