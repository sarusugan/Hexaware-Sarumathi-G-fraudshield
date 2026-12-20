
from collections import deque
import time

# ==================================
# PART 1: OUR OWN STACK
# ==================================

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


print("CUSTOM STACK - UNDO ORDER EDIT")

stack = MyStack()

stack.push("Order 101 created")
stack.push("Order 101 address changed")
stack.push("Order 101 amount changed")

print("Stack before undo:")
stack.display()

last_edit = stack.pop()

print("Undo operation:", last_edit)
print("Stack after undo:")
stack.display()


# ==================================
# PART 2: OUR OWN QUEUE
# ==================================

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

        # Reset storage when all queued items are removed
        if self.front == len(self.items):
            self.items = []
            self.front = 0

        return item

    def display(self):
        print(self.items[self.front:])


print("\nCUSTOM QUEUE - DISPATCH LINE")

queue = MyQueue()

queue.enqueue("Order 101")
queue.enqueue("Order 102")
queue.enqueue("Order 103")

print("Queue before dispatch:")
queue.display()

print("Dispatched:", queue.dequeue())

print("Queue after dispatch:")
queue.display()


# ==================================
# PART 3: BUILT-IN STACK
# ==================================

print("\nBUILT-IN STACK - PYTHON LIST")

builtin_stack = []

builtin_stack.append("Edit 1")
builtin_stack.append("Edit 2")
builtin_stack.append("Edit 3")

print("Before undo:", builtin_stack)
print("Undo operation:", builtin_stack.pop())
print("After undo:", builtin_stack)


# ==================================
# PART 4: BUILT-IN QUEUE
# ==================================

print("\nBUILT-IN QUEUE - DEQUE")

builtin_queue = deque()

builtin_queue.append("Order 101")
builtin_queue.append("Order 102")
builtin_queue.append("Order 103")

print("Before dispatch:", list(builtin_queue))
print("Dispatched:", builtin_queue.popleft())
print("After dispatch:", list(builtin_queue))


# ==================================
# PART 5: PERFORMANCE COMPARISON
# ==================================

n = 50000

# Custom queue
custom_queue = MyQueue()

start = time.perf_counter()

for i in range(n):
    custom_queue.enqueue(i)

for i in range(n):
    custom_queue.dequeue()

custom_time = time.perf_counter() - start


# Built-in deque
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
