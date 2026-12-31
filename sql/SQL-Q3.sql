SELECT order_status, COUNT(*) AS orders,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM orders),2)AS pct
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

SELECT MIN (order_datetime) AS min_dt, MAX(order_datetime) AS max_dt
FROM orders;	   
	   