
import csv
import random
from datetime import datetime, timedelta

random.seed(42)

with open("orders.csv", "w", newline="") as file:
    writer = csv.writer(file)

    # CSV column headings
    writer.writerow(["orderId", "customerId", "amount", "createdAt"])

    start_date = datetime(2026, 12, 1, 9, 0, 0)

    for i in range(50000):
        order_id = 100001 + i
        customer_id = random.randint(1001, 10000)
        amount = random.randint(100, 10000)
        created_at = start_date + timedelta(seconds=i * 2)

        # Add a few deliberate duplicate-order cases
        if i > 0 and i % 1000 == 0:
            customer_id = previous_customer
            amount = previous_amount
            created_at = previous_time + timedelta(seconds=10)

        writer.writerow([
            order_id,
            customer_id,
            amount,
            created_at.strftime("%Y-%m-%d %H:%M:%S")
        ])

        previous_customer = customer_id
        previous_amount = amount
        previous_time = created_at

print("orders.csv created successfully!")
print("Total records: 50000")
