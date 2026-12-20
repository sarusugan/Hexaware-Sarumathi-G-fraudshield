
from collections import deque

# Claim approval stages
graph = {
    "Registration": ["Assessment"],
    "Assessment": ["Surveyor", "Settlement"],
    "Surveyor": ["Settlement"],
    "Settlement": []
}


# BFS shortest path
def shortest_path(graph, start, destination):
    queue = deque([(start, [start])])
    visited = {start}

    while queue:
        node, path = queue.popleft()

        if node == destination:
            return path

        for neighbour in graph[node]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour, path + [neighbour]))

    return None


# DFS cycle detection
def detect_cycle(graph):
    visited = set()
    active = set()

    def dfs(node):
        visited.add(node)
        active.add(node)

        for neighbour in graph[node]:
            if neighbour not in visited:
                if dfs(neighbour):
                    return True
            elif neighbour in active:
                return True

        active.remove(node)
        return False

    for node in graph:
        if node not in visited:
            if dfs(node):
                return True

    return False


print("CLAIM APPROVAL GRAPH")

for stage, next_stages in graph.items():
    print(stage, "->", next_stages)

print("\nSHORTEST APPROVAL PATH")

path = shortest_path(
    graph, "Registration", "Settlement"
)

print(" -> ".join(path))

print("\nCYCLE DETECTION")
print("Cycle detected:", detect_cycle(graph))

# Test a graph containing a loop
cyclic_graph = {
    "Registration": ["Assessment"],
    "Assessment": ["Surveyor"],
    "Surveyor": ["Registration"]
}

print("\nCYCLIC GRAPH TEST")
print("Cycle detected:", detect_cycle(cyclic_graph))

print("\nTask 3 completed successfully!")
