
import csv
from collections import defaultdict
from datetime import datetime

# Step 1: Read orders from CSV
orders = []

with open("orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        row["amount"] = int(row["amount"])
        row["createdAt"] = datetime.strptime(
            row["createdAt"], "%Y-%m-%d %H:%M:%S"
        )
        orders.append(row)

print("Total orders loaded:", len(orders))


# Step 2: Create hash-based dictionary
order_groups = defaultdict(list)


# Step 3: Group orders by customer, amount and minute
for order in orders:

    minute = order["createdAt"].replace(
        second=0, microsecond=0
    )

    key = (
        order["customerId"],
        order["amount"],
        minute
    )

    order_groups[key].append(order)


# Step 4: Detect duplicate orders
duplicate_count = 0

# Store complete report in a file
with open("Task3_Output.txt", "w") as output_file:

    output_file.write("DUPLICATE ORDER DETECTION REPORT\n")
    output_file.write("=" * 40 + "\n\n")

    for key, group in order_groups.items():

        if len(group) > 1:

            duplicate_count += len(group) - 1

            report = (
                f"Customer ID: {key[0]}\n"
                f"Amount: {key[1]}\n"
                f"Minute: {key[2]}\n"
            )

            for order in group:
                report += f"Order ID: {order['orderId']}\n"

            report += "\n"

            output_file.write(report)

    output_file.write("=" * 40 + "\n")
    output_file.write(
        f"Total duplicate orders: {duplicate_count}\n"
    )


# Step 5: Display final result
print("\nDuplicate detection completed!")
print("Total duplicate orders:", duplicate_count)
print("Full report saved in Task3_Output.txt")
