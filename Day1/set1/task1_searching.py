
import csv
import time

# Step 1: Read orders from CSV
orders = []

with open("orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        orders.append(row)

print("Total orders loaded:", len(orders))

# Step 2: Linear Search
def linear_search(orders, target_id):
    for order in orders:
        if int(order["orderId"]) == target_id:
            return order
    return None

# Step 3: Binary Search
def binary_search(orders, target_id):
    low = 0
    high = len(orders) - 1

    while low <= high:
        mid = (low + high) // 2
        current_id = int(orders[mid]["orderId"])

        if current_id == target_id:
            return orders[mid]
        elif current_id < target_id:
            low = mid + 1
        else:
            high = mid - 1

    return None

# Step 4: Search for an order
target_id = 149999

# Linear Search Benchmark
start = time.perf_counter()

for _ in range(100):
    linear_result = linear_search(orders, target_id)

linear_time = time.perf_counter() - start

# Binary Search Benchmark
start = time.perf_counter()

for _ in range(100):
    binary_result = binary_search(orders, target_id)

binary_time = time.perf_counter() - start

# Step 5: Display results
print("\nLinear Search Result:", linear_result)
print("Binary Search Result:", binary_result)

print("\nLinear Search Time:", linear_time)
print("Binary Search Time:", binary_time)
