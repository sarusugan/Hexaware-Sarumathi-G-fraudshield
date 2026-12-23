
USE FraudShieldDB;
GO

-- Amount must be greater than zero
ALTER TABLE [Transaction]
ADD CONSTRAINT CK_Transaction_Amount
CHECK (Amount > 0);
GO

-- RiskScore must be between 0 and 100
ALTER TABLE FraudFlag
ADD CONSTRAINT CK_FraudFlag_RiskScore
CHECK (RiskScore BETWEEN 0 AND 100);
GO

-- Threshold cannot be negative
ALTER TABLE RiskRule
ADD CONSTRAINT CK_RiskRule_Threshold
CHECK (Threshold >= 0);
GO
