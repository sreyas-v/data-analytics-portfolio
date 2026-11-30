-- 1. Gross profit by discount level
-- Business question: How does the discount level affect gross profit?

SELECT
    od.discount_pct,
    COUNT(*) AS total_order_lines,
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

GROUP BY od.discount_pct
ORDER BY od.discount_pct;

-- 2. Average gross profit per order line by discount level
-- Business question: Which discount levels generate the highest average gross profit per line?

SELECT
    od.discount_pct,
    COUNT(*) AS total_order_lines,
    ROUND(
        AVG(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS average_gross_profit

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY od.discount_pct
ORDER BY od.discount_pct;

-- 3. Gross profit margin by discount level
-- Business question: How does the discount level affect gross profit margin?

SELECT
    od.discount_pct,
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

GROUP BY od.discount_pct
ORDER BY od.discount_pct;

-- 4. Loss-making order lines by discount level
-- Business question: Which discount levels result in negative gross profit?

SELECT
    od.discount_pct,
    COUNT(*) AS loss_making_order_lines,
    ROUND(
        SUM(
            (od.quantity * od.unit_price * (1 - od.discount_pct))
            - (od.quantity * od.unit_cost)
        ),
        2
    ) AS total_gross_loss

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')
    AND (
        (od.quantity * od.unit_price * (1 - od.discount_pct))
        - (od.quantity * od.unit_cost)
    ) < 0

GROUP BY od.discount_pct
ORDER BY od.discount_pct;

-- 5. Identify high-revenue, low-margin products
-- Business question: Which products generate high revenue but have relatively low margins?

SELECT
    p.product_name,
    p.category,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue,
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

ORDER BY
    total_revenue DESC;

    -- 6. Compare product discounts and profitability
-- Business question: Are low-margin products receiving higher average discounts?

SELECT
    p.product_name,
    p.category,
    ROUND(AVG(od.discount_pct) * 100, 2) AS average_discount_pct,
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

ORDER BY gross_profit_margin_pct;

-- 7. Compare average selling price and unit cost by product
-- Business question: Which products have a relatively high cost compared with selling price?

SELECT
    p.product_name,
    p.category,
    ROUND(AVG(od.unit_price), 2) AS average_selling_price,
    ROUND(AVG(od.unit_cost), 2) AS average_unit_cost,
    ROUND(
        (AVG(od.unit_price) - AVG(od.unit_cost)),
        2
    ) AS average_price_cost_difference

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

ORDER BY average_price_cost_difference;

-- 8. Average order value by customer segment
-- Business question: Which customer segments generate the highest average revenue per order?

SELECT
    c.customer_segment,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct))
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id
INNER JOIN customers AS c
    ON o.customer_id = c.customer_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY c.customer_segment
ORDER BY average_order_value DESC;

-- 9. Average order value by sales channel
-- Business question: Which sales channels generate the highest average revenue per order?

SELECT
    o.sales_channel,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct))
        / COUNT(DISTINCT o.order_id),
        2
    ) AS average_order_value

FROM orders AS o
INNER JOIN order_details AS od
    ON o.order_id = od.order_id

WHERE o.order_status IN ('Completed', 'Shipped')

GROUP BY o.sales_channel
ORDER BY average_order_value DESC;

-- 10. Revenue and gross profit by province with customer count
-- Business question: How does customer count relate to provincial revenue and gross profit?

SELECT
    c.province,
    COUNT(DISTINCT c.customer_id) AS total_customers,
    ROUND(
        SUM(od.quantity * od.unit_price * (1 - od.discount_pct)),
        2
    ) AS total_revenue,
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
ORDER BY total_revenue DESC;

