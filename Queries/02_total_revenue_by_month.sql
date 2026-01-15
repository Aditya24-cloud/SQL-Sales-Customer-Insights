SELECT 
   TO_CHAR(order_date, 'YYYY-MM') AS months,
   SUM(quantity*price) AS total_revenue
FROM Orders
GROUP BY months
ORDER BY months;