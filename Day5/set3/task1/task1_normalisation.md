

## Task 1 – Database Normalisation

### 1. Problems in the Original Data
Combining patient, doctor, department, visit and billing details in one table can cause:

- Insertion anomaly: A doctor cannot be registered without a patient visit.
- Update anomaly: Doctor or department details may need updating in several rows.
- Deletion anomaly: Deleting a visit may accidentally remove important patient information.

### 2. Tables After Normalisation

**Patient**
- PatientID (Primary Key)
- PatientName
- Phone
- DateOfBirth

**Department**
- DepartmentID (Primary Key)
- DepartmentName

**Doctor**
- DoctorID (Primary Key)
- DoctorName
- DepartmentID (Foreign Key)

**Visit**
- VisitID (Primary Key)
- PatientID (Foreign Key)
- DoctorID (Foreign Key)
- VisitDate
- Status

**Billing**
- BillID (Primary Key)
- VisitID (Foreign Key)
- BillAmount
- PaymentStatus

### 3. Normalisation Explanation

**1NF:** Each column contains a single value, without repeating groups.

**2NF:** Every non-key attribute depends on the whole primary key.

**3NF:** Non-key attributes depend only on the primary key. Doctor and department details are stored separately from visits, and billing details are stored separately from patient details.

### 4. Conclusion
The data is divided into five related tables to reduce duplication and prevent insertion, update and deletion anomalies.
