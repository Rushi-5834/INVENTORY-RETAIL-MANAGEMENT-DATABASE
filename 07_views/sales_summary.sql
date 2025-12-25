CREATE VIEW sales_summary AS
SELECT 
    o.order_id,
    o.order_date,
    SUM(oi.quantity * oi.price) AS order_total
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date;
