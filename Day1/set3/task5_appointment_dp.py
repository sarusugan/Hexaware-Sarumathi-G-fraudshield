
# SET 3 - TASK 5
# Maximum Number of Doctor Appointments
# Dynamic Programming vs Greedy

# Time is represented in minutes from 9:00 AM.
# Example: 30 means 9:30 AM.

appointments = [
    {"id": 1, "start": 0, "end": 60},
    {"id": 2, "start": 30, "end": 60},
    {"id": 3, "start": 60, "end": 90},
    {"id": 4, "start": 60, "end": 120},
    {"id": 5, "start": 90, "end": 120},
    {"id": 6, "start": 120, "end": 150},
    {"id": 7, "start": 100, "end": 180},
    {"id": 8, "start": 150, "end": 210},
    {"id": 9, "start": 180, "end": 240},
    {"id": 10, "start": 210, "end": 270}
]

print("TOTAL APPOINTMENTS:", len(appointments))


# STEP 1: Sort appointments by finishing time
appointments.sort(key=lambda x: x["end"])


# STEP 2: Find the last compatible appointment
def find_previous(appointments, index):

    for j in range(index - 1, -1, -1):

        if appointments[j]["end"] <= appointments[index]["start"]:
            return j

    return -1


# STEP 3: Dynamic Programming
def dynamic_programming(appointments):

    n = len(appointments)

    dp = [0] * (n + 1)

    for i in range(1, n + 1):

        current = appointments[i - 1]

        previous = find_previous(appointments, i - 1)

        include = 1 + dp[previous + 1]

        exclude = dp[i - 1]

        dp[i] = max(include, exclude)

    return dp[n], dp


# STEP 4: Greedy Algorithm
def greedy_algorithm(appointments):

    selected = []
    last_end = -1

    for appointment in appointments:

        if appointment["start"] >= last_end:

            selected.append(appointment)
            last_end = appointment["end"]

    return selected


# STEP 5: Run Dynamic Programming
dp_result, dp_table = dynamic_programming(appointments)


# STEP 6: Run Greedy
greedy_result = greedy_algorithm(appointments)


# STEP 7: Display Dynamic Programming result
print("\nDYNAMIC PROGRAMMING RESULT")

print("Maximum appointments:", dp_result)

print("DP Table:", dp_table)


# STEP 8: Display Greedy result
print("\nGREEDY RESULT")

print("Maximum appointments:", len(greedy_result))

print("Selected appointment IDs:")

for appointment in greedy_result:
    print(appointment["id"])


# STEP 9: Final comparison
print("\nFINAL COMPARISON")

print("DP maximum:", dp_result)
print("Greedy maximum:", len(greedy_result))

print("Both results match:",
      dp_result == len(greedy_result))

print("\nTask 5 completed successfully!")
