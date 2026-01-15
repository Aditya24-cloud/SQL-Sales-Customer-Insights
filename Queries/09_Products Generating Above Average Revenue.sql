SELECT 
    p.product_name,
    SUM(o.quantity * o.price) AS product_revenue
FROM Orders o
JOIN Products p ON o.product_id = p.product_id
GROUP BY p.product_name
HAVING SUM(o.quantity * o.price) >
       (
           SELECT AVG(product_revenue)
           FROM (
               SELECT SUM(quantity * price) AS product_revenue
               FROM Orders
               GROUP BY product_id
           ) sub
       );