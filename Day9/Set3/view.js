// DAY 9 - SET 3 - mongo_view.js
// Run in mongosh. Creates a view showing unread notification count per subscriber.

use telecomNotifications

// This resets only the practice notification collection.
db.notification_log.drop()

db.notification_log.insertMany([
  { notificationId: 1, subscriberId: 1, message: "Low balance alert", isRead: false, createdAt: new Date() },
  { notificationId: 2, subscriberId: 1, message: "Recharge successful", isRead: true, createdAt: new Date() },
  { notificationId: 3, subscriberId: 3, message: "Low balance alert", isRead: false, createdAt: new Date() },
  { notificationId: 4, subscriberId: 5, message: "Low balance alert", isRead: false, createdAt: new Date() },
  { notificationId: 5, subscriberId: 5, message: "Plan reminder", isRead: false, createdAt: new Date() },
  { notificationId: 6, subscriberId: 2, message: "Recharge successful", isRead: true, createdAt: new Date() }
])

db.unread_notification_counts.drop()

db.createView(
  "unread_notification_counts",
  "notification_log",
  [
    { $match: { isRead: false } },
    {
      $group: {
        _id: "$subscriberId",
        unreadCount: { $sum: 1 }
      }
    },
    {
      $project: {
        _id: 0,
        subscriberId: "$_id",
        unreadCount: 1
      }
    },
    { $sort: { subscriberId: 1 } }
  ]
)

db.unread_notification_counts.find().pretty()
