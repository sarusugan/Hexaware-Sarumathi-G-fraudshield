
import random
import time

# Generate 5000 hospital appointments
random.seed(42)

appointments = []

for i in range(5000):
    appointments.append({
        "appointment_id": 1001 + i,
        "urgency": random.randint(1, 5),
        "arrival_time": random.randint(0, 720)
    })


# Sorting priority: urgency first, then arrival time
def sort_key(appointment):
    return (appointment["urgency"], appointment["arrival_time"])


# Selection Sort
def selection_sort(data):
    arr = data.copy()
    swaps = 0

    for i in range(len(arr)):
        min_index = i

        for j in range(i + 1, len(arr)):
            if sort_key(arr[j]) < sort_key(arr[min_index]):
                min_index = j

        if min_index != i:
            arr[i], arr[min_index] = arr[min_index], arr[i]
            swaps += 1

    return arr, swaps


# Quick Sort
def quick_sort(data):
    arr = data.copy()
    swaps = 0

    def partition(low, high):
        nonlocal swaps

        pivot = sort_key(arr[high])
        i = low - 1

        for j in range(low, high):
            if sort_key(arr[j]) <= pivot:
                i += 1

                if i != j:
                    arr[i], arr[j] = arr[j], arr[i]
                    swaps += 1

        if i + 1 != high:
            arr[i + 1], arr[high] = arr[high], arr[i + 1]
            swaps += 1

        return i + 1

    def quick_sort_recursive(low, high):
        if low < high:
            pivot_index = partition(low, high)
            quick_sort_recursive(low, pivot_index - 1)
            quick_sort_recursive(pivot_index + 1, high)

    quick_sort_recursive(0, len(arr) - 1)

    return arr, swaps


# Execute Selection Sort
start = time.perf_counter()
selection_result, selection_swaps = selection_sort(appointments)
selection_time = time.perf_counter() - start


# Execute Quick Sort
start = time.perf_counter()
quick_result, quick_swaps = quick_sort(appointments)
quick_time = time.perf_counter() - start


# Expected sorted result
expected = sorted(appointments, key=sort_key)

# Verify using sorting keys
selection_correct = (
    [sort_key(x) for x in selection_result]
    == [sort_key(x) for x in expected]
)

quick_correct = (
    [sort_key(x) for x in quick_result]
    == [sort_key(x) for x in expected]
)


# Display results
print("TOTAL APPOINTMENTS:", len(appointments))

print("\nSELECTION SORT RESULT")
print("Execution time:", selection_time)
print("Number of swaps:", selection_swaps)

print("\nQUICK SORT RESULT")
print("Execution time:", quick_time)
print("Number of swaps:", quick_swaps)

print("\nFIRST 10 SORTED APPOINTMENTS")
for appointment in selection_result[:10]:
    print(appointment)

print("\nFINAL VERIFICATION")
print("Selection Sort correct:", selection_correct)
print("Quick Sort correct:", quick_correct)

print(
    "Both sorting results match:",
    [sort_key(x) for x in selection_result]
    == [sort_key(x) for x in quick_result]
)

print("\nTask 2 completed successfully!")
