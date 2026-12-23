
USE FraudShieldDB;
GO

-- 1. Insert 10 FraudFlag records
INSERT INTO FraudFlag
(
    TransactionID,
    RiskScore,
    Reason,
    FlaggedAt,
    ReviewStatus
)
VALUES
(1, 85.50, 'Multiple transactions detected', GETDATE(), 'Pending'),
(2, 90.00, 'Unusual transaction amount', GETDATE(), 'Pending'),
(3, 75.25, 'Suspicious merchant activity', GETDATE(), 'Reviewed'),
(4, 88.75, 'High transaction frequency', GETDATE(), 'Pending'),
(5, 95.00, 'Possible card fraud', GETDATE(), 'Blocked'),
(6, 80.50, 'Unusual payment pattern', GETDATE(), 'Reviewed'),
(7, 87.25, 'Repeated payment attempts', GETDATE(), 'Pending'),
(8, 92.50, 'High risk transaction', GETDATE(), 'Pending'),
(9, 78.00, 'Suspicious transaction', GETDATE(), 'Reviewed'),
(10, 89.50, 'Unusual spending pattern', GETDATE(), 'Pending');
GO

-- 2. Insert 10 RiskRule records
INSERT INTO RiskRule
(
    RuleName,
    Threshold,
    Active
)
VALUES
('High Transaction Amount', 5000, 1),
('Multiple Transactions', 5, 1),
('Unusual Merchant Activity', 70, 1),
('High Risk Score', 80, 1),
('Repeated Payment Attempts', 3, 1),
('International Transaction', 75, 1),
('Late Night Transaction', 60, 1),
('New Merchant Transaction', 65, 1),
('High Frequency Transaction', 4, 1),
('Suspicious Spending Pattern', 85, 1);
GO

-- 3. Verify all records
SELECT COUNT(*) AS TotalFraudFlags FROM FraudFlag;
SELECT COUNT(*) AS TotalRiskRules FROM RiskRule;
GO
SELECT 'Customer' AS TableName, COUNT(*) AS TotalRows FROM Customer
UNION ALL
SELECT 'Card', COUNT(*) FROM Card
UNION ALL
SELECT 'Merchant', COUNT(*) FROM Merchant
UNION ALL
SELECT 'Transaction', COUNT(*) FROM [Transaction]
UNION ALL
SELECT 'FraudFlag', COUNT(*) FROM FraudFlag
UNION ALL
SELECT 'RiskRule', COUNT(*) FROM RiskRule;