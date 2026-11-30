-- 1. Calculate total realised revenue
-- Business question: What is the total net revenue generated from completed and shipped orders?

SELECT
    ROUND(
        SUM(
            od.quantity * od.unit_price * (1 - od.discount_pct)
        ),
        2
    ) AS total_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
WHERE o.order_status IN ('Completed', 'Shipped');

-- 2. Calculate total realised cost
-- Business question: What is the total product cost associated with completed and shipped orders?

SELECT
    ROUND(
        SUM(
            od.quantity * od.unit_cost
        ),
        2
    ) AS total_cost

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
WHERE o.order_status IN ('Completed', 'Shipped');

-- 3. Calculate total gross profit
-- Business question: What is the gross profit generated from completed and shipped orders?

SELECT
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
WHERE o.order_status IN ('Completed', 'Shipped');

-- 4. Calculate overall gross profit margin
-- Business question: What is the gross profit margin on completed and shipped orders?

SELECT
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(
                od.quantity * od.unit_price * (1 - od.discount_pct)
            ),
            0
        ),
        2
    ) AS gross_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
WHERE o.order_status IN ('Completed', 'Shipped');

-- 5. Analyse order volume by status
-- Business question: How are orders distributed across different order statuses?

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 6. Analyse financial performance by order status
-- Business question: What revenue, cost and gross profit are associated with each order status?

SELECT
    o.order_status,

    COUNT(DISTINCT o.order_id) AS total_orders,

    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue,

    ROUND(
        SUM(od.quantity * od.unit_cost),
        2
    ) AS total_cost,

    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
GROUP BY o.order_status
ORDER BY total_revenue DESC;

-- 7. Analyse monthly realised revenue
-- Business question: How does revenue change month by month?

SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS order_month,

    ROUND(
        SUM(
            od.quantity * od.unit_price * (1 - od.discount_pct)
        ),
        2
    ) AS monthly_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY DATE_TRUNC('month', o.order_date)

ORDER BY order_month;

-- 8. Analyse yearly realised revenue
-- Business question: How much revenue did the business generate each year?

SELECT
    EXTRACT(YEAR FROM o.order_date) AS order_year,

    ROUND(
        SUM(
            od.quantity * od.unit_price * (1 - od.discount_pct)
        ),
        2
    ) AS yearly_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY EXTRACT(YEAR FROM o.order_date)

ORDER BY order_year;

-- 9. Analyse yearly gross profit
-- Business question: How much gross profit did the business generate each year?

SELECT
    EXTRACT(YEAR FROM o.order_date) AS order_year,

    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS yearly_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY EXTRACT(YEAR FROM o.order_date)

ORDER BY order_year;

-- 10. Analyse yearly gross profit margin
-- Business question: What was the gross profit margin for each year?

SELECT
    EXTRACT(YEAR FROM o.order_date) AS order_year,

    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(
                od.quantity * od.unit_price * (1 - od.discount_pct)
            ),
            0
        ),
        2
    ) AS gross_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY EXTRACT(YEAR FROM o.order_date)

ORDER BY order_year;

-- 11. Analyse monthly gross profit
-- Business question: How does gross profit change month by month?

SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS order_month,

    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS monthly_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY DATE_TRUNC('month', o.order_date)

ORDER BY order_month;

-- 12. Analyse monthly gross profit margin
-- Business question: What is the gross profit margin for each month?

SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS order_month,

    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(
                od.quantity * od.unit_price * (1 - od.discount_pct)
            ),
            0
        ),
        2
    ) AS monthly_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY DATE_TRUNC('month', o.order_date)

ORDER BY order_month;

-- 14. Calculate average order value
-- Business question: What is the average revenue generated per completed or shipped order?

SELECT
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct))
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped');

-- 15. Revenue by product category
-- Business question: Which product categories generate the most and least revenue?

SELECT
    p.category,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN products AS p
    ON od.product_id = p.product_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY p.category
ORDER BY total_revenue DESC;

-- 16. Gross profit by product category
-- Business question: Which product categories generate the most and least gross profit?

SELECT
    p.category,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS total_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN products AS p
    ON od.product_id = p.product_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY p.category
