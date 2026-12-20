
# Daily insurance claims for 30 days

claims_per_day = [
    80, 120, 130, 150, 90,
    110, 125, 140, 160, 170,
    95, 105, 115, 125, 135,
    145, 155, 165, 175, 185,
    70, 80, 90, 100, 110,
    120, 130, 140, 150, 160
]


def longest_run(data, threshold):
    longest = 0
    current = 0
    best_start = -1
    current_start = 0

    for i, value in enumerate(data):
        if value > threshold:
            if current == 0:
                current_start = i
            current += 1

            if current > longest:
                longest = current
                best_start = current_start
        else:
            current = 0

    return longest, best_start


length, start = longest_run(claims_per_day, 100)

print("TOTAL DAYS:", len(claims_per_day))
print("THRESHOLD: Claims greater than 100")

print("\nLONGEST CONSECUTIVE RUN")
print("Number of days:", length)
print("Starting day:", start + 1)
print("Ending day:", start + length)

print("\nVERIFICATION")

expected = max(
    (len(list(group)) for value, group in
     __import__("itertools").groupby(
         claims_per_day, key=lambda x: x > 100
     ) if value),
    default=0
)

print("Sliding Window result:", length)
print("Verification result:", expected)
print("Both results match:", length == expected)

print("\nTask 4 completed successfully!")
