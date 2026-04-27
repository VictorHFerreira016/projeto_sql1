WITH state_category_sales AS (
    SELECT
        c.customer_state,
        p.product_category_name,
        SUM(oi.price) AS total_sales,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_state 
            ORDER BY SUM(oi.price) DESC
        ) AS rank
    FROM orders o
    JOIN order_item oi ON o.order_id = oi.order_id
    JOIN product p ON oi.product_id = p.product_id
    JOIN customer c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_state, p.product_category_name
)
SELECT
    customer_state,
    product_category_name,
    ROUND(total_sales::numeric, 2) AS total_sales,
    rank
FROM state_category_sales
WHERE rank <= 5
ORDER BY customer_state, rank;