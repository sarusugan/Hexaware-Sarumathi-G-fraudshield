-- DAY 5 - SET 3
-- SAMPLE DATA INSERTION

USE HospitalRecordsDB;
GO

-- PATIENT DATA
INSERT INTO dbo.Patient (PatientName, Address)
VALUES
(N'Arun Kumar', N'Chennai'),
(N'Priya S', N'Coimbatore'),
(N'Karthik R', N'Salem'),
(N'Meena Devi', N'Tiruchirappalli'),
(N'Rahul M', N'Madurai');
GO

-- DEPARTMENT DATA
INSERT INTO dbo.Department (DepartmentName)
VALUES
(N'Cardiology'),
(N'Orthopaedics'),
(N'Dermatology');
GO

-- DOCTOR DATA
INSERT INTO dbo.Doctor (DoctorName, DepartmentID)
VALUES
(N'Dr. Anand', 1),
(N'Dr. Lakshmi', 1),
(N'Dr. Suresh', 2),
(N'Dr. Divya', 2),
(N'Dr. Kumar', 3);
GO

-- VISIT DATA
INSERT INTO dbo.Visit
(
    PatientID,
    DoctorID,
    VisitDate,
    Diagnosis,
    Prescription
)
VALUES
(1, 1, '2026-12-02', N'Hypertension', N'Monitor blood pressure'),
(2, 2, '2026-12-04', N'Chest discomfort', N'Follow-up advised'),
(3, 3, '2026-11-10', N'Knee pain', N'Physiotherapy'),
(4, 4, '2026-10-18', N'Back pain', N'Exercise and review'),
(5, 5, '2026-12-12', N'Skin allergy', N'Topical medication'),
(1, 3, '2026-09-21', N'Shoulder pain', N'Review after two weeks'),
(2, 5, '2026-08-15', N'Dermatitis', N'Skin care advice'),
(3, 1, '2026-12-19', N'Blood pressure review', N'Continue monitoring');
GO

-- BILLING DATA
INSERT INTO dbo.Billing (VisitID, BillAmount)
VALUES
(1, 750.00),
(2, 1200.00),
(3, 600.00),
(4, 850.00),
(5, 500.00),
(6, 950.00),
(7, 650.00),
(8, 700.00);
GO

-- DISPLAY ALL RECORDS
SELECT * FROM dbo.Patient;
SELECT * FROM dbo.Department;
SELECT * FROM dbo.Doctor;
SELECT * FROM dbo.Visit;
SELECT * FROM dbo.Billing;
GO