WITH ranked_reviews AS (
    SELECT
        order_id,
        review_score,
        ROW_NUMBER() OVER (
            PARTITION BY order_id
            ORDER BY review_creation_date DESC NULLS LAST,
                     review_answer_timestamp DESC NULLS LAST,
                     review_id DESC,
                     review_score DESC
        ) AS rn
    FROM olist.order_reviews
    WHERE review_score IS NOT NULL
),

item_summary AS (
    SELECT
        oi.order_id,
        COUNT(*) AS item_count,
        COUNT(DISTINCT oi.seller_id) AS seller_count,
        SUM(oi.price) AS total_price,
        SUM(oi.freight_value) AS total_freight,
        AVG(p.product_weight_g) AS avg_weight_g
    FROM olist.order_items oi
    LEFT JOIN olist.products p
        ON oi.product_id = p.product_id
    GROUP BY oi.order_id
)

SELECT
    o.order_id,
    o.order_purchase_timestamp,
    CASE WHEN r.review_score <= 2 THEN 1 ELSE 0 END AS low_review,
    c.customer_state,
    i.item_count,
    i.seller_count,
    i.total_price,
    i.total_freight,
    i.avg_weight_g,
    EXTRACT(EPOCH FROM (
        o.order_estimated_delivery_date -
        o.order_purchase_timestamp
    )) / 86400.0 AS promised_delivery_days
FROM olist.orders o
JOIN ranked_reviews r
    ON o.order_id = r.order_id AND r.rn = 1
LEFT JOIN item_summary i
    ON o.order_id = i.order_id
LEFT JOIN olist.customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
ORDER BY o.order_purchase_timestamp, o.order_id;
