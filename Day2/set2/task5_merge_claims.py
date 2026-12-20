
# Two sorted claim lists from regional offices

office_a = [101, 105, 110, 120, 130, 145]
office_b = [102, 108, 115, 125, 140, 150]


def merge_sorted_lists(first, second):
    i = 0
    j = 0
    merged = []

    while i < len(first) and j < len(second):

        if first[i] <= second[j]:
            merged.append(first[i])
            i += 1
        else:
            merged.append(second[j])
            j += 1

    # Add remaining values
    merged.extend(first[i:])
    merged.extend(second[j:])

    return merged


result = merge_sorted_lists(office_a, office_b)

print("REGIONAL OFFICE A:", office_a)
print("REGIONAL OFFICE B:", office_b)

print("\nMERGED CLAIM LIST")
print(result)

print("\nVERIFICATION")
print("List is sorted:", result == sorted(result))
print("Total claims:", len(result))

print("\nEMPTY INPUT TEST")
print("Empty merge:", merge_sorted_lists([], []))

print("\nTask 5 completed successfully!")
