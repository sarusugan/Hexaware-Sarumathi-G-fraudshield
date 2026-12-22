// DAY 7 - SET 1: LOGISTICS SHIPMENT ANALYSIS
// MongoDB 8.0 - run in MongoDB Compass Mongosh.
// Creates sample collections and runs three $lookup pipelines.

use("LogisticsDB");

db.shipments.drop();
db.delivery_events.drop();
db.customers.drop();
db.carriers.drop();

db.customers.insertMany([
  {_id:101,customerName:"Aarav Traders",city:"Chennai"},
  {_id:102,customerName:"Bright Retail",city:"Bengaluru"},
  {_id:103,customerName:"Crown Stores",city:"Mumbai"},
  {_id:104,customerName:"Delta Supplies",city:"Delhi"},
  {_id:105,customerName:"Evergreen Mart",city:"Hyderabad"}
]);

db.carriers.insertMany([
  {_id:1,carrierName:"SwiftLine Logistics",serviceType:"Express"},
  {_id:2,carrierName:"BlueDart Connect",serviceType:"Standard"},
  {_id:3,carrierName:"MetroCargo",serviceType:"Economy"}
]);

db.shipments.insertMany([
  {_id:1001,trackingNumber:"TRK1001",customerId:101,carrierId:1,originHub:"Chennai Central Hub",destinationHub:"Bengaluru Hub",shipDate:ISODate("2026-11-01"),expectedDeliveryDate:ISODate("2026-11-04"),actualDeliveryDate:ISODate("2026-11-04"),shippingCost:450,status:"Delivered"},
  {_id:1002,trackingNumber:"TRK1002",customerId:102,carrierId:2,originHub:"Bengaluru Hub",destinationHub:"Chennai Central Hub",shipDate:ISODate("2026-11-02"),expectedDeliveryDate:ISODate("2026-11-05"),actualDeliveryDate:ISODate("2026-11-09"),shippingCost:520,status:"Delivered"},
  {_id:1003,trackingNumber:"TRK1003",customerId:103,carrierId:1,originHub:"Mumbai West Hub",destinationHub:"Chennai Central Hub",shipDate:ISODate("2026-11-03"),expectedDeliveryDate:ISODate("2026-11-06"),actualDeliveryDate:ISODate("2026-11-10"),shippingCost:780,status:"Delivered"},
  {_id:1004,trackingNumber:"TRK1004",customerId:104,carrierId:3,originHub:"Chennai Central Hub",destinationHub:"Mumbai West Hub",shipDate:ISODate("2026-11-04"),expectedDeliveryDate:ISODate("2026-11-08"),actualDeliveryDate:ISODate("2026-11-08"),shippingCost:390,status:"Delivered"},
  {_id:1005,trackingNumber:"TRK1005",customerId:101,carrierId:2,originHub:"Bengaluru Hub",destinationHub:"Mumbai West Hub",shipDate:ISODate("2026-11-05"),expectedDeliveryDate:ISODate("2026-11-09"),actualDeliveryDate:ISODate("2026-11-12"),shippingCost:610,status:"Delivered"},
  {_id:1006,trackingNumber:"TRK1006",customerId:105,carrierId:1,originHub:"Mumbai West Hub",destinationHub:"Bengaluru Hub",shipDate:ISODate("2026-11-06"),expectedDeliveryDate:ISODate("2026-11-10"),actualDeliveryDate:ISODate("2026-11-10"),shippingCost:850,status:"Delivered"},
  {_id:1007,trackingNumber:"TRK1007",customerId:102,carrierId:3,originHub:"Chennai Central Hub",destinationHub:"Bengaluru Hub",shipDate:ISODate("2026-11-07"),expectedDeliveryDate:ISODate("2026-11-11"),actualDeliveryDate:ISODate("2026-11-15"),shippingCost:430,status:"Delivered"},
  {_id:1008,trackingNumber:"TRK1008",customerId:103,carrierId:2,originHub:"Bengaluru Hub",destinationHub:"Chennai Central Hub",shipDate:ISODate("2026-11-08"),expectedDeliveryDate:ISODate("2026-11-12"),actualDeliveryDate:null,shippingCost:560,status:"In Transit"},
  {_id:1009,trackingNumber:"TRK1009",customerId:104,carrierId:1,originHub:"Mumbai West Hub",destinationHub:"Chennai Central Hub",shipDate:ISODate("2026-11-09"),expectedDeliveryDate:ISODate("2026-11-13"),actualDeliveryDate:ISODate("2026-11-13"),shippingCost:920,status:"Delivered"},
  {_id:1010,trackingNumber:"TRK1010",customerId:105,carrierId:3,originHub:"Chennai Central Hub",destinationHub:"Mumbai West Hub",shipDate:ISODate("2026-11-10"),expectedDeliveryDate:ISODate("2026-11-14"),actualDeliveryDate:ISODate("2026-11-18"),shippingCost:410,status:"Delivered"},
  {_id:1011,trackingNumber:"TRK1011",customerId:101,carrierId:1,originHub:"Bengaluru Hub",destinationHub:"Chennai Central Hub",shipDate:ISODate("2026-11-11"),expectedDeliveryDate:ISODate("2026-11-15"),actualDeliveryDate:ISODate("2026-11-15"),shippingCost:700,status:"Delivered"},
  {_id:1012,trackingNumber:"TRK1012",customerId:102,carrierId:2,originHub:"Mumbai West Hub",destinationHub:"Bengaluru Hub",shipDate:ISODate("2026-11-12"),expectedDeliveryDate:ISODate("2026-11-16"),actualDeliveryDate:ISODate("2026-11-20"),shippingCost:640,status:"Delivered"},
  {_id:1013,trackingNumber:"TRK1013",customerId:103,carrierId:3,originHub:"Chennai Central Hub",destinationHub:"Bengaluru Hub",shipDate:ISODate("2026-11-13"),expectedDeliveryDate:ISODate("2026-11-17"),actualDeliveryDate:ISODate("2026-11-17"),shippingCost:480,status:"Delivered"},
  {_id:1014,trackingNumber:"TRK1014",customerId:104,carrierId:2,originHub:"Bengaluru Hub",destinationHub:"Mumbai West Hub",shipDate:ISODate("2026-11-14"),expectedDeliveryDate:ISODate("2026-11-18"),actualDeliveryDate:ISODate("2026-11-18"),shippingCost:590,status:"Delivered"},
  {_id:1015,trackingNumber:"TRK1015",customerId:105,carrierId:1,originHub:"Mumbai West Hub",destinationHub:"Chennai Central Hub",shipDate:ISODate("2026-11-15"),expectedDeliveryDate:ISODate("2026-11-19"),actualDeliveryDate:ISODate("2026-11-24"),shippingCost:990,status:"Delivered"}
]);

