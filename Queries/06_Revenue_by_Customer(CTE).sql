WITH customer_revenue AS (
    SELECT 
        customer_id,
        SUM(quantity * price) AS revenue
    FROM Orders
    GROUP BY customer_id
)
SELECT 
    c.name,
    cr.revenue
FROM customer_revenue cr
JOIN Customers c ON cr.customer_id = c.customer_id
ORDER BY cr.revenue DESC;