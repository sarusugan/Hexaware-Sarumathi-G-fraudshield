// DAY 5 - SET 2 - TASK 5
// BANK CUSTOMER ACTIVITY - MONGODB

// 1. SELECT DATABASE
use("BankActivityDB");

// 2. CREATE CAPPED COLLECTION
if (!db.getCollectionNames().includes("customer_activity")) {
    db.createCollection("customer_activity", {
        capped: true,
        size: 100000,
        max: 1000
    });
}

// 3. INSERT 20 ACTIVITY DOCUMENTS
db.customer_activity.insertMany([
    { customerId: 1, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-01T09:00:00Z") },
    { customerId: 2, activity: "Login", device: "Laptop", activityDate: new Date("2026-12-01T09:15:00Z") },
    { customerId: 1, activity: "Login", device: "Laptop", activityDate: new Date("2026-12-02T10:00:00Z") },
    { customerId: 3, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-02T11:00:00Z") },
    { customerId: 1, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-03T08:30:00Z") },
    { customerId: 4, activity: "Login", device: "Laptop", activityDate: new Date("2026-12-03T09:30:00Z") },
    { customerId: 1, activity: "Login", device: "Tablet", activityDate: new Date("2026-12-04T12:00:00Z") },
    { customerId: 5, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-04T13:00:00Z") },
    { customerId: 1, activity: "Login", device: "Laptop", activityDate: new Date("2026-12-05T14:00:00Z") },
    { customerId: 6, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-05T15:00:00Z") },
    { customerId: 1, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-06T08:00:00Z") },
    { customerId: 7, activity: "Login", device: "Laptop", activityDate: new Date("2026-12-06T09:00:00Z") },
    { customerId: 1, activity: "Login", device: "Tablet", activityDate: new Date("2026-12-07T10:00:00Z") },
    { customerId: 8, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-07T11:00:00Z") },
    { customerId: 1, activity: "Login", device: "Laptop", activityDate: new Date("2026-12-08T12:00:00Z") },
    { customerId: 9, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-08T13:00:00Z") },
    { customerId: 1, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-09T14:00:00Z") },
    { customerId: 10, activity: "Login", device: "Laptop", activityDate: new Date("2026-12-09T15:00:00Z") },
    { customerId: 1, activity: "Login", device: "Tablet", activityDate: new Date("2026-12-10T16:00:00Z") },
    { customerId: 2, activity: "Login", device: "Mobile", activityDate: new Date("2026-12-10T17:00:00Z") }
]);

// 4. DISPLAY ALL ACTIVITY
db.customer_activity.find();

// 5. DISPLAY CUSTOMER 1 ACTIVITY
db.customer_activity.find({
    customerId: 1,
    activity: "Login"
});

// 6. LAST FIVE LOGIN EVENTS OF CUSTOMER 1
db.customer_activity.find({
    customerId: 1,
    activity: "Login"
})
.sort({ activityDate: -1 })
.limit(5);

print("MongoDB Task 5 completed");