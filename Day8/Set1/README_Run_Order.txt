DAY 8 - SET 1: BANK FUNDS TRANSFER
Complete runnable practice package
SQL Server 2025 + MongoDB 8.0

ASSIGNMENT DELIVERABLES
1. transfer.sql
   - validated funds transfer with BEGIN TRAN / COMMIT / ROLLBACK / TRY...CATCH / THROW
   - deliberate post-debit failure with before/after rollback evidence
   - SAVEPOINT demonstration: transfer retained, optional fee posting undone
2. statement_cte.sql
   - monthly statement using a CTE, ROW_NUMBER() and LAG()
3. transaction.js
   - MongoDB multi-document transfer using session.withTransaction()
4. isolation_level_note.txt
   - READ COMMITTED and SNAPSHOT two-session walkthrough
   - MongoDB transaction explanation and cost

SUPPORTING FILE
00_setup.sql creates the BankFundsTransferLab database, account table,
transaction ledger, and clearly labelled sample practice accounts.

PART A - SQL SERVER 2025 (SSMS 22)
1. Open SQL Server Management Studio and connect to your SQL Server 2025 instance.
2. Open 00_setup.sql. Select all and Execute (F5). Confirm the sample accounts.
3. Open transfer.sql. Select all and Execute (F5).
   Expected:
   - Task 1 prints that the transfer committed.
   - Task 2 prints the deliberate test failure. This is expected, not a script bug.
   - RollbackEvidence should say:
     PASS - rollback restored both balances.
   - Task 3 prints that the fee step was rolled back and the transfer committed.
   - The Savepoint demo ledger should show the debit and credit entries and no
     Optional transfer fee entry.
4. Open statement_cte.sql and Execute. Change @AccountID or @StatementMonth
   at the top if required. The sample transfers use the current execution date;
   use the month containing the run date to see them.
5. Read isolation_level_note.txt. For the two-session examples, open TWO query
   windows connected to the same database. Run the statements in the exact
   Session A / Session B order shown. Do not run the session blocks all at once.
6. Optional: enable SNAPSHOT isolation using the ALTER DATABASE statement in
   the note. This is a one-time database setting. If your SQL Server login does
   not have permission, ask your trainer/admin.

IMPORTANT SQL NOTES
- The database is named BankFundsTransferLab.
- Account 1001 is Ananya Rao (ACTIVE), account 1002 is Karthik Kumar (ACTIVE),
  and account 1003 is Meera Iyer (BLOCKED).
- The sample data is designed for practice; it was not supplied in the assignment.
- Do not execute the optional reset statements until you have finished reviewing
  the statement report and transaction evidence.
- Re-running transfer.sql creates additional successful practice transfers.
- SQL Server uses T-SQL syntax, not MySQL syntax.

PART B - MONGODB 8.0 (mongosh)
1. Ensure MongoDB is running as a replica set or use a sharded cluster.
   Multi-document transactions do not work on a standalone mongod.
2. Open mongosh and connect to the replica-set URI, for example:
   mongosh "mongodb://localhost:27017/?replicaSet=rs0"
   Replace the URI with your own configured replica-set connection string.
3. Open transaction.js in mongosh using:
   load("C:/path/to/Day8_Set1_Bank_Funds_Transfer/transaction.js")
   Replace the path with the actual folder path on your computer.
4. The script creates sample account documents if missing, executes the transfer,
   and displays balances and ledger entries.
5. The script uses Decimal128 for money to avoid binary floating-point rounding.

IF YOU GET AN ERROR
- SQL: verify the correct SQL Server instance is selected and 00_setup.sql ran.
- MongoDB: if you see a transaction-not-supported error, your server is likely
  standalone. Configure a single-node replica set for local practice or use a
  replica-set/sharded-cluster environment provided by your trainer.
