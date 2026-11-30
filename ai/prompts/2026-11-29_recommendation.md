# Executive Recommendation

Date: November 29, 2026
Tool: OpenAI ChatGPT
Model: OpenAI GPT-5.6 (ChatGPT Free)
Purpose: Executive recommendation and presentation bullets

## 1. Original Prompt

**Role**

You are a business analytics communications assistant helping prepare an executive recommendation for the VP of Customer Experience at Olist.

**Context**

Our team evaluated whether a predictive model could help Olist prioritize customer support follow-up when the team can only review 10% of eligible orders. A low review is defined as a customer review score of 1 or 2.

The following results have been verified using SQL and Python:

| Metric | Verified result |
|---|---:|
| Historical orders analyzed | 95,832 |
| Selected model | Logistic regression |
| Validation precision — logistic regression | 25.70% |
| Validation precision — random forest | 24.07% |
| Historical baseline | 12.8% |
| Held-out test baseline | 9.68% |
| Test orders | 19,167 |
| Prioritized orders | 1,916 |
| Low-review orders identified | 366 |
| Precision among prioritized orders | 19.10% |
| Recall among prioritized orders | 19.73% |
| Lift over test baseline | 1.97x |
| Test ROC AUC | 0.5785 |
| Item count coefficient | +0.2001 |
| Seller count coefficient | +0.1555 |

Our proposed business action is to pilot model-based prioritization for the highest-risk 10% of eligible orders. Orders involving multiple items or sellers may deserve additional attention.

**Task**

Draft an executive recommendation explaining whether the results support the proposed prioritization strategy, what the customer support team should do, and what limitations management should consider.

**Constraints**

- Use only the supplied verified numbers.
- Do not calculate or invent additional statistics.
- Use plain business language.
- Acknowledge that overall predictive performance is modest.
- Do not interpret associations as causation.
- Do not claim that customer outreach has been proven to improve reviews.
- Refuse to make any claim that cannot be supported by the supplied information.

**Output format**

1. One executive recommendation paragraph of 120–150 words.
2. Three concise presentation slide bullets.

## 2. Original AI Response

### **1. Executive Recommendation**

I recommend that Olist pilot model-based prioritization for the highest-risk 10% of eligible orders. Logistic regression was selected because its validation precision of 25.70% exceeded the random forest’s 24.07%. On the held-out test data, the model identified 366 low-review orders among 1,916 prioritized orders, achieving 19.10% precision and a 1.97x lift over the 9.68% test baseline. Customer support should use the model to prioritize follow-up and consider giving additional attention to orders involving multiple items or sellers. However, these characteristics are associated with low reviews and do not necessarily cause them. Overall predictive performance remains modest, with a test ROC AUC of 0.5785 and recall of 19.73%. Management should monitor pilot performance and evaluate whether customer outreach improves reviews before expanding the strategy, as the current analysis does not establish outreach effectiveness.

### **2. Presentation Slide Bullets**

- **Recommendation:** Pilot logistic regression to prioritize the highest-risk 10% of eligible orders.
- **Business value:** Identified 366 low-review orders with 19.10% precision and 1.97x lift over the test baseline.
- **Limitations:** Predictive performance is modest, associations do not establish causation, and outreach effectiveness remains unproven.

## 3. Human Review and Revisions

The following AI-suggested revisions were reviewed and approved by Mauricio:

1. Changed "I recommend" to "We recommend" because this is a team project.
2. Added the historical baseline of 12.8% to maintain consistency with our Stage 1 proposal.
3. Changed "prioritize follow-up" to "prioritize orders for support review and possible follow-up" to reflect the original business decision more accurately.

No model results or numerical values were changed.

## 4. Revised Recommendation

We recommend that Olist pilot model-based prioritization for the highest-risk 10% of eligible orders. Logistic regression was selected because its validation precision of 25.70% exceeded the random forest's 24.07%. On the held-out test data, the model identified 366 low-review orders among 1,916 prioritized orders, achieving 19.10% precision. This exceeds the historical baseline of 12.8% and represents a 1.97x lift over the 9.68% test baseline. Customer support should prioritize these orders for support review and possible follow-up, paying attention to orders involving multiple items or sellers. These characteristics are associated with low reviews but do not establish causation. Overall predictive performance remains modest, with a test ROC AUC of 0.5785 and recall of 19.73%. Management should monitor pilot performance and evaluate whether customer outreach improves reviews before expanding the strategy.

### Presentation Slide Bullets

- Pilot logistic regression to prioritize the highest-risk 10% of eligible orders.
- Achieved 19.10% precision, exceeding both historical and test baselines.
- Monitor pilot performance before expanding, since outreach effectiveness remains unproven.

## 5. Numerical Verification Sources

- outputs/data_quality.csv
- outputs/validation_results.csv
- outputs/test_results.csv
- outputs/risk_drivers.csv
- src/analysis.ipynb, Sections 2 through 6

The SQL and Python analysis produced the numerical results.
The AI component was used to communicate those results.

