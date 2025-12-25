-- Business-level constraints

ALTER TABLE products
ADD CONSTRAINT chk_price_positive CHECK (price > 0);

ALTER TABLE inventory_stock
ADD CONSTRAINT chk_quantity_non_negative CHECK (quantity >= 0);

ALTER TABLE order_items
ADD CONSTRAINT chk_order_item_qty CHECK (quantity > 0);

ALTER TABLE payments
ADD CONSTRAINT chk_payment_amount CHECK (amount > 0);
