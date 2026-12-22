// DAY 7 - SET 2: BANK LOAN PORTFOLIO
// MongoDB 8.0 - run in MongoDB Compass Mongosh.
// Creates sample collections and runs three $lookup pipelines.

use("BankLoanDB");

db.customers.drop();
db.loans.drop();
db.repayments.drop();
db.branches.drop();

db.customers.insertMany([
  {_id:101,customerName:"Arun Kumar",city:"Chennai"},
  {_id:102,customerName:"Priya Sharma",city:"Bengaluru"},
  {_id:103,customerName:"Karthik Raj",city:"Chennai"},
  {_id:104,customerName:"Meena Devi",city:"Mumbai"},
  {_id:105,customerName:"Ravi Kumar",city:"Delhi"},
  {_id:106,customerName:"Nila Prakash",city:"Coimbatore"},
  {_id:107,customerName:"Suresh Babu",city:"Bengaluru"},
  {_id:108,customerName:"Divya S",city:"Mumbai"}
]);

db.branches.insertMany([
  {_id:1,branchName:"Chennai Main Branch",city:"Chennai"},
  {_id:2,branchName:"Bengaluru City Branch",city:"Bengaluru"},
  {_id:3,branchName:"Mumbai Central Branch",city:"Mumbai"},
  {_id:4,branchName:"Delhi North Branch",city:"Delhi"},
  {_id:5,branchName:"Coimbatore Branch",city:"Coimbatore"}
]);

db.loans.insertMany([
  {_id:2001,customerId:101,branchId:1,loanAmount:500000,status:"Active",loanDate:ISODate("2025-01-15")},
  {_id:2002,customerId:102,branchId:2,loanAmount:350000,status:"Active",loanDate:ISODate("2025-03-10")},
  {_id:2003,customerId:103,branchId:1,loanAmount:750000,status:"Active",loanDate:ISODate("2024-11-20")},
  {_id:2004,customerId:104,branchId:3,loanAmount:900000,status:"Active",loanDate:ISODate("2025-02-05")},
  {_id:2005,customerId:105,branchId:4,loanAmount:250000,status:"Active",loanDate:ISODate("2025-05-12")},
  {_id:2006,customerId:101,branchId:2,loanAmount:200000,status:"Active",loanDate:ISODate("2025-07-01")},
  {_id:2007,customerId:106,branchId:5,loanAmount:150000,status:"Active",loanDate:ISODate("2025-08-18")},
  {_id:2008,customerId:107,branchId:2,loanAmount:600000,status:"Active",loanDate:ISODate("2024-09-05")},
  {_id:2009,customerId:108,branchId:3,loanAmount:400000,status:"Active",loanDate:ISODate("2025-09-25")},
  {_id:2010,customerId:103,branchId:3,loanAmount:300000,status:"Active",loanDate:ISODate("2025-10-10")},
  {_id:2011,customerId:105,branchId:4,loanAmount:800000,status:"Defaulted",loanDate:ISODate("2024-06-15")},
  {_id:2012,customerId:102,branchId:1,loanAmount:180000,status:"Active",loanDate:ISODate("2026-01-05")}
]);

