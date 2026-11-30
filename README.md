# Olist Customer Experience: Low-Review Risk Prioritization

**BAN 5003 — Final Project Stage 2**  
**University of Texas at San Antonio | Fall 2026**  
**Enrique Lopez and Mauricio Rebaza**

Our project evaluates whether Olist can use order information to prioritize customer support when the team can only review 10% of eligible orders. We analyzed 95,832 delivered orders and compared logistic regression with random forest. Logistic regression achieved 19.10% precision among the highest-risk 10% of held-out orders, exceeding the historical baseline of 12.8% and the test baseline of 9.68%. Based on these results, we recommend testing model-based prioritization through a pilot before expanding its use.

## 2. Install

Python 3.12.10 was used to develop and test the project.

Clone the repository:

```bash
git clone https://github.com/ehls1703-wq/ban5003-final-project-enrique-mauricio.git
cd ban5003-final-project-enrique-mauricio
```

Create a virtual environment.

macOS or Linux:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

Windows PowerShell:

```powershell
py -3.12 -m venv .venv
.\.venv\Scripts\Activate.ps1
```

Install the pinned dependencies:

```bash
python -m pip install -r requirements.txt
python -m pip check
```

The analysis uses random seed 42 through np.random.seed and random_state.

## 3. Data Load

The analysis uses the Brazilian E-Commerce Public Dataset by Olist.

Source:
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The repository includes the following data inputs:

| File | Rows |
|---|---:|
| data/orders.csv | 99,441 |
| data/order_reviews.csv | 99,224 |
| data/order_items.csv | 112,650 |
| data/customers.csv | 99,441 |
| data/products.csv | 32,951 |

Data attribution and licensing information are in data/README.md.

The original data was exported from the BAN5003 PostgreSQL database using src/sql/export_inputs.sql.

To make the project reproducible without database credentials, src/load_data.py loads the CSV files into DuckDB using the Olist schema and executes src/sql/modeling_data.sql.

The modeling query was also tested against the course PostgreSQL database.

To validate the data load, run:

```bash
python src/load_data.py
```

Expected results:

- Total orders: 95,832
- Unique orders: 95,832
- Duplicate orders: 0
- Low-review orders: 12,273
- Low-review rate: 12.81%

Stage 1 counted 12,311 orders with any low review. Stage 2 keeps only the latest review per order, which explains the difference.

No PostgreSQL installation or database password is required to reproduce the analysis using the included CSV files.

## 4. Run the Analysis

Run the following command from the repository root:

```bash
python -m jupyter nbconvert --to notebook --execute --inplace src/analysis.ipynb
```

Alternatively, open src/analysis.ipynb in Jupyter, select the Python environment created above, and use Restart Kernel and Run All Cells.

The notebook runs the following steps:

1. Load and validate the modeling dataset.
2. Split orders chronologically into development and test samples.
3. Train logistic regression and random forest.
4. Select the model using validation precision among the highest-risk 10%.
5. Refit the selected model on the earliest 80% of orders.
6. Evaluate it on the latest 20% of orders.
7. Examine risk factors and generate results and charts.

The scoring point is order placement. Actual delivery information and review scores are excluded from the predictors.

All numerical results and charts are saved automatically to outputs/.

## 5. Where Results Live

| Result | Value | Output file | Notebook section |
|---|---|---|---|
| Orders analyzed | 95,832 | outputs/data_quality.csv | 2 |
| Duplicate orders | 0 | outputs/data_quality.csv | 2 |
| Low-review rate | 12.81% | outputs/data_quality.csv | 2 |
| Full training orders | 76,665 | outputs/split_summary.csv | 3 |
| Test orders | 19,167 | outputs/split_summary.csv | 3 |
| Logistic regression validation precision | 25.70% | outputs/validation_results.csv | 4 |
| Random forest validation precision | 24.07% | outputs/validation_results.csv | 4 |
| Final test precision | 19.10% | outputs/test_results.csv | 5 |
| Prioritized orders | 1,916 | outputs/test_results.csv | 5 |
| Low reviews identified | 366 | outputs/test_results.csv | 5 |
| Historical baseline | 12.8% | outputs/test_results.csv | 5 |
| Test baseline | 9.68% | outputs/test_results.csv | 5 |
| Lift over test baseline | 1.97x | outputs/test_results.csv | 5 |
| Test recall | 19.73% | outputs/test_results.csv | 5 |
| Test ROC AUC | 0.5785 | outputs/test_results.csv | 5 |
| Risk-factor coefficients | See file | outputs/risk_drivers.csv | 6 |

### Charts

- outputs/validation_comparison.png
- outputs/test_performance.png
- outputs/numeric_risk_drivers.png

All three charts are generated in Section 7 of the notebook.

### AI Component

The structured prompt, original AI response, model name, date, approved revisions and executive recommendation are documented in:

ai/prompts/2026-11-29_recommendation.md

The AI component communicates verified analytical results rather than generating the numbers.

Project limitations and the AI assistance disclosure are included in Sections 8 and 9 of the notebook.

