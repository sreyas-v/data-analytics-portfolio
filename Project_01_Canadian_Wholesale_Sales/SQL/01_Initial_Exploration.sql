
-- ============================================================
-- PROJECT: Canadian Wholesale Sales & Profitability Analysis
-- STAGE 1: INITIAL DATA EXPLORATION
-- DATABASE: canadian_wholesale_portfolio
-- ============================================================


-- 1. Check the total number of records in each table
-- Business question: How many records are available in each table?

SELECT
    'customers' AS table_name,
    COUNT(*) AS total_records
FROM customers

UNION ALL

SELECT
    'products',
    COUNT(*)
FROM products

UNION ALL

SELECT
    'orders',
    COUNT(*)
FROM orders

UNION ALL

SELECT
    'order_details',
    COUNT(*)
FROM order_details;


-- 2. Examine the structure of the customers table
-- Business question: What customer information is available?

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'customers'
ORDER BY ordinal_position;


-- 3. Examine the structure of the products table
-- Business question: What product information is available?

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'products'
ORDER BY ordinal_position;


-- 4. Examine the structure of the orders table
-- Business question: What information is recorded for each order?

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'orders'
ORDER BY ordinal_position;


-- 5. Examine the structure of the order_details table
-- Business question: What product-level information is recorded for each order?

SELECT
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'order_details'
ORDER BY ordinal_position;


-- 6. Check whether each order_id is unique
-- Business question: Does each row in the orders table represent one unique order?

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders;


-- 7. Check whether each order_line_id is unique
-- Business question: Does each row in order_details represent one unique order line?

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_line_id) AS unique_order_lines
FROM order_details;


-- 8. Count the number of product lines in each order
-- Business question: How many product lines does each order contain?

SELECT
    order_id,
    COUNT(*) AS total_order_lines
FROM order_details
GROUP BY order_id
ORDER BY total_order_lines DESC, order_id
LIMIT 10;


-- 9. Find the minimum and maximum product lines per order
-- Business question: What is the minimum and maximum number of product lines in an order?

SELECT
    MIN(total_order_lines) AS minimum_order_lines,
    MAX(total_order_lines) AS maximum_order_lines
FROM (
    SELECT
        order_id,
        COUNT(*) AS total_order_lines
    FROM order_details
    GROUP BY order_id
) AS order_summary;

-- 10. Identify the order date range
-- Business question: What period does our dataset cover?

SELECT
    MIN(order_date) AS earliest_order_date,
    MAX(order_date) AS latest_order_date
FROM orders;

-- 11. Analyse the distribution of order statuses
-- Business question: How many orders fall under each order status?

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 12. Analyse the distribution of sales channels
-- Business question: How many orders are generated through each sales channel?

SELECT
    sales_channel,
    COUNT(*) AS total_orders
FROM orders
GROUP BY sales_channel
ORDER BY total_orders DESC;

-- 13. Analyse the distribution of customer segments
-- Business question: How many customers belong to each customer segment?

SELECT
    customer_segment,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_segment
ORDER BY total_customers DESC;

-- 14. Analyse the distribution of product categories
-- Business question: How many products belong to each product category?

SELECT
    category,
    COUNT(*) AS total_products
FROM products
GROUP BY category
ORDER BY total_products DESC;

-- 15. Analyse customer distribution by province
-- Business question: How many customers are located in each province?

SELECT
    province,
    COUNT(*) AS total_customers
FROM customers
GROUP BY province
ORDER BY total_customers DESC;

-- 16. Identify the customer registration date range
-- Business question: What is the earliest and latest customer registration date?

SELECT
    MIN(customer_since) AS earliest_customer_date,
    MAX(customer_since) AS latest_customer_date
FROM customers;

-- 17. Examine product pricing and cost ranges
-- Business question: What are the minimum, maximum and average product prices and costs?

SELECT
    MIN(list_price) AS minimum_list_price,
    MAX(list_price) AS maximum_list_price,
    ROUND(AVG(list_price), 2) AS average_list_price,
    MIN(standard_cost) AS minimum_standard_cost,
    MAX(standard_cost) AS maximum_standard_cost,
    ROUND(AVG(standard_cost), 2) AS average_standard_cost
FROM products;

-- 18. Identify the shipping date range
-- Business question: What is the earliest and latest shipping date recorded?

SELECT
    MIN(ship_date) AS earliest_shipping_date,
    MAX(ship_date) AS latest_shipping_date
FROM orders;

-- 19. Analyse the number of orders placed by each customer
-- Business question: How many orders has each customer placed?

SELECT
    customer_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC, customer_id
LIMIT 10;

-- 20. Identify orders without corresponding order details
-- Business question: Does every order contain at least one product line?

SELECT
    o.order_id,
    COUNT(od.order_line_id) AS total_order_lines
FROM orders o
LEFT JOIN order_details od
    ON o.order_id = od.order_id
GROUP BY o.order_id
HAVING COUNT(od.order_line_id) = 0;

