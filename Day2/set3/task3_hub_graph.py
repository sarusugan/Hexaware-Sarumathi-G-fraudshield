


from collections import deque

# Undirected hub-to-hub network
graph = {
    "HUB-A": ["HUB-B", "HUB-C"],
    "HUB-B": ["HUB-A", "HUB-D", "HUB-E"],
    "HUB-C": ["HUB-A", "HUB-F"],
    "HUB-D": ["HUB-B", "HUB-G"],
    "HUB-E": ["HUB-B", "HUB-H"],
    "HUB-F": ["HUB-C", "HUB-I"],
    "HUB-G": ["HUB-D", "HUB-J"],
    "HUB-H": ["HUB-E", "HUB-J"],
    "HUB-I": ["HUB-F", "HUB-J"],
    "HUB-J": ["HUB-G", "HUB-H", "HUB-I"]
}


# BFS shortest route
def bfs_shortest_path(graph, start, destination):
    queue = deque([(start, [start])])
    visited = {start}

    while queue:
        current, path = queue.popleft()

        if current == destination:
            return path

        for neighbour in graph[current]:
            if neighbour not in visited:
                visited.add(neighbour)
                queue.append((neighbour, path + [neighbour]))

    return None


# DFS reachable hubs
def dfs_reachable(graph, start):
    visited = set()
    order = []

    def visit(node):
        visited.add(node)
        order.append(node)

        for neighbour in graph[node]:
            if neighbour not in visited:
                visit(neighbour)

    visit(start)
    return order


print("LOGISTICS HUB ADJACENCY LIST")

for hub, routes in graph.items():
    print(hub, "->", routes)

print("\nTOTAL HUBS:", len(graph))

print("\nSHORTEST ROUTE: HUB-A TO HUB-J")

route = bfs_shortest_path(graph, "HUB-A", "HUB-J")

print(" -> ".join(route))
print("Minimum hops:", len(route) - 1)

print("\nDFS REACHABLE HUBS FROM CENTRAL DEPOT HUB-A")

reachable = dfs_reachable(graph, "HUB-A")

print(reachable)
print("Total reachable hubs:", len(reachable))

print("\nFINAL VERIFICATION")
print("All 10 hubs reachable:", len(reachable) == 10)
print("Route found:", route is not None)

print("\nTask 3 completed successfully!")
