DELIMITER $$

CREATE TRIGGER validate_inventory_before_insert
BEFORE INSERT ON inventory_stock
FOR EACH ROW
BEGIN
    IF NEW.quantity < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Inventory quantity cannot be negative';
    END IF;
END$$
DELIMITER ;
