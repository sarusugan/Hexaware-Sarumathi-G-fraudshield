
// PIPELINE 1: MONTH-WISE SALES
db.orders.aggregate([
    {
        $match: {
            orderDate: {
                $gte: ISODate("2026-01-01"),
                $lt: ISODate("2027-01-01")
            }
        }
    },
    { $unwind: "$items" },
    {
        $group: {
            _id: {
                year: { $year: "$orderDate" },
                month: { $month: "$orderDate" }
            },
            monthlySales: {
                $sum: {
                    $multiply: ["$items.quantity", "$items.price"]
                }
            }
        }
    },
    { $sort: { "_id.year": 1, "_id.month": 1 } }
]);

// PIPELINE 2: TOP 5 PRODUCTS BY REVENUE
db.orders.aggregate([
    { $match: { "items.0": { $exists: true } } },
    { $unwind: "$items" },
    {
        $group: {
            _id: "$items.product",
            revenue: {
                $sum: {
                    $multiply: ["$items.quantity", "$items.price"]
                }
            }
        }
    },
    { $sort: { revenue: -1 } },
    { $limit: 5 }
]);

// PIPELINE 3: AVERAGE BASKET VALUE PER CITY
db.orders.aggregate([
    { $match: { "items.0": { $exists: true } } },
    { $unwind: "$items" },
    {
        $group: {
            _id: {
                orderId: "$orderId",
                city: "$city"
            },
            orderValue: {
                $sum: {
                    $multiply: ["$items.quantity", "$items.price"]
                }
            }
        }
    },
    {
        $group: {
            _id: "$_id.city",
            averageBasketValue: { $avg: "$orderValue" }
        }
    },
    { $sort: { _id: 1 } }
]);

print("All three MongoDB aggregation pipelines completed");
