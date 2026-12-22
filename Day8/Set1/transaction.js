/*
Day 8 Set 1 - Task 5
MongoDB 8.0 multi-document funds transfer using a session transaction.
Run in mongosh connected to a REPLICA SET or sharded cluster.
A standalone mongod does not support multi-document transactions.

The script creates sample accounts only if they do not already exist,
performs a transfer, and prints the resulting account balances and ledger.
*/
const bankDb = db.getSiblingDB("BankFundsTransferLab");
const accounts = bankDb.accounts;
const transactions = bankDb.transactions;

accounts.createIndex({ accountId: 1 }, { unique: true });
transactions.createIndex({ transferRef: 1 }, { unique: true });

accounts.updateOne(
  { accountId: 1001 },
  { $setOnInsert: { accountId: 1001, holder: "Ananya Rao", status: "ACTIVE", balance: NumberDecimal("10000.00") } },
  { upsert: true }
);
accounts.updateOne(
  { accountId: 1002 },
  { $setOnInsert: { accountId: 1002, holder: "Karthik Kumar", status: "ACTIVE", balance: NumberDecimal("5000.00") } },
  { upsert: true }
);
accounts.updateOne(
  { accountId: 1003 },
  { $setOnInsert: { accountId: 1003, holder: "Meera Iyer", status: "BLOCKED", balance: NumberDecimal("3000.00") } },
  { upsert: true }
);

const fromAccount = 1001;
const toAccount = 1002;
const transferAmount = NumberDecimal("250.00");
const transferRef = UUID();

const session = db.getMongo().startSession();
const sessionDb = session.getDatabase("BankFundsTransferLab");
const sessionAccounts = sessionDb.accounts;
const sessionTransactions = sessionDb.transactions;

try {
  session.withTransaction(() => {
    const source = sessionAccounts.findOne({ accountId: fromAccount });
    const destination = sessionAccounts.findOne({ accountId: toAccount });

    if (!source || !destination) {
      throw new Error("Source or destination account does not exist.");
    }
    if (source.status !== "ACTIVE" || destination.status !== "ACTIVE") {
      throw new Error("Both accounts must be ACTIVE.");
    }
    // The conditional debit below checks the available Decimal128 balance
    // on the server, avoiding conversion of currency to JavaScript Number.

    // Conditional debit prevents a negative balance even if another transfer races.
    const debit = sessionAccounts.updateOne(
      {
        accountId: fromAccount,
        status: "ACTIVE",
        balance: { $gte: transferAmount }
      },
      { $inc: { balance: NumberDecimal("-250.00") } }
    );

    if (debit.modifiedCount !== 1) {
      throw new Error("Debit failed: account inactive, missing, or insufficient funds.");
    }

    const credit = sessionAccounts.updateOne(
      { accountId: toAccount, status: "ACTIVE" },
      { $inc: { balance: transferAmount } }
    );

    if (credit.modifiedCount !== 1) {
      throw new Error("Credit failed: destination account inactive or missing.");
    }

    sessionTransactions.insertMany([
      {
        transferRef,
        accountId: fromAccount,
        type: "TRANSFER_DEBIT",
        amount: transferAmount,
        createdAt: new Date()
      },
      {
        transferRef,
        accountId: toAccount,
        type: "TRANSFER_CREDIT",
        amount: transferAmount,
        createdAt: new Date()
      }
    ]);
  }, {
    readConcern: { level: "snapshot" },
    writeConcern: { w: "majority" },
    readPreference: "primary"
  });

  print("Transfer committed successfully. Transfer reference: " + transferRef);
} catch (error) {
  print("Transfer aborted; MongoDB rolled back the transaction: " + error.message);
} finally {
  session.endSession();
}

print("\nAccount balances:");
accounts.find(
  { accountId: { $in: [fromAccount, toAccount] } },
  { _id: 0, accountId: 1, holder: 1, status: 1, balance: 1 }
).sort({ accountId: 1 }).forEach(printjson);

print("\nTransfer ledger entries:");
transactions.find({ transferRef }).forEach(printjson);

/*
Cost / operational note:
- A multi-document transaction has more coordination, locking/conflict handling,
  replication and commit overhead than a single-document atomic update.
- It can increase latency and resource use, and transactions have runtime/size
  constraints. Keep the transaction short and perform external work outside it.
- MongoDB multi-document transactions require a replica set or sharded cluster.
*/
