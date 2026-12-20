
# Day 2 - Set 1 - Task 5
# Find pairs of order values matching gift card value

# Sorted order values
order_values = [
    100, 150, 200, 250, 300,
    350, 400, 450, 500, 550,
    600, 650, 700, 750, 800
]

gift_card_value = 900


def find_pairs(values, target):
    left = 0
    right = len(values) - 1

    pairs = []

    while left < right:

        current_sum = values[left] + values[right]

        if current_sum == target:
            pairs.append((values[left], values[right]))

            left += 1
            right -= 1

        elif current_sum < target:
            left += 1

        else:
            right -= 1

    return pairs


# Find matching pairs
result = find_pairs(order_values, gift_card_value)


print("SORTED ORDER VALUES")
print(order_values)

print("\nGIFT CARD VALUE:", gift_card_value)

print("\nMATCHING ORDER VALUE PAIRS")

if result:
    for pair in result:
        print(pair[0], "+", pair[1], "=", gift_card_value)
else:
    print("No matching pairs found")

print("\nTOTAL MATCHING PAIRS:", len(result))


# Verification
print("\nFINAL VERIFICATION")

all_valid = all(
    first + second == gift_card_value
    for first, second in result
)

print("All pairs are valid:", all_valid)

print("\nTask 5 completed successfully!")
