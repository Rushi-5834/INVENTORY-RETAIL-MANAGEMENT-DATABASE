CREATE VIEW customer_orders_view AS
SELECT 
    c.customer_name,
    o.order_id,
    o.order_date,
    o.status
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id;
