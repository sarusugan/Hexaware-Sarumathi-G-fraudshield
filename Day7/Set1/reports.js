use("LogisticsDB");

db.shipments.drop();
db.delivery_events.drop();
db.customers.drop();
db.carriers.drop();

db.customers.insertMany([
 {customer_id:101,customer_name:"Arun"},
 {customer_id:102,customer_name:"Priya"},
 {customer_id:103,customer_name:"Karthik"},
 {customer_id:104,customer_name:"Meena"}
]);

db.carriers.insertMany([
 {_id:1,carrier_name:"BlueDart"},
 {_id:2,carrier_name:"DTDC"},
 {_id:3,carrier_name:"Delhivery"}
]);

db.shipments.insertMany([
 {shipment_id:1001,customer_id:101,carrier_id:1,shipping_cost:500},
 {shipment_id:1002,customer_id:102,carrier_id:2,shipping_cost:750},
 {shipment_id:1003,customer_id:103,carrier_id:1,shipping_cost:900},
 {shipment_id:1004,customer_id:104,carrier_id:3,shipping_cost:600},
 {shipment_id:1005,customer_id:101,carrier_id:2,shipping_cost:450}
]);

db.delivery_events.insertMany([
 {event_id:1,shipment_id:1001,event_status:"Picked Up",delay_days:0},
 {event_id:2,shipment_id:1001,event_status:"Delivered",delay_days:3},
 {event_id:3,shipment_id:1002,event_status:"Delivered",delay_days:0},
 {event_id:4,shipment_id:1003,event_status:"Delivered",delay_days:4},
 {event_id:5,shipment_id:1004,event_status:"Delivered",delay_days:0},
 {event_id:6,shipment_id:1005,event_status:"Delivered",delay_days:4}
]);

// Pipeline 1: Shipments with delivery events
db.shipments.aggregate([
 {$lookup:{
   from:"delivery_events",
   localField:"shipment_id",
   foreignField:"shipment_id",
   as:"delivery_details"
 }}
]);

// Pipeline 2: Customers with their shipments
db.customers.aggregate([
 {$lookup:{
   from:"shipments",
   localField:"customer_id",
   foreignField:"customer_id",
   as:"shipment_details"
 }}
]);

// Pipeline 3: Carriers with delay statistics
db.carriers.aggregate([
 {$lookup:{
   from:"shipments",
   localField:"_id",
   foreignField:"carrier_id",
   as:"shipments"
 }},
 {$unwind:"$shipments"},
 {$lookup:{
   from:"delivery_events",
   localField:"shipments.shipment_id",
   foreignField:"shipment_id",
   as:"events"
 }},
 {$unwind:"$events"},
 {$group:{
   _id:"$carrier_name",
   average_delay:{$avg:"$events.delay_days"},
   total_shipments:{$addToSet:"$shipments.shipment_id"}
 }},
 {$project:{
   _id:0,
   carrier_name:"$_id",
   average_delay:1,
   total_shipments:{$size:"$total_shipments"}
 }}
]);