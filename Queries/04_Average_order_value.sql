SELECT 
    AVG(order_total) AS avg_order_value
FROM (
    SELECT 
        order_id,
        SUM(quantity * price) AS order_total
    FROM Orders
    GROUP BY order_id
) sub;