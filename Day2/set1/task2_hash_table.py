
import time
import random


# Custom Hash Table using Chaining
class HashTable:

    def __init__(self, size):
        self.size = size
        self.table = [[] for _ in range(size)]

    def hash_function(self, key):
        return key % self.size

    def insert(self, key, value):
        index = self.hash_function(key)

        for pair in self.table[index]:
            if pair[0] == key:
                pair[1] = value
                return

        self.table[index].append([key, value])

    def search(self, key):
        index = self.hash_function(key)

        for pair in self.table[index]:
            if pair[0] == key:
                return pair[1]

        return None


# Create custom hash table
custom_table = HashTable(10)

# Demonstrate collision
custom_table.insert(15, "SKU-15")
custom_table.insert(25, "SKU-25")
custom_table.insert(35, "SKU-35")

print("HASH COLLISION DEMONSTRATION")
print("Key 15, 25 and 35 use the same bucket.")
print("Bucket contents:", custom_table.table[5])

print("\nCUSTOM HASH TABLE SEARCH")
print("Search 15:", custom_table.search(15))
print("Search 25:", custom_table.search(25))
print("Search 99:", custom_table.search(99))


# Generate 100,000 SKU records
sku_data = {
    i: f"SKU-{i}"
    for i in range(100000)
}

# Build custom hash table
large_table = HashTable(200003)

for key, value in sku_data.items():
    large_table.insert(key, value)


# Prepare lookup keys
random.seed(42)
lookup_keys = [random.randint(0, 99999) for _ in range(10000)]


# Benchmark custom hash table
start = time.perf_counter()

for key in lookup_keys:
    large_table.search(key)

custom_time = time.perf_counter() - start


# Benchmark built-in dictionary
start = time.perf_counter()

for key in lookup_keys:
    sku_data.get(key)

builtin_time = time.perf_counter() - start


# Display performance
print("\nPERFORMANCE COMPARISON")
print("Total SKUs:", len(sku_data))
print("Total lookups:", len(lookup_keys))
print("Custom Hash Table Time:", custom_time)
print("Built-in Dictionary Time:", builtin_time)

print("\nFINAL VERIFICATION")
print("Custom search correct:",
      large_table.search(500) == "SKU-500")

print("Dictionary search correct:",
      sku_data.get(500) == "SKU-500")

print("\nTask 2 completed successfully!")
