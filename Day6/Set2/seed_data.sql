-- DAY 6 - SET 2
-- SAMPLE DATA INSERTION

USE InsuranceDB;
GO

-- 1. CUSTOMERS
INSERT INTO dbo.Customers
(CustomerID, CustomerName, DateOfBirth, City)
VALUES
(1, 'Arun Kumar', '1985-04-12', 'Chennai'),
(2, 'Priya Sharma', '1980-08-20', 'Bangalore'),
(3, 'Karthik Raj', '1988-02-15', 'Mumbai'),
(4, 'Divya S', '1992-06-10', 'Chennai'),
(5, 'Ravi Kumar', '1978-11-25', 'Delhi'),
(6, 'Meena Devi', '1984-03-18', 'Coimbatore'),
(7, 'Suresh B', '1990-09-05', 'Hyderabad'),
(8, 'Nisha Rao', '1995-01-30', 'Pune');
GO

-- 2. AGENTS
INSERT INTO dbo.Agents
(AgentID, AgentName)
VALUES
(1, 'Ramesh'),
(2, 'Suresh'),
(3, 'Meena'),
(4, 'Kavitha'),
(5, 'Vijay');
GO

-- 3. PRODUCTS
INSERT INTO dbo.Products
(ProductID, ProductName)
VALUES
(1, 'Health Insurance'),
(2, 'Vehicle Insurance'),
(3, 'Life Insurance'),
(4, 'Travel Insurance');
GO

-- 4. POLICIES
INSERT INTO dbo.Policies
(
    PolicyID,
    PolicyNumber,
    CustomerID,
    ProductID,
    AgentID,
    StartDate,
    ExpiryDate,
    Premium,
    PolicyStatus
)
VALUES
(1, 'POL-1001', 1, 1, 1, '2026-01-01', '2027-01-05', 20000, 'Active'),
(2, 'POL-1002', 1, 3, 1, '2025-02-01', '2027-05-15', 18000, 'Active'),
(3, 'POL-1003', 2, 2, 2, '2025-03-01', '2027-06-10', 15000, 'Active'),
(4, 'POL-1004', 2, 2, 2, '2026-02-01', '2027-01-10', 20000, 'Active'),
(5, 'POL-1005', 3, 4, 3, '2025-04-01', '2027-07-20', 8000, 'Active'),
(6, 'POL-1006', 3, 3, 3, '2025-05-01', '2027-08-15', 22000, 'Active'),
(7, 'POL-1007', 4, 1, 4, '2025-06-01', '2027-09-10', 11000, 'Active'),
(8, 'POL-1008', 8, 3, 4, '2025-07-01', '2026-06-30', 20000, 'Expired'),
(9, 'POL-1009', 6, 4, 5, '2025-08-01', '2027-10-15', 9000, 'Active'),
(10, 'POL-1010', 5, 1, 5, '2025-09-01', '2027-01-12', 15000, 'Active'),
(11, 'POL-1011', 5, 2, 5, '2026-03-01', '2027-01-18', 10000, 'Active'),
(12, 'POL-1012', 7, 4, 2, '2026-04-01', '2026-05-01', 0, 'Expired');
GO

-- 5. CLAIMS
INSERT INTO dbo.Claims
(
    ClaimID,
    PolicyID,
    ClaimDate,
    SettlementDate,
    ClaimAmount,
    ClaimStatus,
    DamageCategory
)
VALUES
(501, 1, '2026-02-10', '2026-02-18', 2000, 'Settled', 'Medical'),
(502, 1, '2026-03-05', NULL,         3000, 'Pending', 'Medical'),
(503, 7, '2026-04-12', '2026-04-26', 5000, 'Settled', 'Medical'),
(504, 6, '2026-05-10', '2026-05-22', 9000, 'Settled', 'Life'),
(505, 6, '2026-06-15', NULL,         4000, 'Pending', 'Other'),
(506, 3, '2026-07-01', '2026-07-09', 6000, 'Settled', 'Accident'),
(507, 4, '2026-08-20', '2026-09-04', 8000, 'Settled', 'Accident'),
(508, 4, '2026-09-15', NULL,         7000, 'Under Review', 'Other');
GO

-- VERIFY RECORD COUNTS
SELECT 'Customers' AS TableName, COUNT(*) AS TotalRecords
FROM dbo.Customers
UNION ALL
SELECT 'Agents', COUNT(*) FROM dbo.Agents
UNION ALL
SELECT 'Products', COUNT(*) FROM dbo.Products
UNION ALL
SELECT 'Policies', COUNT(*) FROM dbo.Policies
UNION ALL
SELECT 'Claims', COUNT(*) FROM dbo.Claims;
GO