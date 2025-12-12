USE ecommerce;

DELIMITER //

DROP PROCEDURE IF EXISTS retrieveProductIdBySku;

CREATE PROCEDURE retrieveProductIdBySku(
    IN input_sku VARCHAR(100)
)

BEGIN

    SELECT product_id
    FROM products
    WHERE sku = input_sku;

end //

CREATE PROCEDURE retrieveAllProductSizes(
    IN input_product_id INT UNSIGNED
)
BEGIN
    SELECT s.size_id, s.size_value
    FROM products_sizes ps
    JOIN sizes s ON ps.size_id = s.size_id
    WHERE ps.product_id = input_product_id
    ORDER BY s.size_value;
END//

DELIMITER ;