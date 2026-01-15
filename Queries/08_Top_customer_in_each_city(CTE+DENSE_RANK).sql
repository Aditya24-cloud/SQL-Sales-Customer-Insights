WITH city_customer_revenue AS (
    SELECT 
        c.city,
        c.name,
        SUM(o.quantity * o.price) AS revenue,
        DENSE_RANK() OVER (
            PARTITION BY c.city
            ORDER BY SUM(o.quantity * o.price) DESC
        ) AS rank
    FROM Orders o
    JOIN Customers c ON o.customer_id = c.customer_id
    GROUP BY c.city, c.name
)
SELECT city, name, revenue
FROM city_customer_revenue
WHERE rank = 1;