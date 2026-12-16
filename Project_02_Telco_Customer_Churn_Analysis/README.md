# Project 2 – Telco Customer Churn & Retention Analysis

## 1. Project Overview

This project analyses customer churn in a telecommunications company to understand customer behaviour, identify high-risk customer segments, evaluate monthly revenue exposure, and recommend strategies to improve customer retention.

The analysis focuses on identifying customer groups with higher churn rates, understanding the factors associated with customer churn, and highlighting opportunities for targeted retention strategies.

The project uses SQL (PostgreSQL), Microsoft Excel, and Power BI to perform data analysis and communicate business insights.

**Dataset:** Telco Customer Churn dataset containing 7,043 customer records.

## 2. Tools & Technologies

- **PostgreSQL:** Data exploration, data quality assessment, churn analysis, customer segmentation, revenue impact analysis, and churn risk analysis.
- **Microsoft Excel:** Customer churn analysis and supporting data analysis.
- **Microsoft Power BI:** Interactive dashboards, KPI reporting, customer segmentation, and revenue risk analysis.

## 3. Dataset Overview

The dataset contains customer information, service subscriptions, account details, monthly charges, tenure, and churn status.

| Dataset Metric | Value |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Retained Customers | 5,174 |
| Overall Churn Rate | 26.54% |

**Dataset:** [Telco-Customer-Churn.csv](./Data/Telco-Customer-Churn.csv)

## 4. Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Overall Churn Rate | 26.54% |
| Monthly Charges Associated with Churned Customers | $139,130.85 |
| High-Value Customers | 1,771 |
| High-Value Churned Customers | 580 |
| High-Value Churn Monthly Charges | $57,683.45 |
| Priority Segment Churn Rate | 60.37% |
| Priority Segment Monthly Revenue Exposure | $68,281.50 |

## 5. Key Business Findings

**Finding 1 – Overall Customer Churn**

- 1,869 customers discontinued their services.
- Overall churn rate: 26.54%.

**Finding 2 – Contract Type**

- Month-to-month: 42.71% churn rate.
- One-year contract: 11.27%.
- Two-year contract: 2.83%.

Month-to-month customers have substantially higher churn rates.

**Finding 3 – Internet Service**

- Fiber optic: 41.89%.
- DSL: 18.96%.
- No internet service: 7.40%.

Fiber optic customers recorded the highest churn rate.

**Finding 4 – Payment Method**

- Electronic check: 45.29%.
- Mailed check: 19.11%.
- Bank transfer (automatic): 16.71%.
- Credit card (automatic): 15.24%.

Electronic-check customers have considerably higher churn rates.

**Finding 5 – Customer Tenure**

- 0–12 months: 47.44%.
- 13–24 months: 28.71%.
- 25–48 months: 20.39%.
- 49–72 months: 9.51%.

Newer customers are more likely to leave, highlighting the importance of early customer engagement.

**Finding 6 – Additional Services**

Customers without online security and technical support recorded a 48.96% churn rate, while customers subscribing to both services recorded a 9.01% churn rate.

**Finding 7 – Revenue Impact**

- Monthly charges associated with churned customers: $139,130.85.
- Average revenue per user: $64.76 per month.
- High-value churned customers: 580.
- High-value churn monthly charges: $57,683.45.

**Finding 8 – Highest-Priority Customer Segment**

The highest-priority segment consists of:

**Month-to-month + Fiber optic + Electronic check**

- Total customers: 1,307.
- Churned customers: 789.
- Churn rate: 60.37%.
- Monthly revenue exposure: $68,281.50.

## 6. Excel Analysis

Microsoft Excel was used as part of the customer churn analysis to support data exploration and business analysis.

**Excel Workbook:** [Customer_Churn_Analysis.xlsx](./Excel/Customer_Churn_Analysis.xlsx)

## 7. Power BI Dashboard

The Power BI report contains two dashboard pages designed to present customer churn patterns, customer risk, and revenue exposure.

