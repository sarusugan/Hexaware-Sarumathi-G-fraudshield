use("BankLoanDB");

db.loans.drop();
db.customers.drop();
db.repayments.drop();

db.customers.insertMany([
 {_id:101,customer_name:"Arun Kumar"},
 {_id:102,customer_name:"Priya Sharma"},
 {_id:103,customer_name:"Karthik Raj"},
 {_id:104,customer_name:"Meena Devi"},
 {_id:105,customer_name:"Ravi Kumar"}
]);

db.loans.insertMany([
 {loan_id:1001,customer_id:101,branch_id:1,loan_amount:500000},
 {loan_id:1002,customer_id:101,branch_id:2,loan_amount:300000},
 {loan_id:1003,customer_id:102,branch_id:2,loan_amount:700000},
 {loan_id:1004,customer_id:103,branch_id:3,loan_amount:900000},
 {loan_id:1005,customer_id:104,branch_id:4,loan_amount:400000},
 {loan_id:1006,customer_id:105,branch_id:5,loan_amount:600000}
]);

db.repayments.insertMany([
 {repayment_id:1,loan_id:1001,payment_date:ISODate("2026-11-01"),amount:15000},
 {repayment_id:2,loan_id:1001,payment_date:ISODate("2026-12-01"),amount:15000},
 {repayment_id:3,loan_id:1002,payment_date:ISODate("2026-10-01"),amount:10000},
 {repayment_id:4,loan_id:1003,payment_date:ISODate("2026-12-05"),amount:20000},
 {repayment_id:5,loan_id:1004,payment_date:ISODate("2026-11-15"),amount:25000},
 {repayment_id:6,loan_id:1005,payment_date:ISODate("2026-12-10"),amount:12000}
]);

// Pipeline 1: Loans with customer details
db.loans.aggregate([
 {$lookup:{
   from:"customers",
   localField:"customer_id",
   foreignField:"_id",
   as:"customer_details"
 }}
]);

// Pipeline 2: Loans with repayment details
db.loans.aggregate([
 {$lookup:{
   from:"repayments",
   localField:"loan_id",
   foreignField:"loan_id",
   as:"repayment_details"
 }}
]);

// Pipeline 3: Last repayment for each loan
db.loans.aggregate([
 {$lookup:{
   from:"repayments",
   let:{currentLoan:"$loan_id"},
   pipeline:[
     {$match:{$expr:{$eq:["$loan_id","$$currentLoan"]}}},
     {$sort:{payment_date:-1}},
     {$limit:1}
   ],
   as:"last_repayment"
 }}
]);