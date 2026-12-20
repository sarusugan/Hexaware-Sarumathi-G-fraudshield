
import time

# Generate 20,000 appointment records
appointments = []

for i in range(20000):
    appointments.append({
        "patient_id": 100001 + i,
        "slot": f"10:{i % 60:02d}"
    })


# Add duplicate bookings using the exact original slots
appointments.extend([
    {"patient_id": 100101, "slot": "10:40"},
    {"patient_id": 100205, "slot": "10:24"},
    {"patient_id": 100500, "slot": "10:19"},
    {"patient_id": 100101, "slot": "10:40"}
])


# Dictionary-based detection
def dictionary_detection(data):
    seen = set()
    duplicates = set()

    for appointment in data:
        key = (appointment["patient_id"], appointment["slot"])

        if key in seen:
            duplicates.add(key)
        else:
            seen.add(key)

    return duplicates


# List-based detection
def list_detection(data):
    duplicates = set()

    for i in range(len(data)):
        key1 = (
            data[i]["patient_id"],
            data[i]["slot"]
        )

        for j in range(i + 1, len(data)):
            key2 = (
                data[j]["patient_id"],
                data[j]["slot"]
            )

            if key1 == key2:
                duplicates.add(key1)

    return duplicates


# Dictionary performance
start = time.perf_counter()
dictionary_duplicates = dictionary_detection(appointments)
dictionary_time = time.perf_counter() - start


# List scan performance
start = time.perf_counter()
list_duplicates = list_detection(appointments)
list_time = time.perf_counter() - start


# Display results
print("TOTAL APPOINTMENTS:", len(appointments))

print("\nDOUBLE-BOOKED APPOINTMENTS")

for patient_id, slot in sorted(dictionary_duplicates):
    print("Patient ID:", patient_id, "| Slot:", slot)

print("\nTotal duplicate bookings:", len(dictionary_duplicates))

print("\nPERFORMANCE COMPARISON")
print("Dictionary Time:", dictionary_time)
print("List Scan Time:", list_time)

print("\nFINAL VERIFICATION")
print("Dictionary duplicate count:", len(dictionary_duplicates))
print("List scan duplicate count:", len(list_duplicates))
print("Both methods match:",
      dictionary_duplicates == list_duplicates)

print("\nTask 3 completed successfully!")
