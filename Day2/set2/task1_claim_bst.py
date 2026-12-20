
class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None


class BST:
    def __init__(self):
        self.root = None

    def insert(self, value):
        self.root = self._insert(self.root, value)

    def _insert(self, node, value):
        if node is None:
            return Node(value)
        if value < node.value:
            node.left = self._insert(node.left, value)
        elif value > node.value:
            node.right = self._insert(node.right, value)
        return node

    def search(self, value):
        current = self.root
        while current:
            if current.value == value:
                return True
            current = current.left if value < current.value else current.right
        return False

    def inorder(self, node):
        if node:
            self.inorder(node.left)
            print(node.value, end=" ")
            self.inorder(node.right)

    def preorder(self, node):
        if node:
            print(node.value, end=" ")
            self.preorder(node.left)
            self.preorder(node.right)

    def postorder(self, node):
        if node:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.value, end=" ")


claims = [105, 120, 90, 150, 110, 80, 130, 100, 140, 160]

tree = BST()

for claim in claims:
    tree.insert(claim)

print("TOTAL CLAIMS:", len(claims))

print("\nINORDER:")
tree.inorder(tree.root)

print("\n\nPREORDER:")
tree.preorder(tree.root)

print("\n\nPOSTORDER:")
tree.postorder(tree.root)

print("\n\nSEARCH RESULTS")
print("Claim 110:", tree.search(110))
print("Claim 200:", tree.search(200))

print("\nInorder traversal gives claims in sorted order.")
print("Task 1 completed successfully!")
