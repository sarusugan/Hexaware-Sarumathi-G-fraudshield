DAY 7 - SET 3: RETAIL RETURNS AND REFUNDS
Complete assignment files | SQL Server 2025 + MongoDB 8.0

ASSIGNMENT-REQUIRED DELIVERABLES
- advanced_reports.sql
- reports.js
- Explanation of join and subquery choices

SUPPORT FILES INCLUDED
- 01_schema.sql
- 02_seed_data.sql
- 04_join_subquery_explanation.txt
- README_Run_Order.txt

SQL SERVER (SSMS 22) RUN ORDER
1. Execute 01_schema.sql.
   WARNING: It drops and recreates RetailReturnsDB. Existing data in that database will be deleted.
2. Execute 02_seed_data.sql.
3. Execute 03_advanced_reports.sql.
4. Read 04_join_subquery_explanation.txt.

MONGODB COMPASS 8.0 RUN ORDER
1. Connect to your MongoDB deployment.
2. Open Mongosh.
3. Execute 05_reports.js.
4. Review the three $lookup pipeline outputs.

DATA NOTES
The assignment does not provide a detailed schema or sample records. The included data is a designed practice dataset. A NULL is deliberately injected into a CTE only for the NOT IN demonstration; it does not alter the base tables.
