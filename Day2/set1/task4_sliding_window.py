
# Day 2 - Set 1 - Task 4
# Find busiest continuous 3-hour window

import random

# Generate requests per minute for 24 hours
random.seed(42)

requests = [
    random.randint(50, 200)
    for _ in range(24 * 60)
]

# Add a traffic peak to demonstrate the busiest window
for i in range(600, 780):
    requests[i] += 150


# Sliding window algorithm
def busiest_window(data, window_size):
    if len(data) < window_size:
        return None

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


# 3 hours = 180 minutes
window_size = 180

result = busiest_window(requests, window_size)

start_minute, maximum_requests = result

end_minute = start_minute + window_size

start_hour = start_minute // 60
start_min = start_minute % 60

end_hour = end_minute // 60
end_min = end_minute % 60

print("TOTAL DATA POINTS:", len(requests))
print("TOTAL HOURS: 24")
print("WINDOW SIZE: 3 HOURS (180 MINUTES)")

print("\nBUSIEST 3-HOUR WINDOW")
print("Starting time: {:02d}:{:02d}".format(start_hour, start_min))
print("Ending time: {:02d}:{:02d}".format(end_hour, end_min))
print("Total requests:", maximum_requests)
print("Average requests per minute:",
      round(maximum_requests / window_size, 2))

print("\nVERIFICATION")

# Compare with brute-force method
brute_force_max = max(
    sum(requests[i:i + window_size])
    for i in range(len(requests) - window_size + 1)
)

print("Sliding Window result:", maximum_requests)
print("Brute Force result:", brute_force_max)
print("Both results match:", maximum_requests == brute_force_max)

print("\nTask 4 completed successfully!")
