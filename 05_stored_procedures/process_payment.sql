DELIMITER $$

CREATE PROCEDURE process_payment(
    IN p_order_id INT,
    IN p_amount DECIMAL(10,2)
)
BEGIN
    DECLARE order_total DECIMAL(10,2);
    DECLARE paid_total DECIMAL(10,2);

    START TRANSACTION;

    SELECT SUM(quantity*price)
    INTO order_total
    FROM order_items
    WHERE order_id=p_order_id;

    SELECT IFNULL(SUM(amount),0)
    INTO paid_total
    FROM payments
    WHERE order_id=p_order_id;

    IF paid_total + p_amount > order_total THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Overpayment not allowed';
    END IF;

    INSERT INTO payments(order_id, amount)
    VALUES (p_order_id, p_amount);

    IF paid_total + p_amount = order_total THEN
        UPDATE orders SET status='PAID'
        WHERE order_id=p_order_id;
    END IF;

    COMMIT;
END$$
DELIMITER ;
