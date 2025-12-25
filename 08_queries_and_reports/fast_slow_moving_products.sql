SELECT p.product_name,
       SUM(oi.quantity) AS total_sold,
       CASE
           WHEN SUM(oi.quantity)>=50 THEN 'FAST'
           ELSE 'SLOW'
       END AS movement
FROM order_items oi
JOIN products p ON p.product_id=oi.product_id
GROUP BY p.product_name;
