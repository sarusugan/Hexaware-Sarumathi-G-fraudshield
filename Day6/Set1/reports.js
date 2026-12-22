// DAY 6 - SET 1
// RETAIL SALES REPORTING
// MONGODB 8.0

// SELECT DATABASE
const retailDB = db.getSiblingDB("RetailSalesDB");

// REMOVE OLD SAMPLE COLLECTION BEFORE INSERTING AGAIN
retailDB.orders.drop();

// INSERT 14 ORDER DOCUMENTS
retailDB.orders.insertMany([

    {
        orderId: 1001,
        customerId: 1,
        customerName: "Arun Kumar",
        city: "Chennai",
        orderDate: ISODate("2026-10-01"),
        items: [
            {
                product: "Laptop",
                category: "Electronics",
                quantity: 1,
                price: 50000
            },
            {
                product: "Mouse",
                category: "Electronics",
                quantity: 2,
                price: 800
            }
        ]
    },

    {
        orderId: 1002,
        customerId: 2,
        customerName: "Priya Sharma",
        city: "Bangalore",
        orderDate: ISODate("2026-10-05"),
        items: [
            {
                product: "Office Chair",
                category: "Furniture",
                quantity: 1,
                price: 7000
            }
        ]
    },

    {
        orderId: 1003,
        customerId: 1,
        customerName: "Arun Kumar",
        city: "Chennai",
        orderDate: ISODate("2026-10-15"),
        items: [
            {
                product: "Keyboard",
                category: "Electronics",
                quantity: 2,
                price: 1500
            },
            {
                product: "Notebook",
                category: "Stationery",
                quantity: 10,
                price: 100
            }
        ]
    },

    {
        orderId: 1004,
        customerId: 3,
        customerName: "Karthik Raj",
        city: "Chennai",
        orderDate: ISODate("2026-10-20"),
        items: [
            {
                product: "Laptop",
                category: "Electronics",
                quantity: 1,
                price: 50000
            }
        ]
    },

    {
        orderId: 1005,
        customerId: 4,
        customerName: "Divya S",
        city: "Mumbai",
        orderDate: ISODate("2026-11-01"),
        items: [
            {
                product: "Desk",
                category: "Furniture",
                quantity: 1,
                price: 10000
            },
            {
                product: "Mouse",
                category: "Electronics",
                quantity: 3,
                price: 800
            }
        ]
    },

    {
        orderId: 1006,
        customerId: 5,
        customerName: "Ravi Kumar",
        city: "Delhi",
        orderDate: ISODate("2026-11-05"),
        items: [
            {
                product: "Office Chair",
                category: "Furniture",
                quantity: 2,
                price: 7000
            }
        ]
    },

    {
        orderId: 1007,
        customerId: 2,
        customerName: "Priya Sharma",
        city: "Bangalore",
        orderDate: ISODate("2026-11-12"),
        items: [
            {
                product: "Laptop",
                category: "Electronics",
                quantity: 1,
                price: 50000
            }
        ]
    },

    {
        orderId: 1008,
        customerId: 6,
        customerName: "Meena Devi",
        city: "Bangalore",
        orderDate: ISODate("2026-11-18"),
        items: [
            {
                product: "Keyboard",
                category: "Electronics",
                quantity: 3,
                price: 1500
            }
        ]
    },

    {
        orderId: 1009,
        customerId: 1,
        customerName: "Arun Kumar",
        city: "Chennai",
        orderDate: ISODate("2026-12-01"),
        items: [
            {
                product: "Laptop",
                category: "Electronics",
                quantity: 1,
                price: 50000
            }
        ]
    },

    {
        orderId: 1010,
        customerId: 3,
        customerName: "Karthik Raj",
        city: "Chennai",
        orderDate: ISODate("2026-12-05"),
        items: [
            {
                product: "Desk",
                category: "Furniture",
                quantity: 2,
                price: 10000
            }
        ]
    },

    {
        orderId: 1011,
        customerId: 7,
        customerName: "Siva Raj",
        city: "Chennai",
        orderDate: ISODate("2026-12-10"),
        items: [
            {
                product: "Mouse",
                category: "Electronics",
                quantity: 5,
                price: 800
            }
        ]
    },

    {
        orderId: 1012,
        customerId: 8,
        customerName: "Anu Priya",
        city: "Hyderabad",
        orderDate: ISODate("2026-12-15"),
        items: [
            {
                product: "Notebook",
                category: "Stationery",
                quantity: 20,
                price: 100
            }
        ]
    },

    {
        orderId: 1013,
        customerId: 1,
        customerName: "Arun Kumar",
        city: "Chennai",
        orderDate: ISODate("2026-12-20"),
        items: [
            {
                product: "Laptop",
                category: "Electronics",
                quantity: 1,
                price: 50000
            },
            {
                product: "Mouse",
                category: "Electronics",
                quantity: 1,
                price: 800
            }
        ]
    },

    {
        orderId: 1014,
        customerId: 1,
        customerName: "Arun Kumar",
        city: "Chennai",
        orderDate: ISODate("2026-12-21"),
        items: [
            {
                product: "Office Chair",
                category: "Furniture",
                quantity: 2,
                price: 7000
            }
        ]
    }

]);

// PIPELINE 1: MONTH-WISE SALES

retailDB.orders.aggregate([

    {
        $match: {
            orderDate: {
                $gte: ISODate("2026-01-01"),
                $lt: ISODate("2027-01-01")
            }
        }
    },

    {
        $unwind: "$items"
    },

    {
        $group: {
            _id: {
                year: { $year: "$orderDate" },
                month: { $month: "$orderDate" }
            },

            monthlySales: {
                $sum: {
                    $multiply: [
                        "$items.quantity",
                        "$items.price"
                    ]
                }
            }
        }
    },

    {
        $sort: {
            "_id.year": 1,
            "_id.month": 1
        }
    }

]);

// PIPELINE 2: TOP FIVE PRODUCTS BY REVENUE

retailDB.orders.aggregate([

    {
        $match: {
            "items.0": { $exists: true }
        }
    },

    {
        $unwind: "$items"
    },

    {
        $group: {
            _id: "$items.product",

            revenue: {
                $sum: {
                    $multiply: [
                        "$items.quantity",
                        "$items.price"
                    ]
                }
            }
        }
    },

    {
        $sort: {
            revenue: -1
        }
    },

    {
        $limit: 5
    }

]);

// PIPELINE 3: AVERAGE BASKET VALUE PER CITY

retailDB.orders.aggregate([

    {
        $match: {
            "items.0": { $exists: true }
        }
    },

    {
        $unwind: "$items"
    },

    {
        $group: {
            _id: {
                orderId: "$orderId",
                city: "$city"
            },

            orderValue: {
                $sum: {
                    $multiply: [
                        "$items.quantity",
                        "$items.price"
                    ]
                }
            }
        }
    },

    {
        $group: {
            _id: "$_id.city",

            averageBasketValue: {
                $avg: "$orderValue"
            }
        }
    },

    {
        $sort: {
            _id: 1
        }
    }

]);

// VERIFY DOCUMENT COUNT
print("Total orders inserted:");
print(retailDB.orders.countDocuments({}));

print("Day 6 Set 1 MongoDB tasks completed.");