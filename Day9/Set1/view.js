// Day 9 - Set 1 - mongo_view.js
// Run in mongosh. This creates a MongoDB view showing order counts by status.

use retailFulfilment

// Sample source collection. Clear only this practice collection before reseeding.
db.orders.drop()

db.orders.insertMany([
  { orderNumber: 1001, customerId: 1, status: "Pending", total: 320.00 },
  { orderNumber: 1002, customerId: 2, status: "Pending", total: 120.00 },
  { orderNumber: 1003, customerId: 3, status: "Shipped", total: 165.00 },
  { orderNumber: 1004, customerId: 1, status: "Delivered", total: 150.00 },
  { orderNumber: 1005, customerId: 2, status: "Delivered", total: 240.00 }
])

// Drop the view if it already exists so the script can be rerun.
db.order_status_counts.drop()

db.createView(
  "order_status_counts",
  "orders",
  [
    {
      $group: {
        _id: "$status",
        orderCount: { $sum: 1 },
        totalOrderValue: { $sum: "$total" }
      }
    },
    {
      $project: {
        _id: 0,
        status: "$_id",
        orderCount: 1,
        totalOrderValue: 1
      }
    },
    { $sort: { status: 1 } }
  ]
)

// Query the view.
db.order_status_counts.find().pretty()
