DAY 8 - SET 3: RETAIL INVENTORY RESERVATION
Complete runnable package
SQL Server 2025 + MongoDB 8.0

ASSIGNMENT DELIVERABLES
1. reservation.sql
   - stock decrement, order insert and order-line insert in one transaction
   - insufficient-stock failure and rollback evidence
2. rank_report.sql
   - correlated subquery for below-category-average stock
   - CTE ranking top three products by sales within category
   - LEAD/LAG month-on-month sales report
3. stock_update.js
   - MongoDB single-document atomic stock decrement using $inc
4. reservation_explanation.txt
   - explanation of correlated subquery, CTE/window functions and MongoDB
     single-document atomicity versus multi-document transactions

SUPPORTING FILE
00_setup.sql creates RetailInventoryReservationLab, category/product/order
tables and sample records. Sample data is practice data because the assignment
does not provide a dataset.

SQL SERVER 2025 - SSMS 22
1. Connect to your SQL Server 2025 instance.
2. Open 00_setup.sql, select all and Execute (F5).
3. Open reservation.sql and Execute (F5).
   - The successful reservation should commit an order for Practice Customer.
   - The deliberate insufficient-stock test should print an expected error.
   - RollbackEvidence should say:
     PASS - insufficient-stock rollback restored all stock
   - FailedOrderRows should be 0.
4. Open rank_report.sql and Execute (F5).
   - First result: products below category average stock.
   - Second result: top three products by units sold in each category.
   - Third result: monthly sales per product with LAG/LEAD and change values.
5. Read reservation_explanation.txt.

MONGODB 8.0 - MONGOSH
1. Open mongosh connected to your MongoDB 8.0 server.
2. Run:
   load("C:/path/to/Day8_Set3_Retail_Inventory_Reservation/stock_update.js")
   Replace the path with the actual folder path on your computer.
3. The script creates a sample product if it does not exist, then atomically
   decrements stock for product 100 by 2 if sufficient stock is available.
4. Verify the displayed product document and stockQuantity.

NOTES
- Database name: RetailInventoryReservationLab.
- Seed historical sales cover September, October, November and December 2026.
- The sample successful reservation reduces stock for products 100 and 101.
- Re-running reservation.sql creates another successful practice order.
- Re-running stock_update.js decrements the MongoDB sample product again.
- SQL Server files use T-SQL. MongoDB file uses mongosh JavaScript syntax.
