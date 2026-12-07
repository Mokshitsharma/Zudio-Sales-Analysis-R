# Zudio Sales Analysis (R)

Retail sales analysis in R on a synthetic Zudio-style dataset: cleaning, feature engineering, EDA, charts
and sales prediction with three models.

## Problem statement

A fashion retailer with many stores needs to know which categories, states and months drive sales, and to
predict sales for planning. This project practises that full workflow in R.

## Solution

Eight numbered R scripts take the raw CSV (7,899 orders) through loading, cleaning, feature engineering,
EDA, plots, model training, evaluation and prediction. Each step saves its output for the next.

## Features

- Cleaned data saved as CSV and RDS (`data/processed/`).
- Plots: monthly sales trend, sales by category, sales by state, profit distribution, correlation heatmap.
- EDA summary report (`outputs/reports/eda_summary.txt`).
- Three models compared on RMSE and R²: linear regression, random forest (200 trees), XGBoost.
- Trained models saved in `models/`.

## Architecture

```
data/raw/Zudio_sales_data.csv
  -> 01 load -> 02 clean -> 03 features -> 04 EDA -> 05 plots
  -> 06 train (lm, randomForest, xgboost) -> 07 evaluate (RMSE, R²) -> 08 predict
```

## Tech stack

R, tidyverse, randomForest, xgboost, Metrics, R Markdown.

## Setup

Run the scripts in order from the `scripts/` folder (paths are relative to it):

```bash
cd scripts
Rscript ../requirements.R
Rscript 01_data_loading.R
Rscript 02_data_cleaning.R
Rscript 03_feature_engineering.R
Rscript 04_eda_analysis.R
Rscript 05_visualizations.R
Rscript 06_model_training.R
Rscript 07_model_evaluation.R
Rscript 08_sales_prediction.R
```

## Results

Charts are in `outputs/plots/` and the EDA summary is in `outputs/reports/`. Script 07 prints RMSE and R²
for the three models.

## Limitations and future work

- The dataset is synthetic (names and addresses are generated), so findings are practice, not real insight.
- Add time-based validation instead of a random split.

<!-- 8-layer -->
