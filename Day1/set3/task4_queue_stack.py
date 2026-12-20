
# SET 3 - TASK 4
# Hospital Walk-in Queue and Recent Patients Stack

# =====================================
# PART 1: CUSTOM QUEUE
# Walk-in Token Line - FIFO
# =====================================

class PatientQueue:

    def __init__(self):
        self.items = []
        self.front = 0

    def enqueue(self, patient):
        self.items.append(patient)

    def dequeue(self):
        if self.front >= len(self.items):
            return None

        patient = self.items[self.front]
        self.front += 1

        return patient

    def display(self):
        print(self.items[self.front:])


print("CUSTOM QUEUE - WALK-IN PATIENTS")

queue = PatientQueue()

queue.enqueue("Patient 101")
queue.enqueue("Patient 102")
queue.enqueue("Patient 103")

print("Queue before service:")
queue.display()

print("Patient called:", queue.dequeue())

print("Queue after service:")
queue.display()


# =====================================
# PART 2: CUSTOM STACK
# Recent Patients Viewed - LIFO
# =====================================

class PatientStack:

    def __init__(self):
        self.items = []

    def push(self, patient):
        self.items.append(patient)

    def pop(self):
        if not self.items:
            return None

        return self.items.pop()

    def display(self):
        print(self.items)


print("\nCUSTOM STACK - RECENT PATIENTS")

stack = PatientStack()

stack.push("Patient 101")
stack.push("Patient 102")
stack.push("Patient 103")

print("History before back:")
stack.display()

print("Recently viewed patient:", stack.pop())

print("History after back:")
stack.display()


# =====================================
# PART 3: PERFORMANCE COMPARISON
# =====================================

from collections import deque
import time

n = 50000

# Custom Queue
custom_queue = PatientQueue()

start = time.perf_counter()

for i in range(n):
    custom_queue.enqueue(i)

for i in range(n):
    custom_queue.dequeue()

custom_time = time.perf_counter() - start


# Built-in Queue using deque
builtin_queue = deque()

start = time.perf_counter()

for i in range(n):
    builtin_queue.append(i)

for i in range(n):
    builtin_queue.popleft()

builtin_time = time.perf_counter() - start


print("\nPERFORMANCE COMPARISON")
print("Custom Queue Time:", custom_time)
print("Built-in Deque Time:", builtin_time)

print("\nTask 4 completed successfully!")
