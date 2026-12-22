// DAY 7 - SET 3: RETAIL RETURNS AND REFUNDS
// MongoDB 8.0 - run in MongoDB Compass Mongosh.
// The returns-feedback collection stores return reason and customer feedback.
// Related product, customer, refund and store data are in separate collections.

use("RetailReturnsDB");

db.customers.drop();
db.products.drop();
db.stores.drop();
db.refunds.drop();
db.returns_feedback.drop();

db.customers.insertMany([
  {_id:101,customerName:"Aarav Kumar",city:"Chennai"},
  {_id:102,customerName:"Priya Sharma",city:"Bengaluru"},
  {_id:103,customerName:"Karthik Raj",city:"Chennai"},
  {_id:104,customerName:"Meena Devi",city:"Mumbai"},
  {_id:105,customerName:"Ravi Kumar",city:"Delhi"},
  {_id:106,customerName:"Nila Prakash",city:"Coimbatore"},
  {_id:107,customerName:"Suresh Babu",city:"Bengaluru"},
  {_id:108,customerName:"Divya S",city:"Mumbai"}
]);

db.products.insertMany([
  {_id:1,productName:"Wireless Mouse",category:"Electronics"},
  {_id:2,productName:"Keyboard",category:"Electronics"},
  {_id:3,productName:"Office Chair",category:"Furniture"},
  {_id:4,productName:"Desk Lamp",category:"Home"},
  {_id:5,productName:"Water Bottle",category:"Accessories"},
  {_id:6,productName:"Headphones",category:"Electronics"},
  {_id:7,productName:"Backpack",category:"Accessories"},
  {_id:8,productName:"Notebook Set",category:"Stationery"}
]);

db.stores.insertMany([
  {_id:1,storeName:"Chennai Central Store",city:"Chennai",region:"South"},
  {_id:2,storeName:"Bengaluru Mall Store",city:"Bengaluru",region:"South"},
  {_id:3,storeName:"Mumbai City Store",city:"Mumbai",region:"West"},
  {_id:4,storeName:"Delhi Market Store",city:"Delhi",region:"North"},
  {_id:5,storeName:"Coimbatore Town Store",city:"Coimbatore",region:"South"}
]);

db.refunds.insertMany([
  {_id:501,returnId:1,refundDate:ISODate("2026-10-09"),refundAmount:1600,method:"UPI"},
  {_id:502,returnId:2,refundDate:ISODate("2026-10-10"),refundAmount:1500,method:"Card"},
  {_id:503,returnId:3,refundDate:ISODate("2026-10-11"),refundAmount:6000,method:"UPI"},
  {_id:504,returnId:4,refundDate:ISODate("2026-10-12"),refundAmount:2400,method:"Card"},
  {_id:505,returnId:5,refundDate:ISODate("2026-10-13"),refundAmount:1500,method:"UPI"},
  {_id:506,returnId:6,refundDate:ISODate("2026-10-14"),refundAmount:2500,method:"Card"},
  {_id:507,returnId:7,refundDate:ISODate("2026-10-15"),refundAmount:3600,method:"UPI"},
  {_id:508,returnId:8,refundDate:ISODate("2026-10-16"),refundAmount:1200,method:"Card"},
  {_id:509,returnId:9,refundDate:ISODate("2026-10-17"),refundAmount:1500,method:"UPI"},
  {_id:510,returnId:10,refundDate:ISODate("2026-10-18"),refundAmount:1600,method:"Card"},
  {_id:511,returnId:11,refundDate:ISODate("2026-10-19"),refundAmount:2500,method:"UPI"},
  {_id:512,returnId:12,refundDate:ISODate("2026-10-20"),refundAmount:6000,method:"Card"},
  {_id:513,returnId:13,refundDate:ISODate("2026-10-21"),refundAmount:2400,method:"UPI"},
  {_id:514,returnId:14,refundDate:ISODate("2026-10-22"),refundAmount:2500,method:"Card"},
  {_id:515,returnId:15,refundDate:ISODate("2026-10-23"),refundAmount:800,method:"UPI"}
]);

