# Customer Churn & Retention Analysis
## – Business Insights & Recommendations

### 1. Project Overview

The objective of this analysis is to understand customer churn patterns, identify high-risk customer segments, evaluate monthly revenue exposure, and recommend strategies to improve customer retention.

The analysis was conducted using a Telco Customer Churn dataset containing 7,043 customer records.

Tools used: PostgreSQL, Excel and Power BI.

---

### 2. Key Business Findings

#### Finding 1: Overall Customer Churn

- Total customers: 7,043
- Churned customers: 1,869
- Overall churn rate: 26.54%

**Business insight:**

Approximately 26.54% of customers have discontinued their services. This indicates a significant customer retention challenge.

#### Finding 2: Contract Type and Customer Churn

| Contract Type | Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.27% |
| Two year | 2.83% |

**Business insight:**

Month-to-month customers have substantially higher churn rates than customers with longer-term contracts. Contract type is an important factor associated with customer retention.

#### Finding 3: Internet Service and Customer Churn

| Internet Service | Churn Rate |
|---|---:|
| Fiber optic | 41.89% |
| DSL | 18.96% |
| No internet service | 7.40% |

**Business insight:**

Fiber optic customers have the highest churn rate. The company should investigate possible issues involving pricing, service quality and customer satisfaction.

#### Finding 4: Payment Method and Customer Churn

| Payment Method | Churn Rate |
|---|---:|
| Electronic check | 45.29% |
| Mailed check | 19.11% |
| Bank transfer (automatic) | 16.71% |
| Credit card (automatic) | 15.24% |

**Business insight:**

Customers paying through electronic checks have considerably higher churn rates than customers using automatic payment methods.

#### Finding 5: Customer Tenure and Churn

| Customer Tenure | Churn Rate |
|---|---:|
| 0–12 months | 47.44% |
| 13–24 months | 28.71% |
| 25–48 months | 20.39% |
| 49–72 months | 9.51% |

**Business insight:**

Newer customers are more likely to leave. Churn decreases as customer tenure increases, highlighting the importance of customer onboarding and early engagement.

#### Finding 6: Additional Services and Customer Churn

| Online Security | Tech Support | Churn Rate |
|---|---|---:|
| No | No | 48.96% |
| No | Yes | 22.33% |
| Yes | No | 21.30% |
| Yes | Yes | 9.01% |

**Business insight:**

Customers without online security and technical support have the highest churn rate among these service combinations. Customers subscribing to both services have considerably lower churn.

#### Finding 7: Revenue Impact of Customer Churn

- Total monthly charges associated with churned customers: $139,130.85
- Average revenue per user (ARPU): $64.76 per month
- Churned high-value customers: 580
- Monthly charges associated with churned high-value customers: $57,683.45

**Business insight:**

Customer churn creates substantial monthly revenue exposure. High-value customers deserve particular attention because their average monthly charges are $99.45.

#### Finding 8: Highest-Priority Customer Segment

The highest-priority segment identified was:

**Month-to-month + Fiber optic + Electronic check**

- Total customers in the segment: 1,307
- Churned customers: 789
- Churn rate: 60.37%
- Monthly revenue at risk: $68,281.50

**Business insight:**

This segment combines a high churn rate, a large number of churned customers and substantial monthly revenue exposure. It should be a priority for targeted retention efforts.

#### Finding 9: Short-Tenure, High-Charge Customers

- Total customers in the segment: 1,006
- Churned customers: 665
- Churn rate: 66.10%
- Monthly revenue at risk: $54,787.00

These customers have tenure of 12 months or less and monthly charges above the overall average.

**Business insight:**

New customers paying relatively high monthly charges represent another important retention opportunity.

---

### 3. Business Recommendations

| Identified Problem | Recommended Business Action |
|---|---|
| High churn among month-to-month customers | Introduce attractive incentives for customers considering one-year or two-year contracts. |
| High Fiber optic churn | Investigate service quality, pricing, technical complaints and customer satisfaction. |
| High electronic-check churn | Encourage customers to adopt automatic payment options and simplify the billing experience. |
| High first-year churn | Introduce structured onboarding, early follow-ups and first-year loyalty offers. |
| High churn among customers without security and support services | Promote relevant security and technical support packages. |
| High-value customer losses | Develop targeted retention offers and proactive account management for high-value customers. |
| High-risk customer combinations | Use customer segmentation to identify at-risk groups and prioritise retention campaigns. |

---

### 4. Recommended Retention Strategy

The company should consider the following priorities:

**Priority 1 – Target high-risk customers**

Focus on month-to-month Fiber optic customers, particularly those paying through electronic checks.

**Priority 2 – Improve the first-year customer experience**

Introduce onboarding support, early satisfaction checks and targeted engagement campaigns.

**Priority 3 – Improve customer payment experience**

Encourage convenient automatic payment methods and investigate possible billing-related friction.

**Priority 4 – Retain high-value customers**

Identify high-value customers showing signs of dissatisfaction and provide targeted retention incentives.

**Priority 5 – Improve service adoption**

Promote relevant online security and technical support services to customers who do not currently subscribe to them.

---

### 5. Conclusion

The analysis identified several customer groups with elevated churn rates, particularly month-to-month customers, Fiber optic customers, electronic-check users and customers with shorter tenure.

The strongest priority segment was month-to-month Fiber optic customers paying through electronic checks, with a churn rate of 60.37% and $68,281.50 in monthly revenue exposure.

The findings suggest that targeted retention strategies, improved onboarding, convenient payment options and better customer support could help address customer churn.

The company should use these findings to guide further investigation and develop measurable retention initiatives.

---

### 6. Important Analytical Limitations

- The dataset is a customer snapshot and does not contain historical monthly customer records.
- Churn associations do not establish that a particular service or payment method causes customers to leave.
- Monthly revenue at risk represents monthly charges associated with customers who have churned. It is not a forecast of actual future revenue loss.
- Retention recommendations should be tested and evaluated using subsequent customer and campaign data.
