
from collections import deque
import time

# =====================================
# PART 1: CUSTOM QUEUE
# Manual Review Backlog - FIFO
# =====================================

class MyQueue:

    def __init__(self):
        self.items = []
        self.front = 0

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if self.front >= len(self.items):
            return None

        item = self.items[self.front]
        self.front += 1

        if self.front == len(self.items):
            self.items = []
            self.front = 0

        return item

    def display(self):
        print(self.items[self.front:])


print("CUSTOM QUEUE - MANUAL REVIEW")

queue = MyQueue()

queue.enqueue("Transaction 101")
queue.enqueue("Transaction 102")
queue.enqueue("Transaction 103")

print("Before review:")
queue.display()

print("Reviewed:", queue.dequeue())

print("After review:")
queue.display()


# =====================================
# PART 2: CUSTOM STACK
# Reverse Last Adjustment - LIFO
# =====================================

class MyStack:

    def __init__(self):
        self.items = []

    def push(self, item):
        self.items.append(item)

    def pop(self):
        if not self.items:
            return None

        return self.items.pop()

    def display(self):
        print(self.items)


print("\nCUSTOM STACK - REVERSE LAST ADJUSTMENT")

stack = MyStack()

stack.push("Adjustment 1: Credit 500")
stack.push("Adjustment 2: Debit 200")
stack.push("Adjustment 3: Credit 100")

print("Before reverse:")
stack.display()

print("Reversed:", stack.pop())

print("After reverse:")
stack.display()


# =====================================
# PART 3: BUILT-IN QUEUE
# Using deque
# =====================================

print("\nBUILT-IN QUEUE - DEQUE")

builtin_queue = deque()

builtin_queue.append("Transaction 101")
builtin_queue.append("Transaction 102")
builtin_queue.append("Transaction 103")

print("Before review:", list(builtin_queue))

print("Reviewed:", builtin_queue.popleft())

print("After review:", list(builtin_queue))


# =====================================
# PART 4: BUILT-IN STACK
# Using Python List
# =====================================

print("\nBUILT-IN STACK - LIST")

builtin_stack = []

builtin_stack.append("Adjustment 1")
builtin_stack.append("Adjustment 2")
builtin_stack.append("Adjustment 3")

print("Before reverse:", builtin_stack)

print("Reversed:", builtin_stack.pop())

print("After reverse:", builtin_stack)


# =====================================
# PART 5: PERFORMANCE COMPARISON
# =====================================

n = 50000

# Custom Queue
custom = MyQueue()

start = time.perf_counter()

for i in range(n):
    custom.enqueue(i)

for i in range(n):
    custom.dequeue()

custom_time = time.perf_counter() - start


# Built-in Queue
built_in = deque()

start = time.perf_counter()

for i in range(n):
    built_in.append(i)

for i in range(n):
    built_in.popleft()

builtin_time = time.perf_counter() - start


print("\nPERFORMANCE COMPARISON")
print("Custom Queue Time:", custom_time)
print("Built-in Deque Time:", builtin_time)

print("\nTask 4 completed successfully!")
