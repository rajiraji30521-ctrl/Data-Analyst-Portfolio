SELECT * FROM monthly_revenue
ORDER BY month;

CREATE OR REPLACE VIEW top_customers AS
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(i.price)::numeric, 2) AS total_spending
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items i
    ON o.order_id = i.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_unique_id
ORDER BY total_spending DESC
LIMIT 10;

SELECT * FROM top_customers;

CREATE OR REPLACE VIEW monthly_orders AS
SELECT
    DATE_TRUNC('month', order_purchase_timestamp) AS month,
    COUNT(*) AS total_orders
FROM orders
GROUP BY month;

SELECT * FROM monthly_orders
ORDER BY month;

CREATE OR REPLACE VIEW delivery_summary AS
SELECT
    COUNT(*) AS total_delivered,
    COUNT(*) FILTER (
        WHERE order_delivered_customer_date >
              order_estimated_delivery_date
    ) AS late_orders,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (
            order_delivered_customer_date -
            order_purchase_timestamp
        )) / 86400)::numeric,
        2
    ) AS avg_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;

SELECT * FROM delivery_summary;

CREATE OR REPLACE VIEW category_revenue AS
SELECT
    COALESCE(c.product_category_name_english, 'Unknown') AS category,
    COUNT(*) AS items_sold,
    ROUND(SUM(i.price)::numeric, 2) AS revenue
FROM order_items i
JOIN products p
    ON i.product_id = p.product_id
LEFT JOIN category_translation c
    ON p.product_category_name = c.product_category_name
GROUP BY category;

SELECT *
FROM category_revenue
ORDER BY revenue DESC;


SELECT table_name
FROM information_schema.views
WHERE table_schema = 'public';

SELECT * FROM monthly_revenue
ORDER BY month;

SELECT * FROM monthly_orders
ORDER BY month;

SELECT * FROM delivery_summary;

SELECT * FROM top_customers;

SELECT * FROM monthly_revenue
ORDER BY month;

SELECT *
FROM category_revenue
ORDER BY revenue DESC;

SELECT
    payment_type,
    COUNT(*) AS payment_count,
    ROUND(SUM(payment_value)::numeric, 2) AS total_payment
FROM payments
GROUP BY payment_type
ORDER BY payment_count DESC;

WITH customer_base AS (
    SELECT
        c.customer_unique_id,
        MAX(o.order_purchase_timestamp) AS last_purchase,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(i.price) AS total_spending

    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items i
        ON o.order_id = i.order_id

    WHERE o.order_status = 'delivered'

    GROUP BY c.customer_unique_id
),

rfm AS (
    SELECT
        *,
        (
            (SELECT MAX(order_purchase_timestamp)
             FROM orders
             WHERE order_status = 'delivered')::date
            - last_purchase::date
        ) AS recency_days,

        NTILE(5) OVER (
            ORDER BY last_purchase DESC
        ) AS r_score,

        NTILE(5) OVER (
            ORDER BY total_orders ASC
        ) AS f_score,

        NTILE(5) OVER (
            ORDER BY total_spending ASC
        ) AS m_score

    FROM customer_base
)

SELECT
    customer_unique_id,
    last_purchase,
    total_orders,
    ROUND(total_spending::numeric, 2) AS total_spending,
    recency_days,
    r_score,
    f_score,
    m_score,

    CASE
        WHEN total_orders = 1 THEN 'One-time'
        ELSE 'Repeat'
    END AS customer_type,

    CASE
        WHEN r_score >= 4 AND f_score >= 4 AND m_score >= 4
            THEN 'Champions'

        WHEN r_score >= 3 AND f_score >= 3
            THEN 'Loyal Customers'

        WHEN r_score >= 4 AND f_score <= 2
            THEN 'Recent Customers'

        WHEN r_score <= 2 AND f_score >= 3
            THEN 'At Risk'

        ELSE 'Needs Attention'
    END AS customer_segment

FROM rfm;

SELECT
    p.product_id,
    COALESCE(
        ct.product_category_name_english,
        p.product_category_name,
        'Unknown'
    ) AS category,
    oi.seller_id,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS items_sold,
    ROUND(SUM(oi.price)::numeric, 2) AS revenue,
    ROUND(AVG(oi.price)::numeric, 2) AS avg_product_price,
    ROUND(SUM(oi.freight_value)::numeric, 2) AS total_freight

FROM order_items oi

JOIN orders o
    ON oi.order_id = o.order_id

JOIN products p
    ON oi.product_id = p.product_id

LEFT JOIN category_translation ct
    ON p.product_category_name = ct.product_category_name

WHERE o.order_status = 'delivered'

GROUP BY
    p.product_id,
    category,
    oi.seller_id

ORDER BY revenue DESC;

WITH delivery_data AS (
    SELECT
        o.order_id,
        o.order_purchase_timestamp,
        o.order_delivered_customer_date,
        o.order_estimated_delivery_date,

        EXTRACT(
            EPOCH FROM (
                o.order_delivered_customer_date
                - o.order_purchase_timestamp
            )
        ) / 86400 AS delivery_days,

        EXTRACT(
            EPOCH FROM (
                o.order_delivered_customer_date
                - o.order_estimated_delivery_date
            )
        ) / 86400 AS delay_days

    FROM orders o

    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
)

SELECT
    d.order_id,
    d.order_purchase_timestamp::date AS purchase_date,

    ROUND(d.delivery_days::numeric, 2) AS delivery_days,

    ROUND(d.delay_days::numeric, 2) AS delay_days,

    CASE
        WHEN d.delay_days > 0 THEN 'Late'
        ELSE 'On Time'
    END AS delivery_status,

    r.review_score,

    CASE
        WHEN r.review_score >= 4 THEN 'Positive'
        WHEN r.review_score = 3 THEN 'Neutral'
        ELSE 'Negative'
    END AS satisfaction

FROM delivery_data d

LEFT JOIN reviews r
    ON d.order_id = r.order_id;

