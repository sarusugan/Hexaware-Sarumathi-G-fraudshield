// DAY 9 - SET 2 - mongo_view.js
// Run in mongosh. Creates a read-only view of unresolved customer complaints.

use insuranceService

// Practice collection. This resets only the sample communications collection.
db.customer_communications.drop()

db.customer_communications.insertMany([
  {
    communicationId: 1,
    customerId: 1,
    channel: "Email",
    subject: "Claim status query",
    complaint: true,
    status: "Unresolved",
    message: "Customer is waiting for a claim update."
  },
  {
    communicationId: 2,
    customerId: 2,
    channel: "Phone",
    subject: "Premium receipt",
    complaint: false,
    status: "Resolved",
    message: "Receipt sent to customer."
  },
  {
    communicationId: 3,
    customerId: 3,
    channel: "Web",
    subject: "Policy renewal issue",
    complaint: true,
    status: "Unresolved",
    message: "Customer reports a renewal issue."
  },
  {
    communicationId: 4,
    customerId: 4,
    channel: "Email",
    subject: "Address update",
    complaint: true,
    status: "Resolved",
    message: "Address update completed."
  }
])

// Drop an existing view before recreating it.
db.unresolved_customer_complaints.drop()

db.createView(
  "unresolved_customer_complaints",
  "customer_communications",
  [
    {
      $match: {
        complaint: true,
        status: "Unresolved"
      }
    },
    {
      $project: {
        _id: 0,
        communicationId: 1,
        customerId: 1,
        channel: 1,
        subject: 1,
        status: 1,
        message: 1
      }
    }
  ]
)

// Query the view.
db.unresolved_customer_complaints.find().pretty()
