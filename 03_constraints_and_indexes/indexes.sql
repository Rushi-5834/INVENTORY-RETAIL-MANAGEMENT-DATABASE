CREATE INDEX idx_inventory_product_warehouse
ON inventory_stock(product_id, warehouse_id);

CREATE INDEX idx_order_items_order
ON order_items(order_id);

CREATE INDEX idx_payments_order
ON payments(order_id);