db.repayments.insertMany([
  {_id:1,loanId:2001,repaymentDate:ISODate("2026-10-05"),amountPaid:10500,method:"UPI"},
  {_id:2,loanId:2001,repaymentDate:ISODate("2026-11-05"),amountPaid:10500,method:"UPI"},
  {_id:3,loanId:2001,repaymentDate:ISODate("2026-12-05"),amountPaid:10500,method:"UPI"},
  {_id:4,loanId:2002,repaymentDate:ISODate("2026-10-10"),amountPaid:8900,method:"NEFT"},
  {_id:5,loanId:2002,repaymentDate:ISODate("2026-11-10"),amountPaid:8900,method:"NEFT"},
  {_id:6,loanId:2003,repaymentDate:ISODate("2026-09-20"),amountPaid:13200,method:"UPI"},
  {_id:7,loanId:2003,repaymentDate:ISODate("2026-10-20"),amountPaid:13200,method:"UPI"},
  {_id:8,loanId:2003,repaymentDate:ISODate("2026-11-20"),amountPaid:13200,method:"UPI"},
  {_id:9,loanId:2004,repaymentDate:ISODate("2026-08-05"),amountPaid:14800,method:"NEFT"},
  {_id:10,loanId:2004,repaymentDate:ISODate("2026-09-05"),amountPaid:14800,method:"NEFT"},
  {_id:11,loanId:2004,repaymentDate:ISODate("2026-10-05"),amountPaid:14800,method:"NEFT"},
  {_id:12,loanId:2005,repaymentDate:ISODate("2026-11-12"),amountPaid:8200,method:"UPI"},
  {_id:13,loanId:2006,repaymentDate:ISODate("2026-10-01"),amountPaid:6500,method:"UPI"},
  {_id:14,loanId:2006,repaymentDate:ISODate("2026-11-01"),amountPaid:6500,method:"UPI"},
  {_id:15,loanId:2007,repaymentDate:ISODate("2026-09-18"),amountPaid:7100,method:"Cash"},
  {_id:16,loanId:2007,repaymentDate:ISODate("2026-10-18"),amountPaid:7100,method:"Cash"},
  {_id:17,loanId:2008,repaymentDate:ISODate("2026-10-05"),amountPaid:12500,method:"NEFT"},
  {_id:18,loanId:2008,repaymentDate:ISODate("2026-11-05"),amountPaid:12500,method:"NEFT"},
  {_id:19,loanId:2009,repaymentDate:ISODate("2026-09-25"),amountPaid:10200,method:"UPI"},
  {_id:20,loanId:2009,repaymentDate:ISODate("2026-10-25"),amountPaid:10200,method:"UPI"},
  {_id:21,loanId:2010,repaymentDate:ISODate("2026-11-10"),amountPaid:9800,method:"UPI"},
  {_id:22,loanId:2011,repaymentDate:ISODate("2026-07-15"),amountPaid:12600,method:"NEFT"}
]);

// PIPELINE 1: loan documents enriched with customer details.
db.loans.aggregate([
  {$lookup:{from:"customers",localField:"customerId",foreignField:"_id",as:"customer"}},
  {$unwind:"$customer"},
  {$project:{loanId:"$_id",loanAmount:1,status:1,customerName:"$customer.customerName",customerCity:"$customer.city"}},
  {$sort:{loanId:1}}
]);

// PIPELINE 2: loan documents with customer and repayment history.
db.loans.aggregate([
  {$lookup:{from:"customers",localField:"customerId",foreignField:"_id",as:"customer"}},
  {$lookup:{from:"repayments",localField:"_id",foreignField:"loanId",as:"repayments"}},
  {$unwind:{path:"$customer",preserveNullAndEmptyArrays:true}},
  {$project:{loanId:"$_id",loanAmount:1,status:1,customerName:"$customer.customerName",repayments:1,repaymentCount:{$size:"$repayments"}}},
  {$sort:{loanId:1}}
]);

// PIPELINE 3: each loan with its LAST repayment only.
db.loans.aggregate([
  {$lookup:{
    from:"repayments",
    let:{currentLoanId:"$_id"},
    pipeline:[
      {$match:{$expr:{$eq:["$loanId","$$currentLoanId"]}}},
      {$sort:{repaymentDate:-1}},
      {$limit:1}
    ],
    as:"lastRepayment"
  }},
  {$unwind:{path:"$lastRepayment",preserveNullAndEmptyArrays:true}},
  {$project:{loanId:"$_id",customerId:1,loanAmount:1,status:1,lastRepaymentDate:"$lastRepayment.repaymentDate",lastRepaymentAmount:"$lastRepayment.amountPaid"}},
  {$sort:{loanId:1}}
]);
