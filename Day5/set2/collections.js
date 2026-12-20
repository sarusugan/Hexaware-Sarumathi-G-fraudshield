
// DAY 5 - SET 2 - TASK 5
// BANK CUSTOMER ACTIVITY - MONGODB

use("BankAccountsDB");

// 1. CREATE CAPPED COLLECTION
if (!db.getCollectionNames().includes("CustomerActivity")) {
    db.createCollection("CustomerActivity", {
        capped: true,
        size: 1048576,
        max: 100
    });
}

// 2. INSERT 20 CUSTOMER ACTIVITY DOCUMENTS
db.CustomerActivity.insertMany([
    { activityId: 1, customerId: "CUST001", activity: "Login", activityDate: new Date("2026-12-01T08:00:00Z") },
    { activityId: 2, customerId: "CUST002", activity: "Login", activityDate: new Date("2026-12-01T09:00:00Z") },
    { activityId: 3, customerId: "CUST003", activity: "Logout", activityDate: new Date("2026-12-01T10:00:00Z") },
    { activityId: 4, customerId: "CUST001", activity: "Login", activityDate: new Date("2026-12-02T08:00:00Z") },
    { activityId: 5, customerId: "CUST004", activity: "Login", activityDate: new Date("2026-12-02T09:00:00Z") },
    { activityId: 6, customerId: "CUST005", activity: "Transfer", activityDate: new Date("2026-12-02T10:00:00Z") },
    { activityId: 7, customerId: "CUST001", activity: "Login", activityDate: new Date("2026-12-03T08:00:00Z") },
    { activityId: 8, customerId: "CUST006", activity: "Login", activityDate: new Date("2026-12-03T09:00:00Z") },
    { activityId: 9, customerId: "CUST007", activity: "Logout", activityDate: new Date("2026-12-03T10:00:00Z") },
    { activityId: 10, customerId: "CUST001", activity: "Login", activityDate: new Date("2026-12-04T08:00:00Z") },
    { activityId: 11, customerId: "CUST008", activity: "Login", activityDate: new Date("2026-12-04T09:00:00Z") },
    { activityId: 12, customerId: "CUST009", activity: "Transfer", activityDate: new Date("2026-12-04T10:00:00Z") },
    { activityId: 13, customerId: "CUST001", activity: "Login", activityDate: new Date("2026-12-05T08:00:00Z") },
    { activityId: 14, customerId: "CUST002", activity: "Logout", activityDate: new Date("2026-12-05T09:00:00Z") },
    { activityId: 15, customerId: "CUST003", activity: "Login", activityDate: new Date("2026-12-05T10:00:00Z") },
    { activityId: 16, customerId: "CUST004", activity: "Transfer", activityDate: new Date("2026-12-06T08:00:00Z") },
    { activityId: 17, customerId: "CUST005", activity: "Login", activityDate: new Date("2026-12-06T09:00:00Z") },
    { activityId: 18, customerId: "CUST006", activity: "Logout", activityDate: new Date("2026-12-06T10:00:00Z") },
    { activityId: 19, customerId: "CUST007", activity: "Login", activityDate: new Date("2026-12-07T08:00:00Z") },
    { activityId: 20, customerId: "CUST008", activity: "Login", activityDate: new Date("2026-12-07T09:00:00Z") }
]);

// 3. DISPLAY ALL ACTIVITY DOCUMENTS
db.CustomerActivity.find();

// 4. COUNT DOCUMENTS
db.CustomerActivity.countDocuments();

// 5. LAST FIVE LOGIN EVENTS OF CUSTOMER CUST001
db.CustomerActivity.find({
    customerId: "CUST001",
    activity: "Login"
})
.sort({ activityDate: -1 })
.limit(5);
