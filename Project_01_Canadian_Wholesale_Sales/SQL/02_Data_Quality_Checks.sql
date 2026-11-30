-- 1. Check for missing values in the customers table
-- Business question: Are any important customer fields missing?

SELECT
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE customer_name IS NULL) AS missing_customer_name,
    COUNT(*) FILTER (WHERE city IS NULL) AS missing_city,
    COUNT(*) FILTER (WHERE province IS NULL) AS missing_province,
    COUNT(*) FILTER (WHERE customer_segment IS NULL) AS missing_customer_segment,
    COUNT(*) FILTER (WHERE customer_since IS NULL) AS missing_customer_since
FROM customers;

-- 2. Check for missing values in the products table
-- Business question: Are any important product fields missing?

SELECT
    COUNT(*) FILTER (WHERE product_id IS NULL) AS missing_product_id,
    COUNT(*) FILTER (WHERE product_name IS NULL) AS missing_product_name,
    COUNT(*) FILTER (WHERE category IS NULL) AS missing_category,
    COUNT(*) FILTER (WHERE subcategory IS NULL) AS missing_subcategory,
    COUNT(*) FILTER (WHERE list_price IS NULL) AS missing_list_price,
    COUNT(*) FILTER (WHERE standard_cost IS NULL) AS missing_standard_cost
FROM products;

-- 3. Check for missing values in the orders table
-- Business question: Are any important order fields missing?

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_date,
    COUNT(*) FILTER (WHERE ship_date IS NULL) AS missing_ship_date,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS missing_customer_id,
    COUNT(*) FILTER (WHERE order_status IS NULL) AS missing_order_status,
    COUNT(*) FILTER (WHERE sales_channel IS NULL) AS missing_sales_channel,
    COUNT(*) FILTER (WHERE sales_rep IS NULL) AS missing_sales_rep
FROM orders;

-- 4. Check for missing values in the order_details table
-- Business question: Are any important order-line fields missing?

SELECT
    COUNT(*) FILTER (WHERE order_line_id IS NULL) AS missing_order_line_id,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE product_id IS NULL) AS missing_product_id,
    COUNT(*) FILTER (WHERE quantity IS NULL) AS missing_quantity,
    COUNT(*) FILTER (WHERE unit_price IS NULL) AS missing_unit_price,
    COUNT(*) FILTER (WHERE unit_cost IS NULL) AS missing_unit_cost,
    COUNT(*) FILTER (WHERE discount_pct IS NULL) AS missing_discount_pct
FROM order_details;

-- 5. Check for duplicate customer IDs
-- Business question: Are any customer IDs repeated in the customers table?

SELECT
    customer_id,
    COUNT(*) AS occurrence_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

-- 6. Check for duplicate product IDs
-- Business question: Are any product IDs repeated in the products table?

SELECT
    product_id,
    COUNT(*) AS occurrence_count
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;

-- 7. Check for duplicate order IDs
-- Business question: Are any order IDs repeated in the orders table?

SELECT
    order_id,
    COUNT(*) AS occurrence_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 8. Check for duplicate order-line IDs
-- Business question: Are any order-line IDs repeated in the order_details table?

SELECT
    order_line_id,
    COUNT(*) AS occurrence_count
FROM order_details
GROUP BY order_line_id
HAVING COUNT(*) > 1;

-- 9. Check for duplicate customer records
-- Business question: Are any customer records identical across all customer attributes?

SELECT
    customer_name,
    city,
    province,
    customer_segment,
    customer_since,
    COUNT(*) AS occurrence_count
FROM customers
GROUP BY
    customer_name,
    city,
    province,
    customer_segment,
    customer_since
HAVING COUNT(*) > 1;

-- 10. Check for duplicate product records
-- Business question: Are any product records identical across all product attributes?

SELECT
    product_name,
    category,
    subcategory,
    list_price,
    standard_cost,
    COUNT(*) AS occurrence_count
FROM products
GROUP BY
    product_name,
    category,
    subcategory,
    list_price,
    standard_cost
HAVING COUNT(*) > 1;

-- 11. Check for duplicate order records
-- Business question: Are any orders identical across their business attributes?

SELECT
    order_date,
    ship_date,
    customer_id,
    order_status,
    sales_channel,
    sales_rep,
    COUNT(*) AS occurrence_count
FROM orders
GROUP BY
    order_date,
    ship_date,
    customer_id,
    order_status,
    sales_channel,
    sales_rep
HAVING COUNT(*) > 1;

-- 12. Check for duplicate order-line records
-- Business question: Are any order lines identical across their business attributes?

SELECT
    order_id,
    product_id,
    quantity,
    unit_price,
    unit_cost,
    discount_pct,
    COUNT(*) AS occurrence_count
FROM order_details
GROUP BY
    order_id,
    product_id,
    quantity,
    unit_price,
    unit_cost,
    discount_pct
HAVING COUNT(*) > 1;

-- 13. Check for orders referencing non-existent customers
-- Business question: Does every order reference a valid customer?

SELECT
    o.order_id,
    o.customer_id
FROM orders AS o
LEFT JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- 14. Check for order lines referencing non-existent products
-- Business question: Does every order line reference a valid product?

SELECT
    od.order_line_id,
    od.product_id
FROM order_details AS od
LEFT JOIN products AS p
    ON od.product_id = p.product_id
