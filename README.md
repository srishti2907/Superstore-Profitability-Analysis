# Retail Profitability Analytics

Srishti Sinha | 26PGDM160 | Fortune Institute of International Business | DAM

## Business problem

Retail discounts may coincide with reduced profitability. How are realized sales, quantity, discounts, category, segment, region and shipping mode associated with profit, and does the discount relationship differ by category?

## Dataset and licence

[Superstore Dataset Final](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final), credited to Tableau. Licence: Other (specified in description); educational use according to uploader. See `data/dataset\_source.md`. Raw data is not redistributed.

## Method and results

9,994 order lines; 21 columns; no missing cells or exact duplicate rows. IQR flags retained as valid observations unless evidence shows error. Fifteen EDA charts, two residual plots, two OLS models with order-group holdout, 17 SQLite queries, and a SQL-derived chart. Total sales $2,297,200.86; profit $286,397.02. Furniture margin 2.49%; Technology 17.40%. Model 2 improves adjusted R² (0.3479 to 0.3831) and test RMSE ($218.71 to $214.93), while MAE worsens ($61.35 to $61.96). Results are associations, not causal effects.

## Run locally

1. Download the source CSV and place it in `data/`.
2. Install Python and run `pip install -r requirements.txt`.
3. From repository root run `jupyter notebook`; open `notebooks/Superstore\_Analysis.ipynb` and Run All. The notebook searches the root and notebook-relative data paths, or use `SUPERSTORE\_CSV` to specify a path. Results are written to `outputs/` relative to the working directory unless `SUPERSTORE\_OUTPUT` is set.
4. SQLite is built in memory by the notebook; `sql/schema.sql` and `sql/queries.sql` contain standalone statements. `outputs/sql\_query\_register.csv` maps queries to file lines and business interpretations.

## Kaggle

Public notebook: [Superstore Profitability and Discount Analysis](https://www.kaggle.com/code/srish2908/superstore-profitability-and-discount-analysis).

To reproduce the notebook, attach the original Kaggle dataset before Run All.

