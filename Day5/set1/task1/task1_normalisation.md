

## Task 1: Database Normalisation to 3NF

### 1. Problems in the Original Spreadsheet

The original spreadsheet stores product, supplier, category and warehouse details together.

This can cause:
- **Insertion anomaly:** A supplier cannot be added unless a product is also entered.
- **Update anomaly:** If a supplier's phone number changes, it must be updated in multiple rows.
- **Deletion anomaly:** Deleting the last product supplied by a supplier may also remove the supplier's details.

### 2. Tables After Normalisation

The spreadsheet is divided into five tables:

**Category**
- CategoryID (Primary Key)
- CategoryName

**Supplier**
- SupplierID (Primary Key)
- SupplierName
- Phone

**Warehouse**
- WarehouseID (Primary Key)
- WarehouseName

**Product**
- SKU (Primary Key)
- ProductName
- CategoryID (Foreign Key)
- SupplierID (Foreign Key)

**Inventory**
- SKU (Foreign Key)
- WarehouseID (Foreign Key)
- Quantity
- ReorderLevel
- Composite Primary Key (SKU, WarehouseID)

### 3. Normalisation Explanation

**First Normal Form (1NF):**
Each column contains a single value. There are no repeating groups or multiple values in one cell.

**Second Normal Form (2NF):**
The database is in 1NF, and every non-key column depends on the whole primary key. In the Inventory table, Quantity and ReorderLevel depend on both SKU and WarehouseID.

**Third Normal Form (3NF):**
The database is in 2NF, and non-key columns do not depend on other non-key columns. Supplier phone details are stored only in the Supplier table, avoiding duplication.

### 4. Conclusion

The original spreadsheet is divided into five related tables to reduce duplicate data and prevent insertion, update and deletion anomalies. The design follows Third Normal Form (3NF).
