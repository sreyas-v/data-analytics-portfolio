-- ============================================================
-- PROJECT: Customer Churn & Retention Analysis
-- STAGE 6: CHURN DRIVERS & RISK ANALYSIS
-- DATABASE: customer_churn_analysis
-- ============================================================

-- 1. Identify customer segments with the highest churn rates
-- Business question: Which contract and internet service combinations have the highest churn rates?

SELECT
    contract,
    internet_service,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM telco_customers
GROUP BY
    contract,
    internet_service
ORDER BY churn_rate DESC;

-- 2. Analyse churn based on multiple customer risk factors
-- Business question: How does churn vary among customers based on contract type, senior citizen status, and payment method?

SELECT
    contract,
    senior_citizen,
    payment_method,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM telco_customers
GROUP BY
    contract,
    senior_citizen,
    payment_method
ORDER BY churn_rate DESC;

-- 3. Analyse churn among customers with short tenure and high monthly charges
-- Business question: How many customers with tenure of 12 months or less and monthly charges above the overall average have churned?

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate,
    ROUND(SUM(monthly_charges) FILTER (WHERE churn = 'Yes'), 2) AS monthly_revenue_at_risk
FROM telco_customers
WHERE tenure <= 12
AND monthly_charges > (
    SELECT AVG(monthly_charges)
    FROM telco_customers
);

-- 4. Analyse churn based on additional service subscriptions
-- Business question: Do customers without additional support and security services have higher churn rates?

SELECT
    online_security,
    tech_support,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate
FROM telco_customers
GROUP BY
    online_security,
    tech_support
ORDER BY churn_rate DESC;

-- 5. Rank customer segments by churn rate
-- Business question: Which combinations of contract type and payment method have the highest churn rates?

SELECT
    contract,
    payment_method,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate,
    RANK() OVER (
        ORDER BY
            COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*) DESC
    ) AS churn_rank
FROM telco_customers
GROUP BY
    contract,
    payment_method
ORDER BY churn_rank;

-- 6. Identify priority customer segments for retention
-- Business question: Which customer segments combine high churn rates with high monthly revenue at risk?

SELECT
    contract,
    internet_service,
    payment_method,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS churn_rate,
    ROUND(
        SUM(monthly_charges) FILTER (WHERE churn = 'Yes'),
        2
    ) AS monthly_revenue_at_risk
FROM telco_customers
GROUP BY
    contract,
    internet_service,
    payment_method
ORDER BY monthly_revenue_at_risk DESC;