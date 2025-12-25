# Performance Optimization Notes

## Indexes Added
- inventory_stock(product_id, warehouse_id)
- order_items(order_id)
- payments(order_id)

## Reasoning
These indexes speed up:
- Order placement stock checks
- Payment aggregation
- Sales and inventory reports

Indexes were intentionally kept minimal to avoid write overhead.
