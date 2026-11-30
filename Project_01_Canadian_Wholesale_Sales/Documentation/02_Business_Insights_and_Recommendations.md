# Business Insights and Recommendations

This document presents the key findings, business insights, recommendations and limitations from the Canadian Wholesale Sales & Profitability Analysis project.

# Canadian Wholesale Sales & Profitability Analysis

## 1. Executive Summary

### Project Overview

This project analyses the sales performance and profitability of a Canadian wholesale business using PostgreSQL and Microsoft Power BI.

The objective is to understand revenue trends, profitability, product performance, regional sales distribution, customer segments and sales channels. The analysis also examines the relationship between discount levels and gross profit margin to identify potential opportunities for improving business performance.

The project uses a synthetic Canadian wholesale sales dataset containing customer, product, order and order-detail information.

### Tools Used

- **PostgreSQL:** Data cleaning, data quality assessment, exploratory analysis and business analysis.
- **Microsoft Power BI:** Data modelling, DAX calculations, data visualisation and interactive reporting.

### Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Revenue | $43,877,691.50 |
| Total Cost | $29,136,509.46 |
| Gross Profit | $14,741,182.04 |
| Gross Profit Margin | 33.60% |
| Total Orders | 4,029 |
| Average Order Value | $10,890.47 |

### Overall Performance

The business generated approximately $43.88 million in revenue and $14.74 million in gross profit, with an overall gross profit margin of 33.60%.

Revenue increased across the three years analysed:

- 2023: $7.90 million
- 2024: $15.10 million
- 2025: $20.88 million

The analysis also examines performance across product categories, Canadian provinces, customer segments and sales channels to identify the major contributors to business revenue and profitability.

## 2. Sales Performance Analysis

### Revenue Trend by Year

The business recorded consistent revenue growth across the three years analysed.

| Year | Total Revenue |
|:---|---:|
| 2023 | $7,898,717.06 |
| 2024 | $15,097,077.49 |
| 2025 | $20,881,896.95 |

### Key Findings

- Revenue increased significantly from 2023 to 2024.
- Revenue continued to grow in 2025, reaching approximately $20.88 million.
- The year 2025 contributed the highest revenue among the three years analysed.

### Business Interpretation

The increasing revenue trend indicates strong sales growth over the analysed period. The business generated substantially higher revenue in 2025 compared with 2023.

Management could investigate which product categories, customer segments and provinces contributed most to this growth to identify opportunities for further expansion.

*Note: These figures represent the historical periods in the synthetic dataset and do not establish future growth or actual market performance.*

## 3. Product Category Analysis

### Revenue by Product Category

The analysis examined revenue contribution across five product categories.

| Product Category | Revenue |
|:---|---:|
| Office Supplies | $10.96 million |
| Furniture | $10.59 million |
| Packaging | $8.92 million |
| Technology | $6.73 million |
| Industrial Supplies | $6.68 million |

### Key Findings

- Office Supplies generated the highest revenue, followed closely by Furniture.
- Packaging ranked third in revenue contribution.
- Technology and Industrial Supplies generated comparatively lower revenue.

### Business Interpretation

Office Supplies and Furniture are the leading revenue-generating categories in the dataset. These categories represent important contributors to overall sales performance.

Management could investigate the products and customer segments driving demand in these categories while exploring opportunities to improve sales in Technology and Industrial Supplies.

However, revenue alone does not establish profitability. Product costs, gross profit and profit margins should also be considered before making inventory or expansion decisions.

## 4. Regional Performance Analysis

### Revenue by Province

The analysis examined revenue distribution across seven Canadian provinces.

| Province | Revenue |
|:---|---:|
| Ontario | $15.59 million |
| Quebec | $8.60 million |
| British Columbia | $6.71 million |
| Alberta | $6.40 million |
| Manitoba | $2.69 million |
| Saskatchewan | $2.02 million |
| Nova Scotia | $1.85 million |

### Key Findings

- Ontario generated the highest revenue among the provinces analysed.
- Quebec ranked second, followed by British Columbia and Alberta.
- Manitoba, Saskatchewan and Nova Scotia contributed comparatively lower revenue.

