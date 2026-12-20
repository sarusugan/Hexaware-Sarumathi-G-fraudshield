
USE HospitalDB;

-- 1. VIEW PATIENTS BEFORE UPDATE
SELECT * FROM Patient;

-- 2. UPDATE PATIENT PHONE NUMBER
UPDATE Patient
SET Phone = '9111111111'
WHERE PatientID = 1;

-- 3. VIEW UPDATED PATIENT
SELECT * FROM Patient
WHERE PatientID = 1;

-- 4. DELETE A PATIENT WITHOUT VISITS
-- Patient 10 has a visit, so delete a test patient instead.
INSERT INTO Patient
(PatientID, PatientName, Phone, DateOfBirth)
VALUES
(11, 'Test Patient', '9111111112', '1999-01-01');

DELETE FROM Patient
WHERE PatientID = 11;

-- 5. PATIENTS WHO VISITED IN NOVEMBER 2026
SELECT DISTINCT P.PatientID, P.PatientName, V.VisitDate
FROM Patient P
JOIN Visit V ON P.PatientID = V.PatientID
WHERE V.VisitDate BETWEEN '2026-11-01' AND '2026-11-30';

-- 6. DOCTORS IN THE CARDIOLOGY DEPARTMENT
SELECT D.DoctorID, D.DoctorName, DP.DepartmentName
FROM Doctor D
JOIN Department DP
ON D.DepartmentID = DP.DepartmentID
WHERE DP.DepartmentName LIKE '%Cardio%';