db.delivery_events.insertMany([
  {_id:1,shipmentId:1001,eventDateTime:ISODate("2026-11-01T08:00:00Z"),eventType:"Picked Up",eventLocation:"Chennai Central Hub"},
  {_id:2,shipmentId:1001,eventDateTime:ISODate("2026-11-04T16:00:00Z"),eventType:"Delivered",eventLocation:"Bengaluru Hub"},
  {_id:3,shipmentId:1002,eventDateTime:ISODate("2026-11-02T09:00:00Z"),eventType:"Picked Up",eventLocation:"Bengaluru Hub"},
  {_id:4,shipmentId:1002,eventDateTime:ISODate("2026-11-09T14:00:00Z"),eventType:"Delivered",eventLocation:"Chennai Central Hub"},
  {_id:5,shipmentId:1003,eventDateTime:ISODate("2026-11-03T10:00:00Z"),eventType:"Picked Up",eventLocation:"Mumbai West Hub"},
  {_id:6,shipmentId:1003,eventDateTime:ISODate("2026-11-10T12:00:00Z"),eventType:"Delivered",eventLocation:"Chennai Central Hub"},
  {_id:7,shipmentId:1004,eventDateTime:ISODate("2026-11-04T11:00:00Z"),eventType:"Picked Up",eventLocation:"Chennai Central Hub"},
  {_id:8,shipmentId:1004,eventDateTime:ISODate("2026-11-08T13:00:00Z"),eventType:"Delivered",eventLocation:"Mumbai West Hub"},
  {_id:9,shipmentId:1005,eventDateTime:ISODate("2026-11-05T08:30:00Z"),eventType:"Picked Up",eventLocation:"Bengaluru Hub"},
  {_id:10,shipmentId:1005,eventDateTime:ISODate("2026-11-12T15:00:00Z"),eventType:"Delivered",eventLocation:"Mumbai West Hub"},
  {_id:11,shipmentId:1006,eventDateTime:ISODate("2026-11-06T09:30:00Z"),eventType:"Picked Up",eventLocation:"Mumbai West Hub"},
  {_id:12,shipmentId:1006,eventDateTime:ISODate("2026-11-10T17:00:00Z"),eventType:"Delivered",eventLocation:"Bengaluru Hub"},
  {_id:13,shipmentId:1007,eventDateTime:ISODate("2026-11-07T10:00:00Z"),eventType:"Picked Up",eventLocation:"Chennai Central Hub"},
  {_id:14,shipmentId:1007,eventDateTime:ISODate("2026-11-15T16:00:00Z"),eventType:"Delivered",eventLocation:"Bengaluru Hub"},
  {_id:15,shipmentId:1008,eventDateTime:ISODate("2026-11-08T11:00:00Z"),eventType:"Picked Up",eventLocation:"Bengaluru Hub"},
  {_id:16,shipmentId:1008,eventDateTime:ISODate("2026-11-12T10:00:00Z"),eventType:"In Transit",eventLocation:"Chennai Central Hub"},
  {_id:17,shipmentId:1009,eventDateTime:ISODate("2026-11-09T08:00:00Z"),eventType:"Picked Up",eventLocation:"Mumbai West Hub"},
  {_id:18,shipmentId:1009,eventDateTime:ISODate("2026-11-13T14:00:00Z"),eventType:"Delivered",eventLocation:"Chennai Central Hub"},
  {_id:19,shipmentId:1010,eventDateTime:ISODate("2026-11-10T09:00:00Z"),eventType:"Picked Up",eventLocation:"Chennai Central Hub"},
  {_id:20,shipmentId:1010,eventDateTime:ISODate("2026-11-18T16:00:00Z"),eventType:"Delivered",eventLocation:"Mumbai West Hub"},
  {_id:21,shipmentId:1011,eventDateTime:ISODate("2026-11-11T08:00:00Z"),eventType:"Picked Up",eventLocation:"Bengaluru Hub"},
  {_id:22,shipmentId:1011,eventDateTime:ISODate("2026-11-15T15:00:00Z"),eventType:"Delivered",eventLocation:"Chennai Central Hub"},
  {_id:23,shipmentId:1012,eventDateTime:ISODate("2026-11-12T09:00:00Z"),eventType:"Picked Up",eventLocation:"Mumbai West Hub"},
  {_id:24,shipmentId:1012,eventDateTime:ISODate("2026-11-20T15:00:00Z"),eventType:"Delivered",eventLocation:"Bengaluru Hub"},
  {_id:25,shipmentId:1013,eventDateTime:ISODate("2026-11-13T10:00:00Z"),eventType:"Picked Up",eventLocation:"Chennai Central Hub"},
  {_id:26,shipmentId:1013,eventDateTime:ISODate("2026-11-17T13:00:00Z"),eventType:"Delivered",eventLocation:"Bengaluru Hub"},
  {_id:27,shipmentId:1014,eventDateTime:ISODate("2026-11-14T09:00:00Z"),eventType:"Picked Up",eventLocation:"Bengaluru Hub"},
  {_id:28,shipmentId:1014,eventDateTime:ISODate("2026-11-18T16:00:00Z"),eventType:"Delivered",eventLocation:"Mumbai West Hub"},
  {_id:29,shipmentId:1015,eventDateTime:ISODate("2026-11-15T08:00:00Z"),eventType:"Picked Up",eventLocation:"Mumbai West Hub"},
  {_id:30,shipmentId:1015,eventDateTime:ISODate("2026-11-24T17:00:00Z"),eventType:"Delivered",eventLocation:"Chennai Central Hub"}
]);

