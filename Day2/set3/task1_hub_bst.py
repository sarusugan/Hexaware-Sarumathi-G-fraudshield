


class Node:
    def __init__(self, code):
        self.code = code
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    def insert(self, code):
        self.root = self._insert(self.root, code)

    def _insert(self, node, code):
        if node is None:
            return Node(code)

        if code < node.code:
            node.left = self._insert(node.left, code)
        elif code > node.code:
            node.right = self._insert(node.right, code)

        return node

    def search(self, code):
        current = self.root

        while current:
            if current.code == code:
                return True
            elif code < current.code:
                current = current.left
            else:
                current = current.right

        return False

    def height(self, node):
        if node is None:
            return -1

        return 1 + max(
            self.height(node.left),
            self.height(node.right)
        )

    def inorder(self, node):
        if node:
            self.inorder(node.left)
            print(node.code, end=" ")
            self.inorder(node.right)


# Hub insertion order
hubs = [
    "HUB-D", "HUB-B", "HUB-F", "HUB-A", "HUB-C",
    "HUB-E", "HUB-G", "HUB-I", "HUB-H", "HUB-J"
]

tree = BST()

for hub in hubs:
    tree.insert(hub)

print("TOTAL HUBS:", len(hubs))

print("\nINORDER HUB CODES")
tree.inorder(tree.root)

print("\n\nSEARCH RESULTS")
print("Search HUB-F:", tree.search("HUB-F"))
print("Search HUB-J:", tree.search("HUB-J"))
print("Search HUB-Z:", tree.search("HUB-Z"))

print("\nTREE HEIGHT")
print("Height in edges:", tree.height(tree.root))
print("Height in levels:", tree.height(tree.root) + 1)

# Demonstrate sorted insertion
sorted_tree = BST()

for hub in sorted(hubs):
    sorted_tree.insert(hub)

print("\nSORTED INSERTION TEST")
print("Height in edges:", sorted_tree.height(sorted_tree.root))
print("Height in levels:", sorted_tree.height(sorted_tree.root) + 1)

print("\nTask 1 completed successfully!")
