


hourly_parcels = [
    120, 150, 180, 200,
    220, 250, 300, 350,
    400, 450, 500, 550,
    600, 650, 700, 750,
    300, 280, 260, 240,
    200, 180, 160, 140
]


def busiest_window(data, window_size):
    current_sum = sum(data[:window_size])
    maximum_sum = current_sum
    best_start = 0

    for i in range(window_size, len(data)):
        current_sum += data[i]
        current_sum -= data[i - window_size]

        if current_sum > maximum_sum:
            maximum_sum = current_sum
            best_start = i - window_size + 1

    return best_start, maximum_sum


window_size = 4

start, maximum_sum = busiest_window(
    hourly_parcels, window_size
)

average = maximum_sum / window_size

print("TOTAL HOURS:", len(hourly_parcels))
print("WINDOW SIZE:", window_size, "HOURS")

print("\nBUSIEST 4-HOUR WINDOW")
print("Starting hour:", start)
print("Ending hour:", start + window_size)
print("Parcel counts:", hourly_parcels[start:start + window_size])
print("Total parcels:", maximum_sum)
print("Average parcels per hour:", round(average, 2))


# Brute-force verification
brute_force_max = max(
    sum(hourly_parcels[i:i + window_size])
    for i in range(len(hourly_parcels) - window_size + 1)
)

print("\nFINAL VERIFICATION")
print("Sliding Window result:", maximum_sum)
print("Brute Force result:", brute_force_max)
print("Both results match:", maximum_sum == brute_force_max)

print("\nTask 4 completed successfully!")
