
// DAY 5 - SET 1 - TASK 5
// RETAIL INVENTORY - MONGODB

// 1. Select database
use("RetailInventoryDB");

// 2. Create reviews collection with JSON Schema validation
if (!db.getCollectionNames().includes("reviews")) {
    db.createCollection("reviews", {
        validator: {
            $jsonSchema: {
                bsonType: "object",
                required: [
                    "reviewId",
                    "productSKU",
                    "customerName",
                    "rating",
                    "reviewText"
                ],
                properties: {
                    reviewId: {
                        bsonType: "int",
                        description: "Review ID is required"
                    },
                    productSKU: {
                        bsonType: "int"
                    },
                    customerName: {
                        bsonType: "string"
                    },
                    rating: {
                        bsonType: "int",
                        minimum: 1,
                        maximum: 5
                    },
                    reviewText: {
                        bsonType: "string"
                    },
                    reviewDate: {
                        bsonType: "date"
                    }
                }
            }
        }
    });
}

// 3. Insert 10 product reviews
db.reviews.insertMany([
    {
        reviewId: 1, productSKU: 101,
        customerName: "Arun", rating: 5,
        reviewText: "Excellent laptop",
        reviewDate: new Date()
    },
    {
        reviewId: 2, productSKU: 102,
        customerName: "Priya", rating: 4,
        reviewText: "Comfortable chair",
        reviewDate: new Date()
    },
    {
        reviewId: 3, productSKU: 103,
        customerName: "Kumar", rating: 3,
        reviewText: "Good quality shirt",
        reviewDate: new Date()
    },
    {
        reviewId: 4, productSKU: 104,
        customerName: "Divya", rating: 5,
        reviewText: "Good product",
        reviewDate: new Date()
    },
    {
        reviewId: 5, productSKU: 105,
        customerName: "Ravi", rating: 4,
        reviewText: "Useful book",
        reviewDate: new Date()
    },
    {
        reviewId: 6, productSKU: 106,
        customerName: "Meena", rating: 5,
        reviewText: "Great football",
        reviewDate: new Date()
    },
    {
        reviewId: 7, productSKU: 107,
        customerName: "Siva", rating: 3,
        reviewText: "Average cooking pan",
        reviewDate: new Date()
    },
    {
        reviewId: 8, productSKU: 108,
        customerName: "Anu", rating: 4,
        reviewText: "Nice toy",
        reviewDate: new Date()
    },
    {
        reviewId: 9, productSKU: 109,
        customerName: "Manoj", rating: 5,
        reviewText: "Good notebook",
        reviewDate: new Date()
    },
    {
        reviewId: 10, productSKU: 110,
        customerName: "Lakshmi", rating: 4,
        reviewText: "Clear sound headphones",
        reviewDate: new Date()
    }
]);

// 4. Retrieve all reviews
db.reviews.find();

// 5. Find reviews with rating 5
db.reviews.find({ rating: 5 });

// 6. Update one review
db.reviews.updateOne(
    { reviewId: 1 },
    { $set: { reviewText: "Excellent laptop with great performance" } }
);

// 7. Delete one review
db.reviews.deleteOne({ reviewId: 10 });

// 8. Verify remaining reviews
db.reviews.find();

print("MongoDB Task 5 completed");
