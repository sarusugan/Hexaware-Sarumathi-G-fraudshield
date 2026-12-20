
# Day 2 - Set 3 - Task 5
# Palindrome Delivery Route using Two Pointers

import re

def is_palindrome(route):
    # Extract complete hub codes, ignoring separators and case
    hubs = re.findall(r"HUB-[A-Z0-9]+", route.upper())

    left = 0
    right = len(hubs) - 1

    while left < right:
        if hubs[left] != hubs[right]:
            return False

        left += 1
        right -= 1

    return True


routes = [
    "HUB-A -> HUB-B -> HUB-A",
    "HUB-A -> HUB-B -> HUB-C",
    "ABC-CBA",
    "HUB-X -> HUB-Y -> HUB-X"
]

print("DELIVERY ROUTE PALINDROME CHECK")

for route in routes:
    print("\nRoute:", route)
    print("Palindrome:", is_palindrome(route))

print("\nFINAL VERIFICATION")
print("First route:",
      is_palindrome("HUB-A -> HUB-B -> HUB-A"))

print("Second route:",
      is_palindrome("HUB-A -> HUB-B -> HUB-C"))

print("Empty route:", is_palindrome(""))

print("\nTask 5 completed successfully!")
