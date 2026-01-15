WITH customer_revenue AS (
    SELECT 
        customer_id,
        SUM(quantity * price) AS revenue
    FROM Orders
    GROUP BY customer_id
)
SELECT 
    c.name,
    revenue,
    DENSE_RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM customer_revenue cr
JOIN Customers c ON cr.customer_id = c.customer_id;
