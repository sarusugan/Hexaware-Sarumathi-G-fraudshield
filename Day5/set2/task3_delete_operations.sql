
USE BankAccountsDB;

-- Create a test table
CREATE TABLE TestOperations (
    ID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50) NOT NULL
);

-- Insert sample records
INSERT INTO TestOperations (Name)
VALUES
('Arun'),
('Priya'),
('Kumar'),
('Divya'),
('Ravi');

-- View original records
SELECT * FROM TestOperations;

-- 1. DELETE: Remove selected rows
DELETE FROM TestOperations
WHERE ID = 1;

SELECT * FROM TestOperations;

-- 2. TRUNCATE: Remove all rows
TRUNCATE TABLE TestOperations;

SELECT * FROM TestOperations;

-- Insert another record to check identity
INSERT INTO TestOperations (Name)
VALUES ('Meena');

SELECT * FROM TestOperations;

-- 3. DROP: Remove the complete table
DROP TABLE TestOperations;

-- Verify table removal
SHOW TABLES;
