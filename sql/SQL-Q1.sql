PRAGMA table_info(orders);

SELECT order_id, order_datetime, customer_id, store_id, quantity, order_status
FROM orders
LIMIT 5;
