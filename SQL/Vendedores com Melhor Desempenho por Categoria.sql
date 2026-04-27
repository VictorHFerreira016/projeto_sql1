WITH seller_category_revenue AS (
    SELECT
        s.seller_id,
        p.product_category_name,
        SUM(oi.price) AS total_revenue,
        RANK() OVER (
            PARTITION BY p.product_category_name 
            ORDER BY SUM(oi.price) DESC
        ) AS rank
    FROM order_item oi
    JOIN product p ON oi.product_id = p.product_id
    JOIN seller s ON oi.seller_id = s.seller_id
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY s.seller_id, p.product_category_name
)
SELECT
    product_category_name,
    seller_id,
    ROUND(total_revenue::numeric, 2) AS total_revenue,
    rank
FROM seller_category_revenue
WHERE rank <= 3
ORDER BY product_category_name, rank;