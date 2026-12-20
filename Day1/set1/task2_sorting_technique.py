
import csv
import time

# Step 1: Load orders from CSV
orders = []

with open("orders.csv", "r") as file:
    reader = csv.DictReader(file)

    for row in reader:
        row["amount"] = int(row["amount"])
        orders.append(row)

print("Total orders loaded:", len(orders))

# Use only 10,000 records for benchmarking
sample = orders[:10000]


# Step 2: Bubble Sort - O(n²)
def bubble_sort(data):
    arr = data.copy()
    n = len(arr)

    for i in range(n):
        swapped = False

        for j in range(0, n - i - 1):
            if arr[j]["amount"] < arr[j + 1]["amount"]:
                arr[j], arr[j + 1] = arr[j + 1], arr[j]
                swapped = True

        if not swapped:
            break

    return arr


# Step 3: Merge Sort - O(n log n)
def merge_sort(data):

    if len(data) <= 1:
        return data.copy()

    mid = len(data) // 2

    left = merge_sort(data[:mid])
    right = merge_sort(data[mid:])

    return merge(left, right)


def merge(left, right):
    result = []
    i = 0
    j = 0

    while i < len(left) and j < len(right):

        if left[i]["amount"] >= right[j]["amount"]:
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result


# Step 4: Show first three Bubble Sort passes
print("\nFirst 3 passes of Bubble Sort:")

small_sample = sample[:5]
print("Before sorting:", [x["amount"] for x in small_sample])

arr = small_sample.copy()

for i in range(3):
    for j in range(len(arr) - i - 1):
        if arr[j]["amount"] < arr[j + 1]["amount"]:
            arr[j], arr[j + 1] = arr[j + 1], arr[j]

    print("Pass", i + 1, ":", [x["amount"] for x in arr])


# Step 5: Benchmark Bubble Sort
start = time.perf_counter()
bubble_result = bubble_sort(sample)
bubble_time = time.perf_counter() - start


# Step 6: Benchmark Merge Sort
start = time.perf_counter()
merge_result = merge_sort(sample)
merge_time = time.perf_counter() - start


# Step 7: Benchmark Built-in Sort
start = time.perf_counter()
builtin_result = sorted(
    sample,
    key=lambda x: x["amount"],
    reverse=True
)
builtin_time = time.perf_counter() - start


# Step 8: Display results
print("\nSorting Benchmark Results")

print("Bubble Sort Time:", bubble_time)
print("Merge Sort Time:", merge_time)
print("Built-in Sort Time:", builtin_time)

print("\nBubble Sort correct:", bubble_result == builtin_result)
print("Merge Sort correct:", merge_result == builtin_result)

print("\nTop 5 orders by amount:")
for order in builtin_result[:5]:
    print(order)