### Business Interpretation

Ontario is the strongest revenue-generating province in the dataset. Its contribution suggests that it is an important market for the wholesale business.

Management could investigate the customer base, product demand and sales channels driving Ontario's performance.

The provinces with lower revenue could be examined further to identify opportunities for customer acquisition and regional sales development.

## 5. Customer Segment Analysis

### Revenue by Customer Segment

The analysis examined revenue contribution across four customer segments.

| Customer Segment | Revenue |
|:---|---:|
| Small Business | $20.13 million |
| Mid-Market | $12.80 million |
| Enterprise | $8.39 million |
| Government | $2.55 million |

### Key Findings

- Small Business generated the highest revenue among all customer segments.
- Mid-Market ranked second in revenue contribution.
- Enterprise contributed a smaller share compared with Small Business and Mid-Market.
- Government generated the lowest revenue.

### Business Interpretation

Small Business customers are the largest revenue-generating segment in the dataset. This indicates that this segment represents an important part of the wholesale business.

Management could focus on retaining existing Small Business customers while exploring opportunities to increase sales to Mid-Market and Enterprise customers.

The Government segment could also be investigated to understand its purchasing patterns and potential for future growth.

However, revenue contribution alone does not indicate customer profitability. Customer acquisition costs, servicing costs and profit margins should also be considered.

## 6. Sales Channel Analysis

### Revenue by Sales Channel

The analysis examined revenue contribution across four sales channels.

| Sales Channel | Revenue |
|:---|---:|
| Direct | $12.93 million |
| Online | $12.83 million |
| Distributor | $11.35 million |
| Telephone | $6.77 million |

### Key Findings

- Direct sales generated the highest revenue, closely followed by Online sales.
- Distributor sales also made a significant contribution.
- Telephone sales generated the lowest revenue among the four channels.

### Business Interpretation

Direct and Online channels are the leading revenue contributors in the dataset. Their similar performance indicates that both channels play important roles in the business's sales operations.

Management could continue supporting these channels while evaluating opportunities to improve distributor and telephone sales.

Further analysis of channel-specific costs and profit margins would help determine which channels deliver the strongest overall profitability.

## 7. Product Profitability and Discount Analysis

### Overall Profitability

The business generated the following profitability results:

| Metric | Result |
|:---|---:|
| Gross Profit | $14,741,182.04 |
| Gross Profit Margin | 33.60% |
| Average Discount | 10.32% |
| Loss-Making Order Lines | 9 |

### Product-Level Profitability

The analysis examined product-level gross profit to identify the highest-performing products.

The Top 10 Products by Gross Profit visual highlights the products contributing the most gross profit to the business.

This analysis helps management identify important profit-generating products and understand how profitability is distributed across the product portfolio.

### Impact of Discounts on Gross Profit Margin

The Power BI analysis examined the relationship between discount percentages and gross profit margin.

The visual indicates a downward trend in gross profit margin as discount levels increase.

This suggests that higher discounts may reduce the gross profit margin earned on sales.

### Key Findings

- The business achieved an overall gross profit margin of 33.60%.
- The average discount across the analysed sales was 10.32%.
- Nine order lines recorded losses.
- Product-level analysis helps identify products with stronger gross profit contributions.
- The discount analysis indicates a negative relationship between discount levels and gross profit margin.

### Business Interpretation

Discounting can help businesses attract customers and increase sales volume. However, excessive discounting may reduce profitability.

Management should evaluate discount policies carefully and monitor their effect on gross profit margins.

Products with strong gross profit contributions should be monitored to understand the factors supporting their performance.

Loss-making order lines should also be investigated to identify whether discounts, product costs or other factors contributed to the losses.

## 8. Business Recommendations

Based on the sales performance, customer segment, regional and product profitability analysis, the following recommendations could help improve business performance.

### 1. Strengthen Revenue-Generating Product Categories

Office Supplies and Furniture are the leading revenue-generating product categories.

**Recommendation:**
- Maintain appropriate inventory levels for products in these categories.
- Monitor demand and sales trends regularly.
- Evaluate opportunities to cross-sell related products.
- Assess profitability before prioritising inventory or promotional spending.

