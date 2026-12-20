
-- DAY 5 SET 3 - TASK 2
-- HOSPITAL DATABASE

CREATE DATABASE IF NOT EXISTS HospitalDB;
USE HospitalDB;

-- 1. PATIENT TABLE
CREATE TABLE Patient (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(100) NOT NULL,
    Phone VARCHAR(15),
    DateOfBirth DATE
);

-- 2. DEPARTMENT TABLE
CREATE TABLE Department (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

-- 3. DOCTOR TABLE
CREATE TABLE Doctor (
    DoctorID INT PRIMARY KEY,
    DoctorName VARCHAR(100) NOT NULL,
    DepartmentID INT NOT NULL,

    FOREIGN KEY (DepartmentID)
        REFERENCES Department(DepartmentID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- 4. VISIT TABLE
CREATE TABLE Visit (
    VisitID INT PRIMARY KEY,
    PatientID INT NOT NULL,
    DoctorID INT NOT NULL,
    VisitDate DATE NOT NULL,
    Status VARCHAR(20) NOT NULL DEFAULT 'Open',

    CONSTRAINT chk_visit_status
        CHECK (Status IN ('Open', 'Completed', 'Cancelled')),

    FOREIGN KEY (PatientID)
        REFERENCES Patient(PatientID),

    FOREIGN KEY (DoctorID)
        REFERENCES Doctor(DoctorID)
);

-- 5. BILLING TABLE
CREATE TABLE Billing (
    BillID INT PRIMARY KEY,
    VisitID INT NOT NULL UNIQUE,
    BillAmount DECIMAL(10,2) NOT NULL,
    PaymentStatus VARCHAR(20) DEFAULT 'Pending',

    CONSTRAINT chk_bill_amount
        CHECK (BillAmount >= 0),

    FOREIGN KEY (VisitID)
        REFERENCES Visit(VisitID)
);

SHOW TABLES;
