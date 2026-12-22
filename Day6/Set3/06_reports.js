// DAY 6 - SET 3: TELECOM USAGE AND BILLING
// Run in MongoDB Compass > Mongosh.
// Creates TelecomDB.usage-events and runs the three required pipelines.

use("TelecomDB");

db["usage-events"].drop();
db.createCollection("usage-events");

db["usage-events"].insertMany([
  {eventId:1, subscriberId:101, eventTime:ISODate("2026-12-01T08:05:00Z"), durationMinutes:12, dataUsedGB:0.50, cellTower:"CHN-001"},
  {eventId:2, subscriberId:102, eventTime:ISODate("2026-12-01T08:20:00Z"), durationMinutes:18, dataUsedGB:0.75, cellTower:"CHN-001"},
  {eventId:3, subscriberId:103, eventTime:ISODate("2026-12-01T09:10:00Z"), durationMinutes:25, dataUsedGB:1.20, cellTower:"BLR-002"},
  {eventId:4, subscriberId:104, eventTime:ISODate("2026-12-01T09:45:00Z"), durationMinutes:10, dataUsedGB:0.30, cellTower:"BLR-002"},
  {eventId:5, subscriberId:105, eventTime:ISODate("2026-12-01T10:15:00Z"), durationMinutes:35, dataUsedGB:2.10, cellTower:"MUM-003"},
  {eventId:6, subscriberId:106, eventTime:ISODate("2026-12-01T10:40:00Z"), durationMinutes:22, dataUsedGB:0.90, cellTower:"CHN-001"},
  {eventId:7, subscriberId:107, eventTime:ISODate("2026-12-01T11:05:00Z"), durationMinutes:40, dataUsedGB:1.80, cellTower:"HYD-004"},
  {eventId:8, subscriberId:108, eventTime:ISODate("2026-12-01T11:35:00Z"), durationMinutes:15, dataUsedGB:0.45, cellTower:"MUM-003"},
  {eventId:9, subscriberId:109, eventTime:ISODate("2026-12-01T12:10:00Z"), durationMinutes:45, dataUsedGB:2.50, cellTower:"HYD-004"},
  {eventId:10, subscriberId:101, eventTime:ISODate("2026-12-02T08:15:00Z"), durationMinutes:14, dataUsedGB:0.60, cellTower:"CHN-001"},
  {eventId:11, subscriberId:102, eventTime:ISODate("2026-12-02T09:25:00Z"), durationMinutes:20, dataUsedGB:0.80, cellTower:"CHN-002"},
  {eventId:12, subscriberId:105, eventTime:ISODate("2026-12-02T10:55:00Z"), durationMinutes:30, dataUsedGB:1.70, cellTower:"MUM-003"}
]);

// PIPELINE 1: HOURLY USAGE - total data and number of sessions per hour.
db["usage-events"].aggregate([
  {$group:{
    _id:{$dateToString:{format:"%Y-%m-%d %H:00", date:"$eventTime", timezone:"UTC"}},
    totalDataGB:{$sum:"$dataUsedGB"},
    sessionCount:{$sum:1}
  }},
  {$sort:{_id:1}}
]);

// PIPELINE 2: AVERAGE SESSION LENGTH.
db["usage-events"].aggregate([
  {$group:{
    _id:null,
    averageDurationMinutes:{$avg:"$durationMinutes"},
    totalSessions:{$sum:1}
  }},
  {$project:{_id:0, averageDurationMinutes:{$round:["$averageDurationMinutes",2]}, totalSessions:1}}
]);

// PIPELINE 3: BUSIEST CELL TOWER - ranked by event count, then total data.
db["usage-events"].aggregate([
  {$group:{
    _id:"$cellTower",
    eventCount:{$sum:1},
    totalDataGB:{$sum:"$dataUsedGB"}
  }},
  {$sort:{eventCount:-1,totalDataGB:-1}},
  {$limit:1}
]);