// PIPELINE 1: shipments with delivery events
db.shipments.aggregate([
  {$lookup:{from:"delivery_events",localField:"_id",foreignField:"shipmentId",as:"deliveryEvents"}},
  {$project:{trackingNumber:1,status:1,deliveryEvents:1}},
  {$sort:{_id:1}}
]);

// PIPELINE 2: customers with their shipments
db.customers.aggregate([
  {$lookup:{from:"shipments",localField:"_id",foreignField:"customerId",as:"shipments"}},
  {$project:{customerName:1,city:1,shipmentCount:{$size:"$shipments"},shipments:1}},
  {$sort:{customerName:1}}
]);

// PIPELINE 3: carriers with delivery-delay statistics
db.carriers.aggregate([
  {$lookup:{from:"shipments",localField:"_id",foreignField:"carrierId",as:"shipments"}},
  {$unwind:"$shipments"},
  {$match:{"shipments.actualDeliveryDate":{$ne:null}}},
  {$addFields:{delayDays:{$dateDiff:{startDate:"$shipments.expectedDeliveryDate",endDate:"$shipments.actualDeliveryDate",unit:"day"}}}},
  {$group:{_id:"$_id",carrierName:{$first:"$carrierName"},shipmentCount:{$sum:1},averageDelayDays:{$avg:"$delayDays"},totalDelayDays:{$sum:"$delayDays"}}},
  {$project:{_id:0,carrierName:1,shipmentCount:1,averageDelayDays:{$round:["$averageDelayDays",2]},totalDelayDays:1}},
  {$sort:{averageDelayDays:-1}}
]);
