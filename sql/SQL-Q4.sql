SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END)      AS null_oid,
	SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END)   AS null_oid,
    SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END)         AS bad_qty
FROM orders;

SELECT
  (SELECT COUNT (*) FROM orders o LEFT JOIN customers c
     ON o.customer_id = c.customer_id WHERE c.customer_id IS NULL) AS orphan_cust,
  (SELECT COUNT (*) FROM orders o LEFT JOIN products p
     ON o.product_id = p.product_id WHERE p.product_id IS NULL) AS orphan_prod,	
  (SELECT COUNT (*) FROM orders o LEFT JOIN stores s
     ON o.store_id = s.store_id WHERE s.store_id IS NULL) AS orphan_store;
	  	 
  	 