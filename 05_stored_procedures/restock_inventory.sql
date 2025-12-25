DELIMITER $$

CREATE PROCEDURE restock_inventory(
    IN p_product_id INT,
    IN p_warehouse_id INT,
    IN p_qty INT
)
BEGIN
    UPDATE inventory_stock
    SET quantity = quantity + p_qty
    WHERE product_id = p_product_id
      AND warehouse_id = p_warehouse_id;
END$$
DELIMITER ;
