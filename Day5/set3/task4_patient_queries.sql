-- DAY 5 - SET 3 - TASK 4
-- INSERT, UPDATE, DELETE AND RETRIEVAL

USE HospitalRecordsDB;
GO

-- 1. INSERT A NEW PATIENT
INSERT INTO dbo.Patient
(
    PatientName,
    Address,
    insurance_id
)
VALUES
(
    N'Test Patient',
    N'Erode',
    N'INS-TEST-100'
);

DECLARE @DemoPatientID INT = CONVERT(INT, SCOPE_IDENTITY());

-- 2. INSERT A VISIT FOR THE NEW PATIENT
DECLARE @NewVisit TABLE (VisitID INT);

INSERT INTO dbo.Visit
(
    PatientID,
    DoctorID,
    VisitDate,
    Diagnosis,
    Prescription
)
OUTPUT inserted.VisitID INTO @NewVisit(VisitID)
VALUES
(
    @DemoPatientID,
    1,
    '2026-12-20',
    N'Routine check-up',
    N'General advice'
);

-- 3. INSERT BILLING FOR THE NEW VISIT
INSERT INTO dbo.VisitBilling
(
    VisitID,
    BillAmount
)
SELECT
    VisitID,
    400.00
FROM @NewVisit;
GO

-- 4. UPDATE PATIENT ADDRESS
UPDATE dbo.Patient
SET Address = N'Namakkal'
WHERE PatientName = N'Test Patient'
  AND insurance_id = N'INS-TEST-100';
GO

-- VERIFY UPDATED RECORD
SELECT *
FROM dbo.Patient
WHERE insurance_id = N'INS-TEST-100';
GO

-- 5. RETRIEVE PATIENTS WHO VISITED IN DECEMBER 2026
SELECT DISTINCT
    p.PatientID,
    p.PatientName,
    v.VisitDate,
    v.Diagnosis
FROM dbo.Patient AS p
INNER JOIN dbo.Visit AS v
    ON p.PatientID = v.PatientID
WHERE v.VisitDate >= '20261201'
  AND v.VisitDate < '20270101'
ORDER BY v.VisitDate;
GO

-- 6. RETRIEVE DOCTORS IN THE CARDIOLOGY DEPARTMENT
SELECT
    d.DoctorID,
    d.DoctorName,
    dep.DepartmentName
FROM dbo.Doctor AS d
INNER JOIN dbo.Department AS dep
    ON d.DepartmentID = dep.DepartmentID
WHERE dep.DepartmentName LIKE N'%Cardio%';
GO

-- 7. PATIENTS WHOSE NAMES START WITH A
SELECT
    PatientID,
    PatientName
FROM dbo.Patient
WHERE PatientName LIKE N'A%';
GO

-- 8. DELETE THE DEMONSTRATION VISIT
-- Its billing record is deleted through ON DELETE CASCADE.
DELETE FROM dbo.Visit
WHERE Diagnosis = N'Routine check-up'
  AND PatientID IN
  (
      SELECT PatientID
      FROM dbo.Patient
      WHERE insurance_id = N'INS-TEST-100'
  );
GO

-- 9. DELETE THE DEMONSTRATION PATIENT
DELETE FROM dbo.Patient
WHERE insurance_id = N'INS-TEST-100';
GO

-- 10. VERIFY DELETION
SELECT *
FROM dbo.Patient
WHERE insurance_id = N'INS-TEST-100';

SELECT *
FROM dbo.Visit
WHERE Diagnosis = N'Routine check-up';
GO