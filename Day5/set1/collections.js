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
        reviewId: NumberInt(1),
        productSKU: NumberInt(101),
        customerName: "Arun",
        rating: NumberInt(5),
        reviewText: "Excellent laptop",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(2),
        productSKU: NumberInt(102),
        customerName: "Priya",
        rating: NumberInt(4),
        reviewText: "Comfortable chair",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(3),
        productSKU: NumberInt(103),
        customerName: "Kumar",
        rating: NumberInt(3),
        reviewText: "Good quality shirt",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(4),
        productSKU: NumberInt(104),
        customerName: "Divya",
        rating: NumberInt(5),
        reviewText: "Good product",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(5),
        productSKU: NumberInt(105),
        customerName: "Ravi",
        rating: NumberInt(4),
        reviewText: "Useful book",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(6),
        productSKU: NumberInt(106),
        customerName: "Meena",
        rating: NumberInt(5),
        reviewText: "Great football",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(7),
        productSKU: NumberInt(107),
        customerName: "Siva",
        rating: NumberInt(3),
        reviewText: "Average cooking pan",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(8),
        productSKU: NumberInt(108),
        customerName: "Anu",
        rating: NumberInt(4),
        reviewText: "Nice toy",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(9),
        productSKU: NumberInt(109),
        customerName: "Manoj",
        rating: NumberInt(5),
        reviewText: "Good notebook",
        reviewDate: new Date()
    },
    {
        reviewId: NumberInt(10),
        productSKU: NumberInt(110),
        customerName: "Lakshmi",
        rating: NumberInt(4),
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
    {
        $set: {
            reviewText: "Excellent laptop with great performance"
        }
    }
);

// 7. Delete one review
db.reviews.deleteOne({ reviewId: 10 });

// 8. Verify remaining reviews
db.reviews.find();

print("MongoDB Task 5 completed");