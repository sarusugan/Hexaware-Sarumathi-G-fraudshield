# Day 5 – Set 2: Bank Branch Accounts and Customer Activity

## Task 1: Database Normalisation to 3NF / BCNF

### 1. Problems in the Original Spreadsheet

The bank stores customer, address, account number, account type, branch, relationship manager, balance and last transaction details together in a single spreadsheet.

Storing all this information in one spreadsheet can cause the following anomalies:

- **Insertion Anomaly:** A new branch or relationship manager cannot be added unless an account is also created.
- **Update Anomaly:** If a customer's address or branch details change, the same information may need to be updated in multiple rows.
- **Deletion Anomaly:** Deleting the last account associated with a branch may also remove important branch information.

### 2. Tables After Normalisation

The original spreadsheet is divided into six related tables.

**1. Customer Table**
- CustomerID (Primary Key)
- CustomerName
- Address

**2. Branch Table**
- BranchID (Primary Key)
- BranchName

**3. RelationshipManager Table**
- ManagerID (Primary Key)
- ManagerName
- BranchID (Foreign Key)

**4. AccountType Table**
- AccountTypeID (Primary Key)
- AccountTypeName

**5. Account Table**
- AccountID (Primary Key)
- AccountNumber (Unique)
- CustomerID (Foreign Key)
- AccountTypeID (Foreign Key)
- BranchID (Foreign Key)
- ManagerID (Foreign Key)
- Balance

**6. Transaction Table**
- TransactionID (Primary Key)
- AccountID (Foreign Key)
- TransactionDetails
- TransactionDate
- TransactionType
- Amount

### 3. Normalisation Explanation

**First Normal Form (1NF)**

Each column contains a single atomic value. There are no repeating groups or multiple values stored in one cell.

**Second Normal Form (2NF)**

The database is in 1NF, and every non-key attribute depends on the complete primary key. Each table has a primary key, and its non-key attributes depend on that key.

**Third Normal Form (3NF)**

The database is in 2NF, and there are no transitive dependencies. Customer, branch, account type and relationship manager details are stored separately to avoid duplication.

**Boyce-Codd Normal Form (BCNF)**

Every determinant in the tables must be a candidate key. The design separates customer, branch, account type and manager information so that their attributes depend on their respective keys.

### 4. Candidate Keys and Composite Keys

**Candidate Keys:**
- Customer: CustomerID
- Branch: BranchID
- RelationshipManager: ManagerID
- AccountType: AccountTypeID
- Account: AccountID and AccountNumber
- Transaction: TransactionID

**Composite Keys:**

The proposed design uses single-column primary keys in the tables, so no composite primary key is required.

### 5. ER Diagram – Entity Relationships

- One Customer can have many Accounts.
- One Branch can have many Accounts.
- One Branch can have many Relationship Managers.
- One Account Type can be associated with many Accounts.
- One Relationship Manager can manage many Accounts.
- One Account can have many Transactions.

### 6. Conclusion

The original bank spreadsheet is divided into six related tables to reduce data duplication and prevent insertion, update and deletion anomalies.

The database design follows 3NF and is structured to satisfy BCNF under the stated assumptions. Primary keys, foreign keys and unique account numbers help maintain data integrity and consistency.