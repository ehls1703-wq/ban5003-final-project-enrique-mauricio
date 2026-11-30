
# Stage 2 — Reproducibility Check

**Student:** Enrique Lopez  
**Date:** November 29, 2026  
**Course:** BAN 5003 — Intro to Business Analytics and AI  
**Team Partner:** Mauricio Rebaza

## Environment

- Computer used: MacBook Pro
- Testing environment: GitHub Codespaces (Linux)
- Python version: 3.12.3
- Git branch: `stage2-analysis`
- Commit tested: `abfa6cd`

## Installation and Execution

I reviewed our project by running it in a new GitHub Codespace. I created a Python 3.12 virtual environment, installed the packages from `requirements.txt`, and checked the installation using `python -m pip check`. No broken requirements were reported.

I successfully ran the data loader and executed the full Jupyter notebook twice.

Commands used:

```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install -r requirements.txt
python -m pip check
python src/load_data.py
python -m jupyter nbconvert --to notebook --execute --inplace src/analysis.ipynb
```

## Data Validation

The data loader confirmed:

- Total orders: 95,832
- Unique orders: 95,832
- Duplicate orders: 0
- Low-review orders: 12,273
- Low-review rate: 12.81%

All data validation checks passed.

## Model Results

The final test results matched the expected values:

- Selected model: Logistic Regression
- Training orders: 76,665
- Test orders: 19,167
- Prioritized orders: 1,916
- Low-review orders identified: 366
- Precision at top 10%: 19.10%
- Recall: 19.73%
- Lift over test baseline: 1.97x
- ROC AUC: 0.5785

## Difference Identified During Validation

Logistic Regression identified 394 low-review orders in validation, matching the original results.

However, Random Forest identified 362 low-review orders in my execution, compared with 369 in the original saved results. Its precision was 23.61%, compared with the original 24.07%.

I ran the notebook a second time and obtained the same 362 result. I also verified that the model uses `SEED = 42` and that NumPy, SciPy, and scikit-learn match the versions listed in `requirements.txt`.

The cause of this difference has not yet been confirmed. Logistic Regression remained the better model in both versions.

## Review and Limitations

The project ran successfully in a new Codespace, and the main test results were reproduced.

The model's predictive performance is modest. These results support testing a customer-support prioritization strategy, but they do not prove that contacting customers will improve review scores.

My contribution was independently testing the project, checking the results against the original files, and documenting the difference found during validation.

## AI Assistance Disclosure

I used ChatGPT for step-by-step technical guidance, troubleshooting, and help organizing this reproducibility report. I personally executed the commands, checked the outputs, and confirmed the observations documented above.
