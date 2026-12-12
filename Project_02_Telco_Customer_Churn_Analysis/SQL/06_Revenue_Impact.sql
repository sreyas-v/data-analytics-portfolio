-- ============================================================
-- PROJECT: Customer Churn & Retention Analysis
-- STAGE 5: REVENUE & FINANCIAL IMPACT
-- DATABASE: customer_churn_analysis
-- ============================================================

-- 1. Analyse monthly revenue by contract type
-- Business question: Which contract type contributes the most monthly revenue?

SELECT
    contract,
    COUNT(*) AS total_customers,
    ROUND(SUM(monthly_charges), 2) AS total_monthly_revenue,
    ROUND(AVG(monthly_charges), 2) AS average_monthly_charges
FROM telco_customers
GROUP BY contract
ORDER BY total_monthly_revenue DESC;

-- 2. Analyse monthly revenue associated with churned customers by contract type
-- Business question: Which contract type has the highest monthly revenue associated with churned customers?

SELECT
    contract,
    COUNT(*) AS churned_customers,
    ROUND(SUM(monthly_charges), 2) AS monthly_revenue_at_risk
FROM telco_customers
WHERE churn = 'Yes'
GROUP BY contract
ORDER BY monthly_revenue_at_risk DESC;

-- 3. Calculate Average Revenue Per User (ARPU)
-- Business question: What is the average monthly revenue generated per customer?

SELECT
    ROUND(AVG(monthly_charges), 2) AS average_revenue_per_user
FROM telco_customers;

-- 4. Analyse churn among high-value customers
-- Business question: How many high-value customers have churned, and what is their monthly revenue at risk?

SELECT
    COUNT(*) AS churned_high_value_customers,
    ROUND(SUM(monthly_charges), 2) AS monthly_revenue_at_risk,
    ROUND(AVG(monthly_charges), 2) AS average_monthly_charges
FROM telco_customers
WHERE churn = 'Yes'
AND monthly_charges >= (
    SELECT
        PERCENTILE_CONT(0.75)
        WITHIN GROUP (ORDER BY monthly_charges)
    FROM telco_customers
);

-- 5. Analyse monthly revenue exposure across customer segments
-- Business question: Which customer segments have the highest monthly revenue at risk due to churn?

SELECT
    contract,
    internet_service,
    COUNT(*) AS churned_customers,
    ROUND(SUM(monthly_charges), 2) AS monthly_revenue_at_risk
FROM telco_customers
WHERE churn = 'Yes'
GROUP BY
    contract,
    internet_service
ORDER BY monthly_revenue_at_risk DESC;



