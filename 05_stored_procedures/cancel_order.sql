DELIMITER $$

CREATE PROCEDURE cancel_order(IN p_order_id INT)
BEGIN
    DECLARE order_status VARCHAR(20);

    START TRANSACTION;

    SELECT status INTO order_status
    FROM orders
    WHERE order_id=p_order_id
    FOR UPDATE;

    IF order_status='PAID' THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Paid order cannot be cancelled';
    END IF;

    UPDATE inventory_stock i
    JOIN order_items oi ON i.product_id=oi.product_id
    SET i.quantity=i.quantity+oi.quantity
    WHERE oi.order_id=p_order_id;

    UPDATE orders SET status='CANCELLED'
    WHERE order_id=p_order_id;

    COMMIT;
END$$
DELIMITER ;
