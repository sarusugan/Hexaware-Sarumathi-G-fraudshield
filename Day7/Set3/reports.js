use("RetailReturnsDB");

// Sample MongoDB collections
db.returns_feedback.drop();
db.customers.drop();
db.products.drop();
db.stores.drop();

db.customers.insertMany([
    { customer_id: 1, customer_name: "Arun" },
    { customer_id: 2, customer_name: "Priya" },
    { customer_id: 3, customer_name: "Karthik" },
    { customer_id: 4, customer_name: "Meena" }
]);

db.products.insertMany([
    { product_id: 1, product_name: "Laptop" },
    { product_id: 2, product_name: "Mobile" },
    { product_id: 3, product_name: "Headphones" }
]);

db.stores.insertMany([
    { store_id: 1, store_name: "Chennai Central", region: "South" },
    { store_id: 2, store_name: "Coimbatore Store", region: "South" },
    { store_id: 3, store_name: "Bangalore Store", region: "South" }
]);

db.returns_feedback.insertMany([
    {
        return_id: 1,
        customer_id: 1,
        product_id: 1,
        store_id: 1,
        refund_amount: 50000,
        rating: 5,
        feedback_text: "Quick refund"
    },
    {
        return_id: 2,
        customer_id: 2,
        product_id: 1,
        store_id: 2,
        refund_amount: 50000,
        rating: 4,
        feedback_text: "Good support"
    },
    {
        return_id: 3,
        customer_id: 3,
        product_id: 2,
        store_id: 1,
        refund_amount: 20000,
        rating: 4,
        feedback_text: "Easy replacement"
    },
    {
        return_id: 4,
        customer_id: 4,
        product_id: 3,
        store_id: 3,
        refund_amount: 3000,
        rating: 5,
        feedback_text: "Satisfied"
    }
]);

// Pipeline 1: Returns with customer and product details
db.returns_feedback.aggregate([
    {
        $lookup: {
            from: "customers",
            localField: "customer_id",
            foreignField: "customer_id",
            as: "customer_details"
        }
    },
    {
        $lookup: {
            from: "products",
            localField: "product_id",
            foreignField: "product_id",
            as: "product_details"
        }
    },
    {
        $project: {
            return_id: 1,
            refund_amount: 1,
            customer_details: 1,
            product_details: 1
        }
    }
]);

// Pipeline 2: Customers with their return records
db.customers.aggregate([
    {
        $lookup: {
            from: "returns_feedback",
            localField: "customer_id",
            foreignField: "customer_id",
            as: "return_records"
        }
    },
    {
        $project: {
            customer_name: 1,
            return_records: 1
        }
    }
]);

// Pipeline 3: Stores with refund statistics
db.stores.aggregate([
    {
        $lookup: {
            from: "returns_feedback",
            localField: "store_id",
            foreignField: "store_id",
            as: "store_returns"
        }
    },
    {
        $project: {
            store_name: 1,
            region: 1,
            total_refunds: {
                $sum: "$store_returns.refund_amount"
            },
            return_count: {
                $size: "$store_returns"
            }
        }
    },
    {
        $sort: {
            total_refunds: -1
        }
    }
]);