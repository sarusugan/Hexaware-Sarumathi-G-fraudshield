


parcels = {
    "TRK1001": ["HUB-A", "HUB-B"],
    "TRK1002": ["HUB-A"],
    "TRK1003": ["HUB-C"],
    "TRK1004": ["HUB-D", "HUB-E"]
}


def record_scan(tracking_number, hub):
    if tracking_number not in parcels:
        parcels[tracking_number] = []

    if hub in parcels[tracking_number]:
        return False

    parcels[tracking_number].append(hub)
    return True


def find_duplicate_scans(data):
    duplicates = []

    for tracking_number, hubs in data.items():
        seen = set()

        for hub in hubs:
            if hub in seen:
                duplicates.append((tracking_number, hub))
            else:
                seen.add(hub)

    return duplicates


print("INITIAL PARCEL RECORDS")

for tracking, hubs in parcels.items():
    print(tracking, ":", hubs)

print("\nRECORDING NEW SCANS")

print("TRK1001 at HUB-C:",
      record_scan("TRK1001", "HUB-C"))

print("TRK1001 at HUB-B again:",
      record_scan("TRK1001", "HUB-B"))

print("TRK1005 at HUB-A:",
      record_scan("TRK1005", "HUB-A"))

# Add duplicate scan for demonstration
parcels["TRK1003"].append("HUB-C")

duplicates = find_duplicate_scans(parcels)

print("\nDUPLICATE SCANS")

for tracking, hub in duplicates:
    print("Tracking:", tracking, "| Hub:", hub)

print("\nTOTAL DUPLICATE SCANS:", len(duplicates))

print("\nFINAL VERIFICATION")
print("Duplicate detection successful:", len(duplicates) == 1)

print("\nTask 2 completed successfully!")
