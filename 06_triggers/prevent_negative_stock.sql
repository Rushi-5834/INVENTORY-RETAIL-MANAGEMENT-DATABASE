DELIMITER $$

CREATE TRIGGER prevent_negative_stock
BEFORE UPDATE ON inventory_stock
FOR EACH ROW
BEGIN
    IF NEW.quantity < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT='Stock cannot be negative';
    END IF;
END$$
DELIMITER ;
