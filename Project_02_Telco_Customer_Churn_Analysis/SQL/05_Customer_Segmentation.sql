-- ============================================================
-- PROJECT: Customer Churn & Retention Analysis
-- STAGE 4: CUSTOMER SEGMENTATION & CHURN ANALYSIS
-- DATABASE: customer_churn_analysis
-- ============================================================

-- 1. Analyse customer churn by gender
-- Business question: Do male and female customers have different churn rates?

SELECT
    gender,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY gender
ORDER BY churn_rate_percentage DESC;

-- 2. Analyse customer churn by senior citizen status
-- Business question: Are senior citizens more likely to churn?

SELECT
    senior_citizen,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY senior_citizen
ORDER BY churn_rate_percentage DESC;

-- 3. Analyse customer churn by partner status
-- Business question: Does partner status relate to customer churn?

SELECT
    partner,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY partner
ORDER BY churn_rate_percentage DESC;

-- 4. Analyse customer churn by dependents status
-- Business question: Does having dependents relate to customer churn?

SELECT
    dependents,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY dependents
ORDER BY churn_rate_percentage DESC;

-- 5. Analyse customer churn by contract type
-- Business question: Which contract type has the highest churn rate?

SELECT
    contract,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY contract
ORDER BY churn_rate_percentage DESC;

-- 6. Analyse customer churn by internet service
-- Business question: Which internet service category has the highest churn rate?

SELECT
    internet_service,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY internet_service
ORDER BY churn_rate_percentage DESC;

-- 7. Analyse customer churn by payment method
-- Business question: Which payment method has the highest churn rate?

SELECT
    payment_method,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY payment_method
ORDER BY churn_rate_percentage DESC;

-- 8. Analyse customer churn by tenure groups
-- Business question: Which tenure group has the highest churn rate?

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage

FROM telco_customers

GROUP BY
    CASE
        WHEN tenure <= 12 THEN '0-12 months'
        WHEN tenure <= 24 THEN '13-24 months'
        WHEN tenure <= 48 THEN '25-48 months'
        ELSE '49-72 months'
    END;

    -- 9. Analyse customer churn by monthly charge bands
-- Business question: Which monthly charge band has the highest churn rate?

SELECT
    CASE
        WHEN monthly_charges < 35 THEN 'Low'
        WHEN monthly_charges <= 70 THEN 'Medium'
        ELSE 'High'
    END AS charge_band,

    COUNT(*) AS total_customers,

    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,

    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage

FROM telco_customers

GROUP BY
    CASE
        WHEN monthly_charges < 35 THEN 'Low'
        WHEN monthly_charges <= 70 THEN 'Medium'
        ELSE 'High'
    END;

    -- 10. Analyse churn by additional services
-- Business question: How does subscribing to additional services relate to customer churn?

SELECT
    'Online Security' AS service,
    online_security AS subscription_status,
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers
GROUP BY online_security

UNION ALL

SELECT
    'Online Backup',
    online_backup,
    COUNT(*),
    COUNT(*) FILTER (WHERE churn = 'Yes'),
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    )
FROM telco_customers
GROUP BY online_backup

UNION ALL

SELECT
    'Device Protection',
    device_protection,
    COUNT(*),
    COUNT(*) FILTER (WHERE churn = 'Yes'),
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    )
FROM telco_customers
GROUP BY device_protection

UNION ALL

SELECT
    'Tech Support',
    tech_support,
    COUNT(*),
    COUNT(*) FILTER (WHERE churn = 'Yes'),
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    )
FROM telco_customers
GROUP BY tech_support

ORDER BY service, subscription_status;