-- DAY 5 - SET 1 - TASK 3
-- INSERT SAMPLE DATA

USE RetailInventoryDB;
GO

-- Clear existing records in foreign-key order
DELETE FROM Inventory;
DELETE FROM Product;
DELETE FROM Supplier;
DELETE FROM Warehouse;
DELETE FROM Category;
GO

-- 1. CATEGORY: 10 RECORDS
INSERT INTO Category
(CategoryID, CategoryName)
VALUES
(1, 'Electronics'),
(2, 'Furniture'),
(3, 'Clothing'),
(4, 'Groceries'),
(5, 'Books'),
(6, 'Sports'),
(7, 'Kitchen'),
(8, 'Toys'),
(9, 'Stationery'),
(10, 'Accessories');
GO

-- 2. SUPPLIER: 10 RECORDS
INSERT INTO Supplier
(SupplierID, SupplierName, Phone)
VALUES
(1, 'ABC Suppliers', '9876543210'),
(2, 'XYZ Traders', '9876543211'),
(3, 'Global Supply', '9876543212'),
(4, 'City Distributors', '9876543213'),
(5, 'Prime Suppliers', '9876543214'),
(6, 'Smart Traders', '9876543215'),
(7, 'Metro Supplies', '9876543216'),
(8, 'Star Distributors', '9876543217'),
(9, 'National Suppliers', '9876543218'),
(10, 'Best Traders', '9876543219');
GO

-- 3. WAREHOUSE: 10 RECORDS
INSERT INTO Warehouse
(WarehouseID, WarehouseName)
VALUES
(1, 'Chennai Warehouse'),
(2, 'Bangalore Warehouse'),
(3, 'Mumbai Warehouse'),
(4, 'Delhi Warehouse'),
(5, 'Hyderabad Warehouse'),
(6, 'Pune Warehouse'),
(7, 'Kochi Warehouse'),
(8, 'Coimbatore Warehouse'),
(9, 'Madurai Warehouse'),
(10, 'Salem Warehouse');
GO

-- 4. PRODUCT: 10 RECORDS
INSERT INTO Product
(SKU, ProductName, CategoryID, SupplierID)
VALUES
(101, 'Laptop', 1, 1),
(102, 'Office Chair', 2, 2),
(103, 'T-Shirt', 3, 3),
(104, 'Rice Bag', 4, 4),
(105, 'Python Book', 5, 5),
(106, 'Football', 6, 6),
(107, 'Cooking Pan', 7, 7),
(108, 'Toy Car', 8, 8),
(109, 'Notebook', 9, 9),
(110, 'Headphones', 10, 10);
GO

-- 5. INVENTORY: 10 RECORDS
INSERT INTO Inventory
(SKU, WarehouseID, Quantity, ReorderLevel)
VALUES
(101, 1, 20, 5),
(102, 2, 15, 5),
(103, 3, 50, 10),
(104, 4, 30, 8),
(105, 5, 40, 10),
(106, 6, 25, 5),
(107, 7, 18, 4),
(108, 8, 35, 8),
(109, 9, 60, 15),
(110, 10, 22, 5);
GO

-- VERIFY ALL FIVE TABLES
SELECT * FROM Category;
SELECT * FROM Supplier;
SELECT * FROM Warehouse;
SELECT * FROM Product;
SELECT * FROM Inventory;
GO