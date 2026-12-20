

## Task 1: Database Normalisation

### 1. Problems in the Original Data

Storing branch, customer and account details together can cause:

- Insertion anomaly: A new branch cannot be stored without an account.
- Update anomaly: Branch details may need to be changed in multiple records.
- Deletion anomaly: Deleting an account may accidentally remove customer or branch details.

### 2. Tables After Normalisation

**Branch**
- BranchID (Primary Key)
- BranchName
- BranchCity

**Customer**
- CustomerID (Primary Key)
- CustomerName
- Phone
- Email

**Account**
- AccountID (Primary Key)
- AccountNumber (Unique Candidate Key)
- AccountType
- Balance
- OpenDate
- BranchID (Foreign Key)

**AccountHolder**
- AccountID (Primary Key, Foreign Key)
- CustomerID (Primary Key, Foreign Key)
- HolderRole

### 3. Candidate and Composite Keys

- Branch: BranchID
- Customer: CustomerID
- Account: AccountID and AccountNumber are candidate keys.
- AccountHolder: (AccountID, CustomerID) is a composite primary key.

### 4. Normalisation

**1NF:** Each column contains a single value.

**2NF:** Every non-key attribute depends on the complete primary key. AccountHolder uses a composite key and has HolderRole depending on the complete key.

**3NF:** Non-key attributes do not depend on other non-key attributes. Branch and customer details are separated from Account.

**BCNF:** Every determinant in the designed tables is a candidate key.

### 5. Conclusion

The data is divided into four related tables to reduce duplication and prevent insertion, update and deletion anomalies.