### 2. Focus on High-Contributing Customer Segments

Small Business customers contribute the highest revenue, followed by Mid-Market customers.

**Recommendation:**
- Develop customer retention initiatives for existing Small Business customers.
- Explore opportunities to increase order frequency and order value.
- Identify products and services that could encourage Mid-Market customers to purchase more.
- Evaluate customer profitability rather than relying only on revenue contribution.

### 3. Review Regional Sales Opportunities

Ontario is the largest revenue-generating province in the dataset, followed by Quebec and British Columbia.

**Recommendation:**
- Continue monitoring sales performance in Ontario.
- Investigate the factors contributing to strong sales in leading provinces.
- Explore opportunities to expand sales in lower-revenue provinces.
- Evaluate regional demand and operating costs before making expansion decisions.

### 4. Strengthen Direct and Online Sales Channels

Direct and Online channels are the leading revenue contributors.

**Recommendation:**
- Continue supporting both channels.
- Monitor channel-specific sales performance and customer purchasing patterns.
- Investigate opportunities to improve Distributor and Telephone channel performance.
- Compare channel profitability before allocating additional resources.

### 5. Establish Better Discount Controls

The analysis indicates a downward relationship between discount levels and gross profit margin.

**Recommendation:**
- Establish clear discount approval guidelines.
- Monitor gross profit margins when offering higher discounts.
- Evaluate whether promotional discounts generate sufficient sales volume to justify reduced margins.
- Regularly review discount performance across products and customer segments.

### 6. Investigate Loss-Making Order Lines

The analysis identified nine order lines with negative gross profit.

**Recommendation:**
- Investigate the product costs and discounts associated with these transactions.
- Identify whether pricing or cost-related issues contributed to the losses.
- Review similar transactions to identify recurring patterns.
- Introduce monitoring procedures to reduce avoidable losses.

### 7. Monitor Product-Level Profitability

The product profitability analysis highlights differences in gross profit contribution across products.

**Recommendation:**
- Monitor product-level revenue, gross profit and margin regularly.
- Identify products with consistently strong profitability.
- Investigate products with relatively low or negative margins.
- Consider profitability alongside revenue when making product and inventory decisions.

### Overall Recommendation

Management should use a balanced approach to improving business performance by monitoring revenue growth, customer contributions, regional performance, sales channel effectiveness and product profitability.

Regular monitoring of these indicators can support more informed pricing, sales, inventory and resource-allocation decisions.

## 9. Limitations and Conclusion

### 9.1 Limitations

The following limitations should be considered when interpreting the analysis:

- **Synthetic Dataset:** The analysis uses a synthetic Canadian wholesale sales dataset. The findings are illustrative and do not represent the actual performance of a real business.
- **Time Period:** The analysis covers transactions from 2023 to 2025. It may not reflect business conditions outside this period.
- **Revenue vs. Profitability:** Revenue contribution alone does not indicate profitability. Product, customer segment, regional and channel performance should also be evaluated using cost and profit measures where available.
- **Discount Relationship:** The analysis shows an association between higher discount levels and lower gross profit margins. It does not establish that discounts alone caused the reduction.
- **Limited Business Context:** The dataset does not provide all possible business factors, such as marketing expenses, customer acquisition costs, inventory levels and broader market conditions.
- **No Future Forecasting:** This project focuses on historical performance analysis and does not attempt to predict future sales.

### 9.2 Conclusion

This project analysed Canadian wholesale sales performance using PostgreSQL and Power BI.

SQL was used to clean, aggregate and analyse sales data, while Power BI was used to develop interactive dashboards covering sales performance, regional contribution, customer segments, sales channels and product profitability.

The analysis identified key revenue contributors, evaluated gross profit performance and highlighted areas requiring further investigation, including discount levels and loss-making order lines.

Overall, this project demonstrates how SQL and Power BI can be used together to transform structured sales data into meaningful business insights and practical recommendations.

**Tools Used:** PostgreSQL, Power BI and DAX.

**Dataset:** Synthetic Canadian Wholesale Sales Dataset.
