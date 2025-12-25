CREATE VIEW low_stock_alert AS
SELECT 
    p.product_name,
    w.warehouse_name,
    i.quantity
FROM inventory_stock i
JOIN products p ON p.product_id = i.product_id
JOIN warehouses w ON w.warehouse_id = i.warehouse_id
WHERE i.quantity < 5;
