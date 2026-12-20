
# Insurance claim duplicate detection using hashing

claims = [
    ("POL100", "2026-12-01"),
    ("POL200", "2026-12-02"),
    ("POL300", "2026-12-03"),
    ("pol100", "2026-12-01"),
    ("POL 200", "2026-12-02"),
    ("POL400", "2026-12-04"),
    ("POL300", "2026-12-03")
]


def normalize(policy, date):
    clean_policy = "".join(policy.upper().split())
    return clean_policy, date.strip()


def detect_duplicates(data):
    seen = {}
    duplicates = []

    for policy, date in data:
        key = normalize(policy, date)

        if key in seen:
            duplicates.append(key)
        else:
            seen[key] = True

    return duplicates


duplicates = detect_duplicates(claims)

print("TOTAL CLAIMS:", len(claims))

print("\nDUPLICATE CLAIMS")

for policy, date in duplicates:
    print("Policy:", policy, "| Incident Date:", date)

print("\nTOTAL DUPLICATE SUBMISSIONS:", len(duplicates))

print("\nCOLLISION HANDLING")
print("Python dictionaries handle hash collisions internally.")

print("\nVERIFICATION")
print("Duplicate detection successful:", len(duplicates) == 3)

print("\nEMPTY INPUT TEST")
print("Empty result:", detect_duplicates([]))

print("\nTask 2 completed successfully!")
