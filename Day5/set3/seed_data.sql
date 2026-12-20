
USE HospitalDB;

-- 1. DEPARTMENTS
INSERT INTO Department VALUES
(1, 'Cardiology'),
(2, 'Neurology'),
(3, 'Orthopaedics'),
(4, 'Paediatrics'),
(5, 'General Medicine');

-- 2. PATIENTS
INSERT INTO Patient
(PatientID, PatientName, Phone, DateOfBirth)
VALUES
(1, 'Arun', '9000000001', '1990-05-10'),
(2, 'Priya', '9000000002', '1985-08-12'),
(3, 'Kumar', '9000000003', '1995-02-15'),
(4, 'Divya', '9000000004', '2000-04-20'),
(5, 'Ravi', '9000000005', '1978-11-25'),
(6, 'Meena', '9000000006', '1992-07-18'),
(7, 'Siva', '9000000007', '1988-09-09'),
(8, 'Anu', '9000000008', '2001-01-30'),
(9, 'Manoj', '9000000009', '1982-06-14'),
(10, 'Lakshmi', '9000000010', '1998-12-05');

-- 3. DOCTORS
INSERT INTO Doctor VALUES
(1, 'Dr. Raj', 1),
(2, 'Dr. Meera', 2),
(3, 'Dr. Kumar', 3),
(4, 'Dr. Anitha', 4),
(5, 'Dr. Suresh', 5);

-- 4. VISITS
INSERT INTO Visit
(VisitID, PatientID, DoctorID, VisitDate, Status)
VALUES
(1, 1, 1, '2026-11-05', 'Open'),
(2, 2, 2, '2026-11-10', 'Completed'),
(3, 3, 3, '2026-11-15', 'Open'),
(4, 4, 4, '2026-12-01', 'Completed'),
(5, 5, 5, '2026-12-05', 'Open'),
(6, 6, 1, '2026-10-12', 'Completed'),
(7, 7, 2, '2026-10-18', 'Open'),
(8, 8, 3, '2026-09-20', 'Completed'),
(9, 9, 4, '2026-09-25', 'Open'),
(10, 10, 5, '2026-08-10', 'Completed');

-- 5. BILLING
INSERT INTO PatientBilling
(BillID, VisitID, BillAmount, PaymentStatus)
VALUES
(1, 1, 1500, 'Pending'),
(2, 2, 2000, 'Paid'),
(3, 3, 1200, 'Pending'),
(4, 4, 2500, 'Paid'),
(5, 5, 1800, 'Pending'),
(6, 6, 3000, 'Paid'),
(7, 7, 1700, 'Pending'),
(8, 8, 2200, 'Paid'),
(9, 9, 1400, 'Pending'),
(10, 10, 1900, 'Paid');

-- VERIFY RECORDS
SELECT * FROM Patient;
SELECT * FROM Department;
SELECT * FROM Doctor;
SELECT * FROM Visit;
SELECT * FROM PatientBilling;
