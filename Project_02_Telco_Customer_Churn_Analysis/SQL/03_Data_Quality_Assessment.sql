
-- ============================================================
-- PROJECT: Customer Churn & Retention Analysis
-- STAGE 2: DATA QUALITY ASSESSMENT & CLEANING
-- DATABASE: customer_churn_analysis
-- ============================================================

-- 1. Check missing values across important columns
-- Business question: Which important columns contain missing values?

SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE gender IS NULL) AS missing_gender,
    COUNT(*) FILTER (WHERE tenure IS NULL) AS missing_tenure,
    COUNT(*) FILTER (WHERE contract IS NULL) AS missing_contract,
    COUNT(*) FILTER (WHERE monthly_charges IS NULL) AS missing_monthly_charges,
    COUNT(*) FILTER (WHERE total_charges IS NULL) AS missing_total_charges,
    COUNT(*) FILTER (WHERE churn IS NULL) AS missing_churn
FROM telco_customers;

-- 2. Check missing values across all columns
-- Business question: Are there missing values in any other columns?

SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS customer_id,
    COUNT(*) FILTER (WHERE gender IS NULL) AS gender,
    COUNT(*) FILTER (WHERE senior_citizen IS NULL) AS senior_citizen,
    COUNT(*) FILTER (WHERE partner IS NULL) AS partner,
    COUNT(*) FILTER (WHERE dependents IS NULL) AS dependents,
    COUNT(*) FILTER (WHERE tenure IS NULL) AS tenure,
    COUNT(*) FILTER (WHERE phone_service IS NULL) AS phone_service,
    COUNT(*) FILTER (WHERE multiple_lines IS NULL) AS multiple_lines,
    COUNT(*) FILTER (WHERE internet_service IS NULL) AS internet_service,
    COUNT(*) FILTER (WHERE online_security IS NULL) AS online_security,
    COUNT(*) FILTER (WHERE online_backup IS NULL) AS online_backup,
    COUNT(*) FILTER (WHERE device_protection IS NULL) AS device_protection,
    COUNT(*) FILTER (WHERE tech_support IS NULL) AS tech_support,
    COUNT(*) FILTER (WHERE streaming_tv IS NULL) AS streaming_tv,
    COUNT(*) FILTER (WHERE streaming_movies IS NULL) AS streaming_movies,
    COUNT(*) FILTER (WHERE contract IS NULL) AS contract,
    COUNT(*) FILTER (WHERE paperless_billing IS NULL) AS paperless_billing,
    COUNT(*) FILTER (WHERE payment_method IS NULL) AS payment_method,
    COUNT(*) FILTER (WHERE monthly_charges IS NULL) AS monthly_charges,
    COUNT(*) FILTER (WHERE total_charges IS NULL) AS total_charges,
    COUNT(*) FILTER (WHERE churn IS NULL) AS churn
FROM telco_customers;

-- 3. Check blank or empty text values
-- Business question: Are there empty strings in the text columns?

SELECT
    COUNT(*) FILTER (WHERE TRIM(gender) = '') AS blank_gender,
    COUNT(*) FILTER (WHERE TRIM(partner) = '') AS blank_partner,
    COUNT(*) FILTER (WHERE TRIM(dependents) = '') AS blank_dependents,
    COUNT(*) FILTER (WHERE TRIM(contract) = '') AS blank_contract,
    COUNT(*) FILTER (WHERE TRIM(payment_method) = '') AS blank_payment_method,
    COUNT(*) FILTER (WHERE TRIM(churn) = '') AS blank_churn
FROM telco_customers;

-- 4. Check duplicate customer IDs
-- Business question: Does the dataset contain duplicate customer records?

SELECT
    customer_id,
    COUNT(*) AS occurrence_count
FROM telco_customers
GROUP BY customer_id
HAVING COUNT(*) > 1
ORDER BY occurrence_count DESC;

-- 5. Check duplicate customer records
-- Business question: Are any complete customer records duplicated?

SELECT
    customer_id,
    COUNT(*) AS occurrence_count
FROM telco_customers
GROUP BY
    customer_id, gender, senior_citizen, partner, dependents,
    tenure, phone_service, multiple_lines, internet_service,
    online_security, online_backup, device_protection, tech_support,
    streaming_tv, streaming_movies, contract, paperless_billing,
    payment_method, monthly_charges, total_charges, churn
