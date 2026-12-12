-- ============================================================
-- PROJECT: Customer Churn & Retention Analysis
-- STAGE 1: INITIAL DATA EXPLORATION
-- DATABASE: customer_churn_analysis
-- ============================================================


-- 1. Verify the total number of imported customer records
-- Business question: How many customer records were successfully imported?

SELECT
    COUNT(*) AS total_customers
FROM telco_customers;

-- 2. Check missing total charges values
-- Business question: How many customers have missing total charges after importing the dataset?

SELECT
    COUNT(*) AS missing_total_charges
FROM telco_customers
WHERE total_charges IS NULL;

-- 3. Check for duplicate customer records
-- Business question: Are there any duplicate customer IDs in the dataset?

SELECT
    customer_id,
    COUNT(*) AS record_count
FROM telco_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 4. Inspect table structure
-- Business question: Are all customer columns stored using the intended data types?

SELECT
    column_name,
    data_type,
    character_maximum_length,
    numeric_precision,
    numeric_scale
FROM information_schema.columns
WHERE table_name = 'telco_customers'
ORDER BY ordinal_position;


-- 5. Preview the first 10 customer records
-- Business question: What does the customer dataset look like, and what information is available for each customer?

SELECT *
FROM telco_customers
LIMIT 10;

-- 6. Check the total number of customer records
-- Business question: How many customer records are available in the dataset?

SELECT
    COUNT(*) AS total_customers
FROM telco_customers;

-- 7. Identify unique contract types
-- Business question: What different contract options are available to customers?

SELECT DISTINCT
    contract
FROM telco_customers
ORDER BY contract;

-- 8. Identify unique internet service categories
-- Business question: What types of internet services does the company offer to its customers?

SELECT DISTINCT
    internet_service
FROM telco_customers
ORDER BY internet_service;

-- 9. Identify unique payment methods
-- Business question: What payment methods are available to customers?

SELECT DISTINCT
    payment_method
FROM telco_customers
ORDER BY payment_method;

-- 10. Identify unique churn values
-- Business question: What values are used to identify whether a customer has discontinued the service?

SELECT DISTINCT
    churn
FROM telco_customers
ORDER BY churn;

-- 11. Count customers by churn status
-- Business question: How many customers have stayed with the company, and how many have discontinued their services?

SELECT
    churn,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY churn
ORDER BY total_customers DESC;

-- 12. Calculate the overall customer churn rate
-- Business question: What percentage of the company's total customers have discontinued their services?

SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE churn = 'Yes') AS churned_customers,
    ROUND(
        COUNT(*) FILTER (WHERE churn = 'Yes') * 100.0
        / COUNT(*), 2
    ) AS churn_rate_percentage
FROM telco_customers;

-- 13. Analyse customer distribution by gender
-- Business question: How are customers distributed between male and female customers?

SELECT
    gender,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY gender
ORDER BY total_customers DESC;

-- 14. Analyse customer distribution by senior citizen status
-- Business question: How many customers are senior citizens compared with non-senior citizens?

SELECT
    senior_citizen,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY senior_citizen
ORDER BY senior_citizen;

-- 15. Analyse customer distribution by partner status
-- Business question: How many customers have a partner compared with customers who do not have a partner?

SELECT
    partner,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY partner
ORDER BY total_customers DESC;

-- 16. Analyse customer distribution by dependents status
-- Business question: How many customers have dependents compared with customers who do not have dependents?

SELECT
    dependents,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY dependents
ORDER BY total_customers DESC;

-- 17. Analyse customer distribution by phone service
-- Business question: How many customers subscribe to phone service compared with customers who do not?

SELECT
    phone_service,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY phone_service
ORDER BY total_customers DESC;

-- 18. Analyse customer distribution by paperless billing
-- Business question: How many customers use paperless billing compared with customers who do not?

SELECT
    paperless_billing,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY paperless_billing
ORDER BY total_customers DESC;

-- 19. Analyse customer tenure
-- Business question: What are the minimum, maximum and average lengths of time customers have stayed with the company?

SELECT
    MIN(tenure) AS minimum_tenure_months,
    MAX(tenure) AS maximum_tenure_months,
    ROUND(AVG(tenure), 2) AS average_tenure_months
FROM telco_customers;

--- 20. Analyse customer monthly charges
-- Business question: What are the minimum, maximum and average monthly charges paid by customers?

SELECT
    MIN(monthly_charges) AS minimum_monthly_charges,
    MAX(monthly_charges) AS maximum_monthly_charges,
    ROUND(AVG(monthly_charges), 2) AS average_monthly_charges
FROM telco_customers;

-- 21. Analyse total customer charges
-- Business question: What are the minimum, maximum and average total charges accumulated by customers?

SELECT
    MIN(total_charges) AS minimum_total_charges,
    MAX(total_charges) AS maximum_total_charges,
    ROUND(AVG(total_charges), 2) AS average_total_charges
FROM telco_customers;

-- 22. Analyse customer distribution by contract type
-- Business question: How many customers are subscribed to each type of contract?

SELECT
    contract,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY contract
ORDER BY total_customers DESC;

-- 23. Analyse customer distribution by internet service
-- Business question: How many customers subscribe to each type of internet service?

SELECT
    internet_service,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY internet_service
ORDER BY total_customers DESC;

-- 24. Analyse customer distribution by payment method
-- Business question: Which payment methods are most commonly used by customers?

SELECT
    payment_method,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY payment_method
ORDER BY total_customers DESC;

-- 25. Analyse phone service and multiple lines
-- Business question: How are customers distributed across phone service and multiple-line options?

SELECT
    phone_service,
    multiple_lines,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY phone_service, multiple_lines
ORDER BY phone_service, multiple_lines;

-- 26. Analyse online security and online backup
-- Business question: How many customers subscribe to online security and online backup services?

SELECT
    online_security,
    online_backup,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY online_security, online_backup
ORDER BY total_customers DESC;

-- 27. Analyse tech support and device protection
-- Business question: How many customers subscribe to tech support and device protection services?

SELECT
    tech_support,
    device_protection,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY tech_support, device_protection
ORDER BY total_customers DESC;

-- 28. Analyse streaming TV and streaming movies
-- Business question: How many customers subscribe to streaming TV and streaming movies?

SELECT
    streaming_tv,
    streaming_movies,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY streaming_tv, streaming_movies
ORDER BY total_customers DESC;

