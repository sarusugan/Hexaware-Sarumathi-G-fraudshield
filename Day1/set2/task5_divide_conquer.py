
import random
import time

# Step 1: Generate sample transaction amounts
random.seed(42)

transactions = [
    random.randint(100, 100000)
    for _ in range(100000)
]

print("Total transactions loaded:", len(transactions))


# Step 2: Divide and Conquer - Find Minimum and Maximum
def find_min_max(arr, low, high):

    # Only one element
    if low == high:
        return arr[low], arr[low]

    # Two elements
    if high == low + 1:
        if arr[low] < arr[high]:
            return arr[low], arr[high]
        else:
            return arr[high], arr[low]

    # Divide the array into two halves
    mid = (low + high) // 2

    left_min, left_max = find_min_max(arr, low, mid)
    right_min, right_max = find_min_max(arr, mid + 1, high)

    # Combine the results
    minimum = min(left_min, right_min)
    maximum = max(left_max, right_max)

    return minimum, maximum


# Step 3: Brute Force Approach
def brute_force(arr):

    minimum = arr[0]
    maximum = arr[0]

    for amount in arr:

        if amount < minimum:
            minimum = amount

        if amount > maximum:
            maximum = amount

    return minimum, maximum


# Step 4: Run Divide and Conquer
start = time.perf_counter()

dc_min, dc_max = find_min_max(
    transactions, 0, len(transactions) - 1
)

dc_time = time.perf_counter() - start


# Step 5: Run Brute Force
start = time.perf_counter()

brute_min, brute_max = brute_force(transactions)

brute_time = time.perf_counter() - start


# Step 6: Display Divide and Conquer Results
print("\nDIVIDE AND CONQUER RESULT")

print("Minimum transaction amount:", dc_min)
print("Maximum transaction amount:", dc_max)
print("Execution time:", dc_time)


# Step 7: Display Brute Force Results
print("\nBRUTE FORCE RESULT")

print("Minimum transaction amount:", brute_min)
print("Maximum transaction amount:", brute_max)
print("Execution time:", brute_time)


# Step 8: Compare both approaches
print("\nFINAL COMPARISON")

print("Minimum values match:", dc_min == brute_min)
print("Maximum values match:", dc_max == brute_max)

print("\nTask 5 completed successfully!")
