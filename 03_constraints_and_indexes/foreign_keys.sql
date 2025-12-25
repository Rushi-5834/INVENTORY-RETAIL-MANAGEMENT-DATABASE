/*
foreign_keys.sql

NOTE:
All foreign key constraints are defined inline within table creation scripts
under the 02_schema/ directory.

This file exists intentionally for:
- Schema review clarity
- Relationship documentation
- Interview discussion reference

Foreign Key Relationships:
--------------------------------
orders.customer_id            → customers.customer_id
order_items.order_id          → orders.order_id
order_items.product_id        → products.product_id
payments.order_id             → orders.order_id
inventory_stock.product_id    → products.product_id
inventory_stock.warehouse_id  → warehouses.warehouse_id

No ALTER TABLE statements are required here.
*/
