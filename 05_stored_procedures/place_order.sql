DELIMITER $$

CREATE PROCEDURE place_order(
    IN p_customer_id INT,
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_qty INT
)
BEGIN
    DECLARE stock_qty INT;

    START TRANSACTION;

    SELECT quantity INTO stock_qty
    FROM inventory_stock
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id
    FOR UPDATE;

    IF stock_qty < p_qty THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Insufficient stock';
    END IF;

    INSERT INTO orders(customer_id) VALUES (p_customer_id);

    INSERT INTO order_items(order_id, product_id, quantity, price)
    VALUES (
        LAST_INSERT_ID(),
        p_product_id,
        p_qty,
        (SELECT price FROM products WHERE product_id=p_product_id)
    );

    UPDATE inventory_stock
    SET quantity = quantity - p_qty
    WHERE product_id=p_product_id AND warehouse_id=p_warehouse_id;

    COMMIT;
END$$
DELIMITER ;
