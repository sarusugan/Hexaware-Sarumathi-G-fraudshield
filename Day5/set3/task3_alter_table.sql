
USE HospitalDB;

-- 1. Add insurance_id to Patient
ALTER TABLE Patient
ADD COLUMN insurance_id VARCHAR(30);

-- 2. Rename Billing table
ALTER TABLE Billing
RENAME TO PatientBilling;

-- 3. Drop the foreign key constraint
ALTER TABLE PatientBilling
DROP FOREIGN KEY billing_ibfk_1;

-- 4. Verify changes
DESCRIBE Patient;
SHOW TABLES;
SHOW CREATE TABLE PatientBilling;