WHERE p.product_id IS NULL;

-- 15. Check for order lines referencing non-existent orders
-- Business question: Does every order line belong to a valid order?

SELECT
    od.order_line_id,
    od.order_id
FROM order_details AS od
LEFT JOIN orders AS o
    ON od.order_id = o.order_id
WHERE o.order_id IS NULL;

-- 16. Check for invalid order quantities
-- Business question: Are any order lines recorded with zero or negative quantities?

SELECT
    order_line_id,
    order_id,
    product_id,
    quantity
FROM order_details
WHERE quantity <= 0;

-- 17. Check for invalid unit prices
-- Business question: Are any order lines recorded with zero or negative unit prices?

SELECT
    order_line_id,
    order_id,
    product_id,
    unit_price
FROM order_details
WHERE unit_price <= 0;

-- 18. Check for invalid unit costs
-- Business question: Are any order lines recorded with zero or negative unit costs?

SELECT
    order_line_id,
    order_id,
    product_id,
    unit_cost
FROM order_details
WHERE unit_cost <= 0;

-- 19. Check for invalid discount percentages
-- Business question: Are any discounts outside the permitted 0% to 30% range?

SELECT
    order_line_id,
    order_id,
    product_id,
    discount_pct
FROM order_details
WHERE discount_pct < 0
   OR discount_pct > 0.30;

-- 20. Check for selling prices below unit cost
-- Business question: Are any products sold at a pre-discount unit price below cost?

SELECT
    order_line_id,
    order_id,
    product_id,
    unit_price,
    unit_cost,
    unit_price - unit_cost AS unit_profit_before_discount
FROM order_details
WHERE unit_price < unit_cost;

-- 21. Check for negative gross profit after discounts
-- Business question: Are any order lines loss-making after applying discounts?

SELECT
    order_line_id,
    order_id,
    product_id,
    quantity,
    unit_price,
    unit_cost,
    discount_pct,
    ROUND(
        (quantity * unit_price * (1 - discount_pct))
        - (quantity * unit_cost),
        2
    ) AS gross_profit
FROM order_details
WHERE (quantity * unit_price * (1 - discount_pct))
      < (quantity * unit_cost);


-- 22. Quantify loss-making order lines
-- Business question: What is the total financial impact of sales below cost after discounts?

SELECT
    COUNT(*) AS loss_making_order_lines,
    COUNT(DISTINCT order_id) AS affected_orders,
    ROUND(
        SUM(
            (quantity * unit_price * (1 - discount_pct))
            - (quantity * unit_cost)
        ),
        2
    ) AS total_gross_loss
FROM order_details
WHERE (quantity * unit_price * (1 - discount_pct))
      < (quantity * unit_cost);

-- 23. Analyse discount percentage distribution
-- Business question: How frequently is each discount level applied?

SELECT
    discount_pct,
    COUNT(*) AS order_line_count,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_order_lines
FROM order_details
GROUP BY discount_pct
ORDER BY discount_pct;

-- 24. Analyse loss-making order lines by discount level
-- Business question: Which discount levels are associated with negative gross profit?

SELECT
    discount_pct,
    COUNT(*) AS loss_making_order_lines,
    ROUND(
        SUM(
            (quantity * unit_price * (1 - discount_pct))
            - (quantity * unit_cost)
        ),
        2
    ) AS total_gross_loss
FROM order_details
WHERE (quantity * unit_price * (1 - discount_pct))
      < (quantity * unit_cost)
GROUP BY discount_pct
ORDER BY discount_pct;

-- 25. Check order status and shipping-date consistency
-- Business question: Do order statuses match their expected shipping-date values?

SELECT
    order_id,
    order_status,
    order_date,
    ship_date
FROM orders
WHERE
    (order_status IN ('Completed', 'Shipped') AND ship_date IS NULL)
    OR
    (order_status IN ('Processing', 'Cancelled') AND ship_date IS NOT NULL);

-- 26. Check for invalid shipping dates
-- Business question: Are any orders shipped before they were placed?

SELECT
    order_id,
    order_date,
    ship_date,
    order_status
FROM orders
WHERE ship_date < order_date;

-- 27. Check for orders placed before customer registration
-- Business question: Are any orders dated before the customer's registration date?

SELECT
    o.order_id,
    o.customer_id,
    c.customer_since,
    o.order_date
FROM orders AS o
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id
WHERE o.order_date < c.customer_since;

-- 28. Check for unusually long shipping delays
-- Business question: Which orders took more than 30 days to ship?

SELECT
    order_id,
    order_date,
    ship_date,
    ship_date - order_date AS shipping_days,
    order_status
FROM orders
WHERE ship_date - order_date > 30
ORDER BY shipping_days DESC;

-- 29. Check for invalid shipping durations
-- Business question: Are any shipped orders recorded with zero or negative shipping days?

SELECT
    order_id,
    order_date,
    ship_date,
    ship_date - order_date AS shipping_days,
    order_status
FROM orders
WHERE ship_date IS NOT NULL
  AND ship_date <= order_date;

-- 30. Check for missing sales representatives
-- Business question: How many orders do not have an assigned sales representative?

SELECT
    COUNT(*) AS orders_without_sales_rep
FROM orders
WHERE sales_rep IS NULL;