ORDER BY total_gross_profit DESC;

-- 17. Gross profit margin by product category
-- Business question: Which product categories have the highest and lowest gross profit margins?

SELECT
    p.category,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
            0
        ),
        2
    ) AS gross_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN products AS p
    ON od.product_id = p.product_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY p.category
ORDER BY gross_profit_margin_pct DESC;

-- 18. Revenue by product
-- Business question: Which products generate the most and least revenue?

SELECT
    p.product_name,
    p.category,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN products AS p
    ON od.product_id = p.product_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY total_revenue DESC;

-- 19. Gross profit by individual product
-- Business question: Which products generate the most and least gross profit?

SELECT
    p.product_name,
    p.category,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS total_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN products AS p
    ON od.product_id = p.product_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY total_gross_profit DESC;

-- 20. Gross profit margin by individual product
-- Business question: Which products have the highest and lowest gross profit margins?

SELECT
    p.product_name,
    p.category,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
            0
        ),
        2
    ) AS gross_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN products AS p
    ON od.product_id = p.product_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY
    p.product_id,
    p.product_name,
    p.category

ORDER BY gross_profit_margin_pct DESC;

-- 21. Revenue by customer segment
-- Business question: Which customer segments generate the most and least revenue?

SELECT
    c.customer_segment,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY c.customer_segment
ORDER BY total_revenue DESC;

-- 22. Gross profit by customer segment
-- Business question: Which customer segments generate the most and least gross profit?

SELECT
    c.customer_segment,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS total_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY c.customer_segment
ORDER BY total_gross_profit DESC;

-- 23. Gross profit margin by customer segment
-- Business question: Which customer segments have the highest and lowest gross profit margins?

SELECT
    c.customer_segment,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
            0
        ),
        2
    ) AS gross_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY c.customer_segment
ORDER BY gross_profit_margin_pct DESC;

-- 24. Revenue by province
-- Business question: Which provinces generate the most and least revenue?

SELECT
    c.province,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY c.province
ORDER BY total_revenue DESC;

-- 25. Gross profit by province
-- Business question: Which provinces generate the most and least gross profit?

SELECT
    c.province,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS total_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY c.province
ORDER BY total_gross_profit DESC;

-- 26. Gross profit margin by province
-- Business question: Which provinces have the highest and lowest gross profit margins?

SELECT
    c.province,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
            0
        ),
        2
    ) AS gross_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY c.province
ORDER BY gross_profit_margin_pct DESC;

-- 27. Revenue by sales channel
-- Business question: Which sales channels generate the most and least revenue?

SELECT
    o.sales_channel,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY o.sales_channel
ORDER BY total_revenue DESC;

-- 28. Gross profit by sales channel
-- Business question: Which sales channels generate the most and least gross profit?

SELECT
    o.sales_channel,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS total_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY o.sales_channel
ORDER BY total_gross_profit DESC;

-- 29. Gross profit margin by sales channel
-- Business question: Which sales channels have the highest and lowest gross profit margins?

SELECT
    o.sales_channel,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ) * 100.0
        /
        NULLIF(
            SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
            0
        ),
        2
    ) AS gross_profit_margin_pct

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY o.sales_channel
ORDER BY gross_profit_margin_pct DESC;

-- 30. Order volume by sales channel
-- Business question: How many completed and shipped orders does each sales channel generate?

SELECT
    sales_channel,
    COUNT(*) AS total_orders

FROM orders

WHERE order_status IN ('Completed', 'Shipped')

GROUP BY sales_channel
ORDER BY total_orders DESC;

-- 31. Average shipping time
-- Business question: How many days does the business take to ship an order on average?

SELECT
    ROUND(
        AVG(ship_date - order_date),
        2
    ) AS average_shipping_days

FROM orders

WHERE order_status IN ('Completed', 'Shipped');

-- 32. Average shipping time by sales channel
-- Business question: Which sales channels have the shortest and longest shipping times?

SELECT
    sales_channel,
    ROUND(
        AVG(ship_date - order_date),
        2
    ) AS average_shipping_days

FROM orders

WHERE order_status IN ('Completed', 'Shipped')

GROUP BY sales_channel
ORDER BY average_shipping_days;



