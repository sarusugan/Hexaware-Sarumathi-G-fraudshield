USE RetailReservationDB;

DELIMITER //

CREATE PROCEDURE ReserveStock(
    IN p_customer_id INT,
    IN p_product1 INT,
    IN p_quantity1 INT,
    IN p_product2 INT,
    IN p_quantity2 INT
)
BEGIN
    DECLARE v_stock1 INT;
    DECLARE v_stock2 INT;
    DECLARE v_price1 DECIMAL(10,2);
    DECLARE v_price2 DECIMAL(10,2);
    DECLARE v_total DECIMAL(12,2);
    DECLARE v_order_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Lock and check first product
    SELECT stock, price
    INTO v_stock1, v_price1
    FROM Products
    WHERE product_id = p_product1
    FOR UPDATE;

    -- Lock and check second product
    SELECT stock, price
    INTO v_stock2, v_price2
    FROM Products
    WHERE product_id = p_product2
    FOR UPDATE;

    -- Validate quantities and available stock
    IF p_quantity1 <= 0 OR p_quantity2 <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Quantity must be greater than zero';
    END IF;

    IF v_stock1 < p_quantity1 OR v_stock2 < p_quantity2 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient stock';
    END IF;

    SET v_total =
        (v_price1 * p_quantity1) +
        (v_price2 * p_quantity2);

    -- Decrease stock
    UPDATE Products
    SET stock = stock - p_quantity1
    WHERE product_id = p_product1;

    UPDATE Products
    SET stock = stock - p_quantity2
    WHERE product_id = p_product2;

    -- Insert order
    INSERT INTO Orders
    (customer_id, order_date, order_status, total_amount)
    VALUES
    (p_customer_id, CURDATE(), 'Reserved', v_total);

    SET v_order_id = LAST_INSERT_ID();

    -- Insert order lines
    INSERT INTO Order_Items
    (order_id, product_id, quantity, unit_price)
    VALUES
    (v_order_id, p_product1, p_quantity1, v_price1);

    INSERT INTO Order_Items
    (order_id, product_id, quantity, unit_price)
    VALUES
    (v_order_id, p_product2, p_quantity2, v_price2);

    COMMIT;
END//

DELIMITER ;

-- Check stock before reservation
SELECT * FROM Products;

-- Successful reservation
CALL ReserveStock(1, 1, 2, 3, 1);

-- Verify stock after reservation
SELECT * FROM Products;

-- Verify order
SELECT * FROM Orders;

-- Verify order lines
SELECT * FROM Order_Items;

-- Insufficient stock test
-- Product 8 has only 5 units, but we request 100.
-- This call should fail and roll back.
CALL ReserveStock(2, 8, 100, 3, 1);

-- Check stock and orders after failure.
-- Stock should remain unchanged for the failed transaction.
SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM Order_Items;