### Dashboard 1 – Customer Churn Overview

![Customer Churn Overview](./PowerBI/01_Churn_analysis.png)

### Dashboard 2 – Customer Risk & Revenue Analysis

![Customer Risk & Revenue Analysis](./PowerBI/02_Churn_analysis.png)

**Power BI Report:** [Download Project 2 Power BI Dashboard (.pbix)](./PowerBI/Project_02_Telco_Customer_Churn_analysis.pbix)

## 8. SQL Analysis

The project includes seven SQL scripts organised by analysis stage.

| File | Description |
|---|---|
| [01_Create_Table.sql](./SQL/01_Create_Table.sql) | Table creation |
| [02_Data_Exploration.sql](./SQL/02_Data_Exploration.sql) | Initial data exploration |
| [03_Data_Quality_Assessment.sql](./SQL/03_Data_Quality_Assessment.sql) | Data quality assessment |
| [04_Churn_Analysis.sql](./SQL/04_Churn_Analysis.sql) | Customer churn analysis |
| [05_Customer_Segmentation.sql](./SQL/05_Customer_Segmentation.sql) | Customer segmentation |
| [06_Revenue_Impact.sql](./SQL/06_Revenue_Impact.sql) | Revenue impact analysis |
| [07_Churn_Risk_Analysis.sql](./SQL/07_Churn_Risk_Analysis.sql) | Customer churn risk analysis |

## 9. Business Insights & Recommendations

Based on the analysis, the following business recommendations were identified:

| Identified Problem | Recommended Action |
|---|---|
| High churn among month-to-month customers | Introduce incentives for longer-term contracts. |
| High Fiber optic churn | Investigate service quality, pricing, and customer satisfaction. |
| High electronic-check churn | Encourage automatic payment options and improve the billing experience. |
| High first-year churn | Improve onboarding and introduce early customer engagement. |
| High churn among customers without security and support services | Promote relevant online security and technical support packages. |
| High-value customer losses | Develop targeted retention offers and proactive account management. |
| High-risk customer combinations | Prioritise at-risk customer segments for retention campaigns. |

**Detailed Documentation:** [Business Insights & Recommendations](./Documentation/01_Business_Insights_and_Recommendations.md)

## 10. Project Structure

```text
Project_02_Telco_Customer_Churn_Analysis/
│
├── Data/
│   └── Telco-Customer-Churn.csv
│
├── Documentation/
│   └── 01_Business_Insights_and_Recommendations.md
│
├── Excel/
│   └── Customer_Churn_Analysis.xlsx
│
├── PowerBI/
│   ├── 01_Churn_analysis.png
│   ├── 02_Churn_analysis.png
│   └── Project_02_Telco_Customer_Churn_analysis.pbix
│
├── SQL/
│   ├── 01_Create_Table.sql
│   ├── 02_Data_Exploration.sql
│   ├── 03_Data_Quality_Assessment.sql
│   ├── 04_Churn_Analysis.sql
│   ├── 05_Customer_Segmentation.sql
│   ├── 06_Revenue_Impact.sql
│   └── 07_Churn_Risk_Analysis.sql
│
└── README.md
```

## 11. Conclusion

This project demonstrates how SQL, Excel, and Power BI can be used together to analyse customer behaviour, identify churn patterns, evaluate revenue exposure, and develop actionable business recommendations.

The analysis identified month-to-month Fiber optic customers using electronic checks as the highest-priority segment, with a churn rate of 60.37% and $68,281.50 in monthly revenue exposure.

The findings highlight opportunities to improve customer onboarding, payment experiences, service adoption, and targeted retention strategies.

### Analytical Limitations

- The dataset represents a customer snapshot and does not contain historical monthly customer records.
- Observed relationships do not establish that a particular service or payment method causes customers to leave.
- Monthly revenue exposure represents charges associated with customers who have already churned; it is not a forecast of future revenue loss.
- Retention recommendations should be tested and evaluated using subsequent customer and campaign data.
