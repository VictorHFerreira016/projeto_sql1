SELECT
    c.customer_unique_id,
    customer_total.total_spent
FROM (
    SELECT
        c2.customer_unique_id,
        SUM(oi.price) AS total_spent
    FROM orders o
    JOIN customer c2 ON o.customer_id = c2.customer_id
    JOIN order_item oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c2.customer_unique_id
) AS customer_total
JOIN customer c ON customer_total.customer_unique_id = c.customer_unique_id
ORDER BY total_spent DESC
LIMIT 10;