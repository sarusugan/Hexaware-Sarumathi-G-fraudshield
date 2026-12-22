-- DAY 5 - SET 1 - TASK 3
-- FOUR DELIBERATELY FAILING INSERTS

USE RetailInventoryDB;
GO

-- TEST 1: DUPLICATE PRIMARY KEY
BEGIN TRY
    INSERT INTO Category
    VALUES (1, 'Duplicate Electronics');
END TRY
BEGIN CATCH
    PRINT 'Test 1 - Duplicate key rejected: '
          + ERROR_MESSAGE();
END CATCH;
GO

-- TEST 2: MISSING PARENT RECORD
BEGIN TRY
    INSERT INTO Product
    VALUES (111, 'New Laptop', 999, 1);
END TRY
BEGIN CATCH
    PRINT 'Test 2 - Missing parent rejected: '
          + ERROR_MESSAGE();
END CATCH;
GO

-- TEST 3: NEGATIVE QUANTITY
BEGIN TRY
    INSERT INTO Inventory
    VALUES (101, 1, -10, 5);
END TRY
BEGIN CATCH
    PRINT 'Test 3 - Negative quantity rejected: '
          + ERROR_MESSAGE();
END CATCH;
GO

-- TEST 4: NULL MANDATORY VALUE
BEGIN TRY
    INSERT INTO Supplier
    VALUES (11, NULL, '9876543220');
END TRY
BEGIN CATCH
    PRINT 'Test 4 - NULL value rejected: '
          + ERROR_MESSAGE();
END CATCH;
GO