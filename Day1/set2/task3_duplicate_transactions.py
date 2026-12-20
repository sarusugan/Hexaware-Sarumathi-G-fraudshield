
from collections import defaultdict
from datetime import datetime

# Step 1: Sample banking transactions
transactions = [
    {"id": 101, "account": "ACC101", "amount": 500,
     "merchant": "Amazon", "time": "2026-12-01 10:00:00"},

    {"id": 102, "account": "ACC101", "amount": 500,
     "merchant": "Amazon", "time": "2026-12-01 10:00:40"},

    {"id": 103, "account": "ACC102", "amount": 700,
     "merchant": "Flipkart", "time": "2026-12-01 10:05:00"},

    {"id": 104, "account": "ACC102", "amount": 700,
     "merchant": "Flipkart", "time": "2026-12-01 10:05:30"},

    {"id": 105, "account": "ACC103", "amount": 300,
     "merchant": "Amazon", "time": "2026-12-01 10:10:00"},

    {"id": 106, "account": "ACC103", "amount": 300,
     "merchant": "Amazon", "time": "2026-12-01 10:12:00"},

    {"id": 107, "account": "ACC104", "amount": 900,
     "merchant": "Myntra", "time": "2026-12-01 11:00:00"},

    {"id": 108, "account": "ACC104", "amount": 900,
     "merchant": "Myntra", "time": "2026-12-01 11:00:50"}
]

# Step 2: Convert time strings into datetime objects
for transaction in transactions:
    transaction["time"] = datetime.strptime(
        transaction["time"], "%Y-%m-%d %H:%M:%S"
    )

print("Total transactions loaded:", len(transactions))


# Step 3: Create a hash-based dictionary
groups = defaultdict(list)

for transaction in transactions:

    key = (
        transaction["account"],
        transaction["amount"],
        transaction["merchant"]
    )

    groups[key].append(transaction)


# Step 4: Detect duplicate transactions
duplicate_pairs = []

for key, group in groups.items():

    # Sort transactions by time
    group.sort(key=lambda x: x["time"])

    # Compare transactions within the same group
    for i in range(len(group)):

        for j in range(i + 1, len(group)):

            time_difference = (
                group[j]["time"] - group[i]["time"]
            ).total_seconds()

            if time_difference <= 60:

                duplicate_pairs.append(
                    (group[i], group[j], time_difference)
                )

            else:
                # Later transactions will be even farther away
                break


# Step 5: Display duplicate transactions
print("\nDUPLICATE TRANSACTION REPORT")

for first, second, seconds in duplicate_pairs:

    print("\nDuplicate transactions found")

    print("Account:", first["account"])
    print("Amount:", first["amount"])
    print("Merchant:", first["merchant"])

    print("Transaction 1:", first["id"])
    print("Transaction 2:", second["id"])

    print("Time difference:", seconds, "seconds")


# Step 6: Display final count
print("\nTotal duplicate pairs:", len(duplicate_pairs))
