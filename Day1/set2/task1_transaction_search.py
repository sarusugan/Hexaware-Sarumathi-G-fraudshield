
# SET 2 - TASK 1
# Linear Search vs Binary Search
# 100,000 Transaction IDs

# Step 1: Create sorted transaction IDs
transactions = list(range(100001, 200001))

print("Total transaction IDs:", len(transactions))


# Step 2: Linear Search
def linear_search(data, target):

    comparisons = 0

    for transaction_id in data:
        comparisons += 1

        if transaction_id == target:
            return transaction_id, comparisons

    return None, comparisons


# Step 3: Binary Search
def binary_search(data, target):

    low = 0
    high = len(data) - 1
    comparisons = 0

    while low <= high:

        mid = (low + high) // 2
        comparisons += 1

        if data[mid] == target:
            return data[mid], comparisons

        elif data[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return None, comparisons


# Step 4: Best, Average and Worst cases

# Linear Search comparison counts
linear_counts = []

for target in transactions:
    result, count = linear_search(transactions, target)
    linear_counts.append(count)

# Binary Search comparison counts
binary_counts = []

for target in transactions:
    result, count = binary_search(transactions, target)
    binary_counts.append(count)


# Step 5: Display Linear Search results
print("\nLINEAR SEARCH")
print("Best case:", min(linear_counts))
print("Average case:", sum(linear_counts) / len(linear_counts))
print("Worst case:", max(linear_counts))


# Step 6: Display Binary Search results
print("\nBINARY SEARCH")
print("Best case:", min(binary_counts))
print("Average case:", sum(binary_counts) / len(binary_counts))
print("Worst case:", max(binary_counts))


# Step 7: Compare results
print("\nCOMPARISON")
print("Linear Search worst case:", max(linear_counts))
print("Binary Search worst case:", max(binary_counts))

print("\nSearching completed successfully!")
