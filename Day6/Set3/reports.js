use("TelecomDB");

db["usage-events"].drop();

db["usage-events"].insertMany([
 {eventId:1,subscriberId:101,sessionStart:ISODate("2026-12-20T08:05:00Z"),durationMinutes:12,dataUsedGB:0.5,cellTower:"CHN-001"},
 {eventId:2,subscriberId:102,sessionStart:ISODate("2026-12-20T08:20:00Z"),durationMinutes:20,dataUsedGB:1.2,cellTower:"CHN-001"},
 {eventId:3,subscriberId:103,sessionStart:ISODate("2026-12-20T08:45:00Z"),durationMinutes:35,dataUsedGB:2.0,cellTower:"BLR-002"},
 {eventId:4,subscriberId:104,sessionStart:ISODate("2026-12-20T09:10:00Z"),durationMinutes:8,dataUsedGB:0.3,cellTower:"BLR-002"},
 {eventId:5,subscriberId:105,sessionStart:ISODate("2026-12-20T09:25:00Z"),durationMinutes:50,dataUsedGB:3.5,cellTower:"MUM-003"},
 {eventId:6,subscriberId:106,sessionStart:ISODate("2026-12-20T09:40:00Z"),durationMinutes:15,dataUsedGB:0.8,cellTower:"CHN-001"},
 {eventId:7,subscriberId:107,sessionStart:ISODate("2026-12-20T10:05:00Z"),durationMinutes:25,dataUsedGB:1.7,cellTower:"HYD-004"},
 {eventId:8,subscriberId:108,sessionStart:ISODate("2026-12-20T10:30:00Z"),durationMinutes:10,dataUsedGB:0.4,cellTower:"MUM-003"},
 {eventId:9,subscriberId:109,sessionStart:ISODate("2026-12-20T10:45:00Z"),durationMinutes:60,dataUsedGB:4.0,cellTower:"HYD-004"},
 {eventId:10,subscriberId:101,sessionStart:ISODate("2026-12-20T11:05:00Z"),durationMinutes:18,dataUsedGB:0.9,cellTower:"CHN-001"},
 {eventId:11,subscriberId:103,sessionStart:ISODate("2026-12-20T11:25:00Z"),durationMinutes:40,dataUsedGB:2.4,cellTower:"BLR-002"},
 {eventId:12,subscriberId:105,sessionStart:ISODate("2026-12-20T11:50:00Z"),durationMinutes:30,dataUsedGB:1.8,cellTower:"MUM-003"}
]);

// Pipeline 1: Hourly usage
db["usage-events"].aggregate([
 {$group:{
   _id:{$dateToString:{format:"%Y-%m-%d %H:00",date:"$sessionStart"}},
   totalDataGB:{$sum:"$dataUsedGB"},
   totalSessions:{$sum:1}
 }},
 {$sort:{_id:1}}
]);

// Pipeline 2: Average session length
db["usage-events"].aggregate([
 {$group:{
   _id:null,
   averageSessionMinutes:{$avg:"$durationMinutes"},
   totalSessions:{$sum:1}
 }},
 {$project:{
   _id:0,
   averageSessionMinutes:{$round:["$averageSessionMinutes",2]},
   totalSessions:1
 }}
]);

// Pipeline 3: Busiest cell tower
db["usage-events"].aggregate([
 {$group:{
   _id:"$cellTower",
   eventCount:{$sum:1},
   totalDataGB:{$sum:"$dataUsedGB"}
 }},
 {$sort:{eventCount:-1,totalDataGB:-1}},
 {$limit:1}
]);