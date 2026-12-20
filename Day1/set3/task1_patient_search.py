
import time

# STEP 1: Create 20,000 patient records

patients = []

for patient_id in range(100001, 120001):
    patients.append({
        "patient_id": patient_id,
        "patient_name": f"Patient_{patient_id}",
        "age": 25
    })

print("Total patient records:", len(patients))


# STEP 2: Linear Search

def linear_search(data, target):

    for patient in data:
        if patient["patient_id"] == target:
            return patient

    return None


# STEP 3: Binary Search

def binary_search(data, target):

    low = 0
    high = len(data) - 1

    while low <= high:

        mid = (low + high) // 2

        if data[mid]["patient_id"] == target:
            return data[mid]

        elif data[mid]["patient_id"] < target:
            low = mid + 1

        else:
            high = mid - 1

    return None


# STEP 4: Prepare 1,000 patient ID lookups

targets = [
    patients[(i * 19) % len(patients)]["patient_id"]
    for i in range(1000)
]


# STEP 5: Benchmark Linear Search

start = time.perf_counter()

for target in targets:
    result = linear_search(patients, target)

linear_time = time.perf_counter() - start


# STEP 6: Benchmark Binary Search

start = time.perf_counter()

for target in targets:
    result = binary_search(patients, target)

binary_time = time.perf_counter() - start


# STEP 7: Display results

print("\nSEARCHING RESULTS")

print("Total lookups:", len(targets))

print("\nLinear Search Time:", linear_time, "seconds")

print("Binary Search Time:", binary_time, "seconds")


# STEP 8: Verify results

print("\nVERIFICATION")

all_found = all(
    linear_search(patients, target) ==
    binary_search(patients, target)
    for target in targets
)

print("Both search results match:", all_found)

print("\nTask 1 completed successfully!")
