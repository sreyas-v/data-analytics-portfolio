
-- ============================================================
-- PROJECT: Customer Churn & Retention Analysis
-- STAGE 3: OVERALL CHURN ANALYSIS
-- DATABASE: customer_churn_analysis
-- ============================================================

-- 1. Count churned vs retained customers
-- Business question: How many customers have churned compared with those who stayed?

SELECT
    churn,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY churn
ORDER BY total_customers DESC;

-- 2. Calculate the overall customer churn rate
-- Business question: What percentage of total customers have churned?

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers;

-- 3. Compare average tenure by churn status
-- Business question: How does customer tenure differ between churned and retained customers?

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM telco_customers
GROUP BY churn
ORDER BY churn;

-- 4. Compare average monthly charges by churn status
-- Business question: Do churned customers pay higher monthly charges than retained customers?

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(monthly_charges), 2) AS average_monthly_charges
FROM telco_customers
GROUP BY churn
ORDER BY churn;

-- 5. Compare average total charges by churn status
-- Business question: How do accumulated customer charges differ between churned and retained customers?

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(total_charges), 2) AS average_total_charges
FROM telco_customers
GROUP BY churn
ORDER BY churn;

-- 6. Calculate monthly revenue associated with churned customers
-- Business question: What is the combined monthly charge of customers who have churned?

SELECT
    COUNT(*) AS churned_customers,
    ROUND(SUM(monthly_charges), 2) AS monthly_revenue_at_risk
FROM telco_customers
WHERE churn = 'Yes';

-- 7. Compare monthly revenue by churn status
-- Business question: How much monthly revenue is associated with churned and retained customers?

SELECT
    churn,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthly_charges), 2) AS total_monthly_revenue,
    ROUND(AVG(monthly_charges), 2) AS average_monthly_charges
FROM telco_customers
GROUP BY churn
ORDER BY churn;

