# Project 1 – Canadian Wholesale Sales & Profitability Analysis

## Project Overview

This project analyses the sales performance and profitability of a simulated Canadian wholesale business using PostgreSQL and Microsoft Power BI.

The objective is to identify revenue trends, evaluate product profitability, understand customer and regional performance, and examine the relationship between discount levels and gross profit margin.

**Dataset:** Synthetic Canadian wholesale sales dataset covering 2023–2025.

## Tools & Technologies

- **PostgreSQL:** Data exploration, data quality checks, SQL analysis and business analysis.
- **Microsoft Power BI:** Data modelling, DAX calculations, interactive dashboards and visualisation.

## Dataset Overview

| Dataset | Records |
|:---|---:|
| Customers | 1,200 |
| Products | 80 |
| Orders | 5,000 |
| Order Details | 10,000 |

## Key Performance Indicators

| Metric | Result |
|:---|---:|
| Total Revenue | CAD $43,877,691.50 |
| Total Cost | CAD $29,136,509.46 |
| Gross Profit | CAD $14,741,182.04 |
| Gross Profit Margin | 33.60% |
| Realised Orders | 4,029 |
| Average Order Value | CAD $10,890.47 |

## Key Business Findings

- Revenue increased from CAD $7.90 million in 2023 to CAD $20.88 million in 2025.
- Office Supplies generated the highest product category revenue.
- Ontario was the largest revenue-generating province.
- Small Business customers contributed the highest total revenue.
- Direct was the highest revenue-generating sales channel.
- Higher discount levels were associated with lower gross profit margins.
- Nine realised order lines generated negative gross profit.

## Power BI Dashboard

The report contains two interactive dashboard pages:

### 1. Sales Overview

![Sales Overview Dashboard](PowerBI/01_Sales_Overview.png)

### 2. Product Profitability

![Product Profitability Dashboard](PowerBI/02_Product_profitability.png)

**Power BI Report:** [Download the PBIX file](PowerBI/project_01_Canadian_Wholesale_Sales.pbix)

## SQL Analysis

The PostgreSQL scripts are organised into five stages:

1. `00_create_tables.sql` – Table creation.
2. `01_Initial_Exploration.sql` – Initial data exploration.
3. `02_Data_Quality_Checks.sql` – Data quality assessment.
4. `03_Exploratory_Data_Analysis.sql` – Exploratory data analysis.
5. `04_Business_Analysis.sql` – Business analysis.

[View SQL scripts](SQL/)

## Business Insights & Recommendations

The detailed business findings, interpretations, recommendations and project limitations are documented here:

[Business Insights and Recommendations](Documentation/02_Business_Insights_and_Recommendations.md)

## Project Structure

```text
Project_01_Canadian_Wholesale_Sales/
│
├── Documentation/
│   └── 02_Business_Insights_and_Recommendations.md
│
├── PowerBI/
│   ├── 01_Sales_Overview.png
│   ├── 02_Product_profitability.png
│   ├── project_01_Canadian_Wholesale_Sales.pbix
│   └── README.md
│
├── SQL/
│   ├── 00_create_tables.sql
│   ├── 01_Initial_Exploration.sql
│   ├── 02_Data_Quality_Checks.sql
│   ├── 03_Exploratory_Data_Analysis.sql
│   ├── 04_Business_Analysis.sql
│   └── README.md
│
└── README.md
```

## Conclusion

This project demonstrates how PostgreSQL and Power BI can be used together to analyse business data, identify performance trends and translate analytical findings into practical business recommendations.

**Dataset Disclosure:** This project uses synthetic data created for portfolio and analytical purposes. It does not represent actual Canadian business transactions or real company performance.
