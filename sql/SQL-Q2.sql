SELECT 'orders'  AS table_name, COUNT(*) AS row_count FROM orders
UNION ALL SELECT 'customers', COUNT(*) FROM customers 
UNION ALL SELECT 'products', COUNT(*) FROM products 
UNION ALL SELECT 'stores', COUNT(*) FROM stores;