HAVING COUNT(*) > 1;

-- 6. Check unique gender values
-- Business question: Are there any unexpected or inconsistent gender values?

SELECT
    gender,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY gender
ORDER BY gender;

-- 7. Check unique partner values
-- Business question: Are there any unexpected or inconsistent partner values?

SELECT
    partner,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY partner
ORDER BY partner;

-- 8. Check unique dependents values
-- Business question: Are there any unexpected or inconsistent dependents values?

SELECT
    dependents,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY dependents
ORDER BY dependents;

-- 9. Validate categorical values across multiple columns
-- Business question: Are there unexpected values in the main service and billing categories?

SELECT 'phone_service' AS column_name, phone_service AS category, COUNT(*) AS total
FROM telco_customers
GROUP BY phone_service

UNION ALL

SELECT 'multiple_lines', multiple_lines, COUNT(*)
FROM telco_customers
GROUP BY multiple_lines

UNION ALL

SELECT 'internet_service', internet_service, COUNT(*)
FROM telco_customers
GROUP BY internet_service

UNION ALL

SELECT 'contract', contract, COUNT(*)
FROM telco_customers
GROUP BY contract

UNION ALL

SELECT 'paperless_billing', paperless_billing, COUNT(*)
FROM telco_customers
GROUP BY paperless_billing

ORDER BY column_name, category;

-- 10. Validate remaining service categories
-- Business question: Are there unexpected values in the additional service columns?

SELECT 'online_security' AS column_name, online_security AS category, COUNT(*) AS total
FROM telco_customers
GROUP BY online_security

UNION ALL

SELECT 'online_backup', online_backup, COUNT(*)
FROM telco_customers
GROUP BY online_backup

UNION ALL

SELECT 'device_protection', device_protection, COUNT(*)
FROM telco_customers
GROUP BY device_protection

UNION ALL

SELECT 'tech_support', tech_support, COUNT(*)
FROM telco_customers
GROUP BY tech_support

UNION ALL

SELECT 'streaming_tv', streaming_tv, COUNT(*)
FROM telco_customers
GROUP BY streaming_tv

UNION ALL

SELECT 'streaming_movies', streaming_movies, COUNT(*)
FROM telco_customers
GROUP BY streaming_movies

ORDER BY column_name, category;

-- 11. Validate payment methods and churn categories
-- Business question: Are payment methods and churn status recorded consistently?

SELECT
    'payment_method' AS column_name,
    payment_method AS category,
    COUNT(*) AS total
FROM telco_customers
GROUP BY payment_method

UNION ALL

SELECT
    'churn',
    churn,
    COUNT(*)
FROM telco_customers
GROUP BY churn

ORDER BY column_name, category;

-- 12. Validate senior citizen values
-- Business question: Are senior citizen values restricted to 0 and 1?

SELECT
    senior_citizen,
    COUNT(*) AS total_customers
FROM telco_customers
GROUP BY senior_citizen
ORDER BY senior_citizen;

-- 13. Validate customer tenure
-- Business question: Are customer tenure values within the expected range?

SELECT
    MIN(tenure) AS minimum_tenure,
    MAX(tenure) AS maximum_tenure,
    COUNT(*) FILTER (WHERE tenure < 0) AS negative_tenure_records,
    COUNT(*) FILTER (WHERE tenure > 72) AS tenure_above_72_months
FROM telco_customers;

-- 14. Validate monthly charges
-- Business question: Are monthly charges within a valid range?

SELECT
    MIN(monthly_charges) AS minimum_monthly_charges,
    MAX(monthly_charges) AS maximum_monthly_charges,
    COUNT(*) FILTER (WHERE monthly_charges <= 0) AS zero_or_negative_charges
FROM telco_customers;

-- 15. Investigate missing total charges
-- Business question: Do customers with missing total charges have zero tenure?

SELECT
    customer_id,
    tenure,
    monthly_charges,
    total_charges,
    churn
FROM telco_customers
WHERE total_charges IS NULL
ORDER BY tenure;

-- 16. Verify missing total charges pattern
-- Business question: Do all customers with missing total charges have zero tenure?

SELECT
    tenure,
    COUNT(*) AS customers_with_missing_total_charges
FROM telco_customers
WHERE total_charges IS NULL
GROUP BY tenure
ORDER BY tenure;

