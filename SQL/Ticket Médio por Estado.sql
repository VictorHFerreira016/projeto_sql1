SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS num_orders,
    ROUND(AVG(oi.price)::numeric, 2) AS avg_ticket
FROM orders o
JOIN order_item oi ON o.order_id = oi.order_id
JOIN customer c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY avg_ticket DESC;