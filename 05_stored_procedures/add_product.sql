DELIMITER $$

CREATE PROCEDURE add_product(
    IN p_name VARCHAR(150),
    IN p_category_id INT,
    IN p_supplier_id INT,
    IN p_price DECIMAL(10,2)
)
BEGIN
    INSERT INTO products(product_name, category_id, supplier_id, price)
    VALUES (p_name, p_category_id, p_supplier_id, p_price);
END$$
DELIMITER ;
