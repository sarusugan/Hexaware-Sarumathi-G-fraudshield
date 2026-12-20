use("RetailReservationDB");

// Sample products collection
db.products.drop();

db.products.insertMany([
    {
        product_id: 1,
        product_name: "Laptop",
        category: "Electronics",
        stock: 20
    },
    {
        product_id: 2,
        product_name: "Mobile",
        category: "Electronics",
        stock: 15
    },
    {
        product_id: 3,
        product_name: "Headphones",
        category: "Electronics",
        stock: 8
    }
]);

// Check stock before reservation
db.products.find();

// Reserve 2 laptops using an atomic update
const result = db.products.updateOne(
    {
        product_id: 1,
        stock: { $gte: 2 }
    },
    {
        $inc: { stock: -2 }
    }
);

if (result.modifiedCount === 1) {
    print("Stock reserved successfully.");
} else {
    print("Insufficient stock or product not found.");
}

// Check stock after reservation
db.products.find(
    { product_id: 1 }
);

// Try reserving more stock than available
const failedResult = db.products.updateOne(
    {
        product_id: 3,
        stock: { $gte: 100 }
    },
    {
        $inc: { stock: -100 }
    }
);

if (failedResult.modifiedCount === 0) {
    print("Insufficient stock. Stock was not changed.");
}

// Verify product stock
db.products.find();