db.returns_feedback.insertMany([
  {_id:1,saleId:1001,customerId:101,productId:1,storeId:1,returnDate:ISODate("2026-10-08"),returnQuantity:2,reason:"Defective",feedback:"Device did not work."},
  {_id:2,saleId:1002,customerId:102,productId:2,storeId:2,returnDate:ISODate("2026-10-09"),returnQuantity:1,reason:"Wrong item",feedback:"Received a different model."},
  {_id:3,saleId:1003,customerId:103,productId:3,storeId:1,returnDate:ISODate("2026-10-10"),returnQuantity:1,reason:"Damaged",feedback:"Chair arrived damaged."},
  {_id:4,saleId:1004,customerId:104,productId:4,storeId:3,returnDate:ISODate("2026-10-11"),returnQuantity:2,reason:"Changed mind",feedback:"No longer required."},
  {_id:5,saleId:1005,customerId:105,productId:5,storeId:4,returnDate:ISODate("2026-10-12"),returnQuantity:3,reason:"Defective",feedback:"Bottle cap was broken."},
  {_id:6,saleId:1006,customerId:106,productId:6,storeId:5,returnDate:ISODate("2026-10-13"),returnQuantity:1,reason:"Damaged",feedback:"Sound issue."},
  {_id:7,saleId:1007,customerId:107,productId:7,storeId:2,returnDate:ISODate("2026-10-14"),returnQuantity:2,reason:"Wrong size",feedback:"Size did not fit."},
  {_id:8,saleId:1008,customerId:108,productId:8,storeId:3,returnDate:ISODate("2026-10-15"),returnQuantity:4,reason:"Damaged",feedback:"Pages were torn."},
  {_id:9,saleId:1009,customerId:101,productId:2,storeId:1,returnDate:ISODate("2026-10-16"),returnQuantity:1,reason:"Defective",feedback:"Keys were stuck."},
  {_id:10,saleId:1010,customerId:102,productId:1,storeId:2,returnDate:ISODate("2026-10-17"),returnQuantity:2,reason:"Wrong item",feedback:"Incorrect colour."},
  {_id:11,saleId:1011,customerId:103,productId:6,storeId:1,returnDate:ISODate("2026-10-18"),returnQuantity:1,reason:"Damaged",feedback:"One side stopped working."},
  {_id:12,saleId:1012,customerId:104,productId:3,storeId:3,returnDate:ISODate("2026-10-19"),returnQuantity:1,reason:"Changed mind",feedback:"Changed preference."},
  {_id:13,saleId:1013,customerId:105,productId:4,storeId:4,returnDate:ISODate("2026-10-20"),returnQuantity:2,reason:"Defective",feedback:"Lamp switch failed."},
  {_id:14,saleId:1014,customerId:106,productId:5,storeId:5,returnDate:ISODate("2026-10-21"),returnQuantity:5,reason:"Damaged",feedback:"Bottle leaked."},
  {_id:15,saleId:1015,customerId:107,productId:1,storeId:2,returnDate:ISODate("2026-10-22"),returnQuantity:1,reason:"Wrong item",feedback:"Wrong colour delivered."},
  {_id:16,saleId:1016,customerId:108,productId:7,storeId:3,returnDate:ISODate("2026-10-23"),returnQuantity:2,reason:"Defective",feedback:"Zip was broken."},
  {_id:17,saleId:1017,customerId:101,productId:8,storeId:1,returnDate:ISODate("2026-10-24"),returnQuantity:5,reason:"Damaged",feedback:"Notebook cover torn."},
  {_id:18,saleId:1018,customerId:102,productId:3,storeId:2,returnDate:ISODate("2026-10-25"),returnQuantity:1,reason:"Wrong size",feedback:"Chair did not fit desk."},
  {_id:19,saleId:1019,customerId:103,productId:4,storeId:1,returnDate:ISODate("2026-10-26"),returnQuantity:2,reason:"Defective",feedback:"Lamp flickered."},
  {_id:20,saleId:1020,customerId:104,productId:2,storeId:3,returnDate:ISODate("2026-10-27"),returnQuantity:1,reason:"Damaged",feedback:"Keyboard casing cracked."}
]);

// PIPELINE 1: returns-feedback with customer and product details.
db.returns_feedback.aggregate([
  {$lookup:{from:"customers",localField:"customerId",foreignField:"_id",as:"customer"}},
  {$lookup:{from:"products",localField:"productId",foreignField:"_id",as:"product"}},
  {$unwind:"$customer"},
  {$unwind:"$product"},
  {$project:{returnId:"$_id",returnDate:1,returnQuantity:1,reason:1,feedback:1,
    customerName:"$customer.customerName",productName:"$product.productName",category:"$product.category"}},
  {$sort:{returnId:1}}
]);

// PIPELINE 2: returns-feedback with matching refund information.
// preserveNullAndEmptyArrays keeps returns that have no refund document.
db.returns_feedback.aggregate([
  {$lookup:{from:"refunds",localField:"_id",foreignField:"returnId",as:"refund"}},
  {$unwind:{path:"$refund",preserveNullAndEmptyArrays:true}},
  {$project:{returnId:"$_id",saleId:1,reason:1,refundAmount:"$refund.refundAmount",
    refundDate:"$refund.refundDate",refundMethod:"$refund.method",
    refundStatus:{$cond:[{$ifNull:["$refund._id",false]},"Refunded","No refund"]}}},
  {$sort:{returnId:1}}
]);

// PIPELINE 3: return/feedback counts by store, enriched with store details.
db.returns_feedback.aggregate([
  {$group:{_id:"$storeId",returnCount:{$sum:1},unitsReturned:{$sum:"$returnQuantity"}}},
  {$lookup:{from:"stores",localField:"_id",foreignField:"_id",as:"store"}},
  {$unwind:"$store"},
  {$project:{_id:0,storeName:"$store.storeName",region:"$store.region",
    returnCount:1,unitsReturned:1}},
  {$sort:{returnCount:-1,storeName:1}}
]);
