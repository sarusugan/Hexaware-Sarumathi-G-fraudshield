const { MongoClient } = require("mongodb");

const uri = "mongodb://127.0.0.1:27017/?replicaSet=rs0";

const client = new MongoClient(uri);

async function transferFunds() {
    try {
        await client.connect();

        const db = client.db("BankTransferDB");

        const accounts = db.collection("accounts");
        const transactions = db.collection("transactions");

        const session = client.startSession();

        try {
            await session.withTransaction(async () => {

                const fromAccount = await accounts.findOne(
                    { account_id: 101, account_status: "Active" },
                    { session }
                );

                const toAccount = await accounts.findOne(
                    { account_id: 102, account_status: "Active" },
                    { session }
                );

                const amount = 2000;

                if (!fromAccount || !toAccount) {
                    throw new Error("Account not found or inactive");
                }

                if (fromAccount.balance < amount) {
                    throw new Error("Insufficient balance");
                }

                const debit = await accounts.updateOne(
                    {
                        account_id: 101,
                        account_status: "Active",
                        balance: { $gte: amount }
                    },
                    {
                        $inc: { balance: -amount }
                    },
                    { session }
                );

                if (debit.modifiedCount !== 1) {
                    throw new Error("Debit failed");
                }

                const credit = await accounts.updateOne(
                    {
                        account_id: 102,
                        account_status: "Active"
                    },
                    {
                        $inc: { balance: amount }
                    },
                    { session }
                );

                if (credit.modifiedCount !== 1) {
                    throw new Error("Credit failed");
                }

                await transactions.insertOne(
                    {
                        from_account: 101,
                        to_account: 102,
                        amount: amount,
                        transaction_type: "Transfer",
                        transaction_date: new Date(),
                        status: "Completed"
                    },
                    { session }
                );

            });

            console.log("Funds transferred successfully.");

        } catch (error) {
            console.log("Transaction failed:", error.message);
            console.log("All transaction changes were rolled back.");
        } finally {
            await session.endSession();
        }

    } catch (error) {
        console.log("Connection error:", error.message);
    } finally {
        await client.close();
    }
}

transferFunds();