
from collections import deque

# Microservice deployment dependency graph
graph = {
    "Cart": ["Pricing"],
    "Pricing": ["Inventory"],
    "Inventory": ["Payment"],
    "Payment": ["Shipping"],
    "Shipping": [],
    "Notification": ["Shipping"],
    "User": ["Cart"],
    "Database": ["Inventory"]
}


# BFS traversal
def bfs(graph, start):
    visited = set()
    queue = deque([start])
    order = []

    while queue:
        node = queue.popleft()

        if node not in visited:
            visited.add(node)
            order.append(node)

            for neighbour in graph[node]:
                if neighbour not in visited:
                    queue.append(neighbour)

    return order


# DFS traversal
def dfs(graph, start):
    visited = set()
    order = []

    def visit(node):
        if node not in visited:
            visited.add(node)
            order.append(node)

            for neighbour in graph[node]:
                visit(neighbour)

    visit(start)
    return order


# Detect circular dependency using DFS
def has_cycle(graph):
    visited = set()
    recursion_stack = set()

    def detect(node):
        visited.add(node)
        recursion_stack.add(node)

        for neighbour in graph[node]:
            if neighbour not in visited:
                if detect(neighbour):
                    return True
            elif neighbour in recursion_stack:
                return True

        recursion_stack.remove(node)
        return False

    for node in graph:
        if node not in visited:
            if detect(node):
                return True

    return False


# Topological deployment order using BFS (Kahn's algorithm)
def deployment_order(graph):
    indegree = {node: 0 for node in graph}

    for node in graph:
        for neighbour in graph[node]:
            indegree[neighbour] += 1

    queue = deque(
        node for node in graph if indegree[node] == 0
    )

    result = []

    while queue:
        node = queue.popleft()
        result.append(node)

        for neighbour in graph[node]:
            indegree[neighbour] -= 1

            if indegree[neighbour] == 0:
                queue.append(neighbour)

    if len(result) != len(graph):
        return None

    return result


print("MICROSERVICE DEPENDENCY GRAPH")
for service, dependencies in graph.items():
    print(service, "->", dependencies)

print("\nBFS TRAVERSAL FROM CART")
print(bfs(graph, "Cart"))

print("\nDFS TRAVERSAL FROM CART")
print(dfs(graph, "Cart"))

print("\nVALID DEPLOYMENT ORDER")
print(deployment_order(graph))

print("\nCIRCULAR DEPENDENCY CHECK")
print("Cycle detected:", has_cycle(graph))


# Test circular dependency
cyclic_graph = {
    "Cart": ["Pricing"],
    "Pricing": ["Inventory"],
    "Inventory": ["Cart"]
}

print("\nCIRCULAR GRAPH TEST")
print("Cycle detected:", has_cycle(cyclic_graph))

print("\nTask 3 completed successfully!")
