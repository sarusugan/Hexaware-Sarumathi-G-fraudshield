FraudShield - Sprint 1 SQL bundle
=================================

Files
-----
1. 01_Create_Database_and_Tables.sql
   Creates FraudShieldDB and the six required tables, keys, defaults,
   unique constraint, CHECK constraint, and transaction index.

2. 02_Insert_Sample_Data.sql
   Inserts 10 rows into Customer, Card, Merchant, FraudFlag and RiskRule,
   and 200 rows into Transaction. It skips each table if it already has rows.

3. 03_Verify_Constraints.sql
   Tests UNIQUE, CHECK, DEFAULT and FOREIGN KEY behavior, then checks counts.

How to run in SSMS 22
---------------------
1. Extract this ZIP file.
2. Open SSMS 22 and connect to your SQL Server instance.
3. Open and execute script 01.
4. Open and execute script 02.
5. Open and execute script 03.
6. Check the Messages and Results tabs.

Important
---------
- Use the same SQL Server instance for all scripts.
- Script 01 is designed to create missing objects; it does not delete existing data.
- Script 02 skips a table if it is already populated. If a table has only partial
  sample data, review its contents before running the script.
- Script 03 intentionally attempts invalid inserts and catches the errors.
- The Task 5 default test uses a transaction and rolls it back, preserving counts.

Expected final counts for a fresh database:
Customer 10
Card 10
Merchant 10
Transaction 200
FraudFlag 10
RiskRule 10
Total 250
