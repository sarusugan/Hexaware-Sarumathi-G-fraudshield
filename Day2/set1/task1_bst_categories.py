


class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None


class BinarySearchTree:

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
            elif value < current.value:
                current = current.left
            else:
                current = current.right

        return False

    def inorder(self, node):
        if node:
            self.inorder(node.left)
            print(node.value, end=" | ")
            self.inorder(node.right)

    def preorder(self, node):
        if node:
            print(node.value, end=" | ")
            self.preorder(node.left)
            self.preorder(node.right)

    def postorder(self, node):
        if node:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.value, end=" | ")


# 15 sample product categories
categories = [
    "Electronics",
    "Clothing",
    "Books",
    "Furniture",
    "Beauty",
    "Sports",
    "Mobiles",
    "Laptops",
    "Shoes",
    "Watches",
    "Groceries",
    "Toys",
    "Kitchen",
    "Gaming",
    "Accessories"
]

bst = BinarySearchTree()

# Insert categories
for category in categories:
    bst.insert(category)

print("TOTAL CATEGORIES:", len(categories))

print("\nINORDER TRAVERSAL")
bst.inorder(bst.root)

print("\n\nPREORDER TRAVERSAL")
bst.preorder(bst.root)

print("\n\nPOSTORDER TRAVERSAL")
bst.postorder(bst.root)

# Search test
print("\n\nSEARCH RESULTS")
print("Search Electronics:", bst.search("Electronics"))
print("Search Mobiles:", bst.search("Mobiles"))
print("Search Pharmacy:", bst.search("Pharmacy"))

print("\nTask 1 completed successfully!")
