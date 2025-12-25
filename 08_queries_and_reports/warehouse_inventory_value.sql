SELECT 
    w.warehouse_name,
    SUM(i.quantity * p.price) AS inventory_value
FROM inventory_stock i
JOIN products p ON p.product_id = i.product_id
JOIN warehouses w ON w.warehouse_id = i.warehouse_id
GROUP BY w.warehouse_name;
