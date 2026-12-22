DAY 7 - SET 2: BANK LOAN PORTFOLIO
Complete execution files | SQL Server 2025 + MongoDB 8.0

ASSIGNMENT-REQUIRED DELIVERABLES
- advanced_reports.sql
- reports.js
- Join-selection note

SUPPORT FILES INCLUDED
- 01_schema.sql
- 02_seed_data.sql
- 04_join_selection_note.txt
- README_Run_Order.txt

SQL SERVER (SSMS 22) RUN ORDER
1. Open 01_schema.sql and execute it.
   WARNING: It drops and recreates BankLoanDB. Existing data in that database will be deleted.
2. Execute 02_seed_data.sql.
3. Execute 03_advanced_reports.sql.
4. Read 04_join_selection_note.txt for the join/subquery rationale.

MONGODB COMPASS 8.0 RUN ORDER
1. Connect to your MongoDB deployment.
2. Open the Mongosh tab.
3. Paste and execute 05_reports.js.
4. Review the three pipeline outputs.

IMPORTANT ASSUMPTIONS
- The assignment does not supply a detailed schema or sample dataset. This project uses a designed practice dataset.
- The "as of" date is fixed to 22-Dec-2026 for repeatable 60-day and overdue queries.
- The overdue instalment query uses whole monthly periods since the last repayment as a proxy. A production solution should use a contractual instalment schedule.
