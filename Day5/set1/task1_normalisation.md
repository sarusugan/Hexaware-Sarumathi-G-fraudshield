# Day 5 – Set 1: Retail Inventory and Product Reviews

## Task 1: Database Normalisation to Third Normal Form (3NF)

### 1. Problems in the Original Spreadsheet

The retailer stores product, category, supplier and warehouse information together in a single spreadsheet containing SKU, product name, category, supplier name, supplier phone, warehouse, quantity and reorder level.

Storing all this information in one spreadsheet can cause the following anomalies:

- **Insertion Anomaly:** A new supplier cannot be added unless a product is also entered.
- **Update Anomaly:** If a supplier's phone number changes, it must be updated in multiple rows. Missing an update can cause inconsistent data.
- **Deletion Anomaly:** Deleting the last product supplied by a supplier may also remove the supplier's details.

### 2. Tables After Normalisation

The original spreadsheet is divided into five related tables.

**1. Category Table**
- CategoryID (Primary Key)
- CategoryName

**2. Supplier Table**
- SupplierID (Primary Key)
- SupplierName
- Phone

**3. Warehouse Table**
- WarehouseID (Primary Key)
- WarehouseName

**4. Product Table**
- SKU (Primary Key)
- ProductName
- CategoryID (Foreign Key)
- SupplierID (Foreign Key)

**5. Inventory Table**
- SKU (Foreign Key)
- WarehouseID (Foreign Key)
- Quantity
- ReorderLevel
- Composite Primary Key (SKU, WarehouseID)

### 3. Normalisation Explanation

**First Normal Form (1NF)**

Each column contains a single, atomic value. There are no repeating groups or multiple values stored in one cell.

**Second Normal Form (2NF)**

The database is in 1NF, and every non-key attribute depends on the entire primary key.

In the Inventory table, Quantity and ReorderLevel depend on both SKU and WarehouseID, which together form the composite primary key.

**Third Normal Form (3NF)**

The database is in 2NF, and there are no transitive dependencies. Non-key attributes depend only on the primary key.

For example, supplier phone details are stored only in the Supplier table instead of being repeated in the Product table.

### 4. ER Diagram – Entity Relationships

- One Category can have many Products.
- One Supplier can supply many Products.
- One Product can have inventory records in multiple Warehouses.
- One Warehouse can store many Products.

The Product and Warehouse tables have a many-to-many relationship, implemented through the Inventory table.

### 5. Conclusion

The original spreadsheet is divided into five related tables to reduce data duplication and prevent insertion, update and deletion anomalies.

The resulting database design follows Third Normal Form (3NF), improves data consistency and maintains relationships using primary keys and foreign keys.