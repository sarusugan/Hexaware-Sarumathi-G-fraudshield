DAY 5 – SET 3
HOSPITAL PATIENT RECORDS AND CLINICAL NOTES

TASK 1 – NORMALISATION TO 3NF

Original Spreadsheet Columns:
Patient, Address, Doctor, Department, Visit Date,
Diagnosis, Prescription, Bill Amount and Notes.

1. ANOMALIES IN THE ORIGINAL SPREADSHEET

Insertion Anomaly:
A new doctor or department cannot conveniently be
added without entering a patient visit.

Update Anomaly:
If a patient's address or doctor's details change,
the information may need to be updated in multiple rows.

Deletion Anomaly:
Deleting a patient's only visit may also remove
the only stored details about a doctor or department.

2. NORMALISED TABLES

Patient
- PatientID (Primary Key)
- PatientName
- Address

Department
- DepartmentID (Primary Key)
- DepartmentName

Doctor
- DoctorID (Primary Key)
- DoctorName
- DepartmentID (Foreign Key)

Visit
- VisitID (Primary Key)
- PatientID (Foreign Key)
- DoctorID (Foreign Key)
- VisitDate
- Diagnosis
- Prescription
- Status

Billing
- BillingID (Primary Key)
- VisitID (Foreign Key, UNIQUE)
- BillAmount

3. NORMALISATION EXPLANATION

First Normal Form (1NF):
Every column contains atomic values.
There are no repeating groups.

Second Normal Form (2NF):
Every non-key attribute depends on the complete
candidate key. The proposed tables use single-column
primary keys.

Third Normal Form (3NF):
Patient, Doctor and Department details are stored
separately to avoid transitive dependencies.

4. THREE ASSUMPTIONS

1. Each visit belongs to one patient and is handled
   by one doctor.

2. Each doctor belongs to one department.

3. Each visit has at most one billing record.

5. RELATIONSHIPS

Department 1 : Many Doctor
Patient 1 : Many Visit
Doctor 1 : Many Visit
Visit 1 : 1 Billing

Clinical notes will be stored separately in MongoDB
as required in Task 5.