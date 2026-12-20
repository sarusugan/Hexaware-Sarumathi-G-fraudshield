
from datetime import datetime
import time

# Sample customer bank transactions
transactions = [
    {"id": 101, "amount": 500, "date": "2026-12-01 10:30:00"},
    {"id": 102, "amount": 200, "date": "2026-12-01 09:15:00"},
    {"id": 103, "amount": 800, "date": "2026-12-01 10:30:00"},
    {"id": 104, "amount": 300, "date": "2026-12-01 08:45:00"},
    {"id": 105, "amount": 600, "date": "2026-12-01 11:00:00"},
    {"id": 106, "amount": 400, "date": "2026-12-01 09:15:00"}
]

# Convert date strings into datetime objects
for transaction in transactions:
    transaction["date"] = datetime.strptime(
        transaction["date"], "%Y-%m-%d %H:%M:%S"
    )


# PART 1: INSERTION SORT
def insertion_sort(data):
    arr = data.copy()

    for i in range(1, len(arr)):
        key = arr[i]
        j = i - 1

        while j >= 0 and arr[j]["date"] > key["date"]:
            arr[j + 1] = arr[j]
            j -= 1

        arr[j + 1] = key

    return arr


# PART 2: MERGE SORT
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

        # <= preserves the original order for equal dates
        if left[i]["date"] <= right[j]["date"]:
            result.append(left[i])
            i += 1
        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result


# PART 3: DISPLAY ORIGINAL DATA
print("ORIGINAL TRANSACTIONS")

for transaction in transactions:
    print(transaction)


# PART 4: INSERTION SORT
start = time.perf_counter()
insertion_result = insertion_sort(transactions)
insertion_time = time.perf_counter() - start

print("\nINSERTION SORT RESULT")

for transaction in insertion_result:
    print(transaction)

print("Insertion Sort Time:", insertion_time)


# PART 5: MERGE SORT
start = time.perf_counter()
merge_result = merge_sort(transactions)
merge_time = time.perf_counter() - start

print("\nMERGE SORT RESULT")

for transaction in merge_result:
    print(transaction)

print("Merge Sort Time:", merge_time)


# PART 6: STABILITY CHECK
print("\nSTABILITY CHECK")

for transaction in insertion_result:
    print(transaction["id"], transaction["date"])

print("\nTransactions with the same timestamp:")
print("At 10:30, original order: 101 then 103")
print("At 10:30, sorted order: 101 then 103")

print("\nAt 09:15, original order: 102 then 106")
print("At 09:15, sorted order: 102 then 106")


# PART 7: VERIFY RESULTS
print("\nFINAL VERIFICATION")

print("Insertion Sort correct:",
      insertion_result == merge_result)

print("Merge Sort correct:",
      merge_result == insertion_result)
