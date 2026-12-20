use("InsuranceDB");

db["claims-notes"].aggregate([
    {
        $match: {
            status: { $exists: true }
        }
    },
    {
        $group: {
            _id: "$status",
            totalClaims: { $sum: 1 },
            totalClaimAmount: { $sum: "$claimAmount" }
        }
    },
    {
        $sort: { totalClaims: -1 }
    }
]);
db["claims-notes"].aggregate([
    {
        $match: {
            settlementDate: { $exists: true, $ne: null },
            claimDate: { $exists: true, $ne: null }
        }
    },
    {
        $group: {
            _id: null,
            averageSettlementDays: {
                $avg: {
                    $divide: [
                        { $subtract: ["$settlementDate", "$claimDate"] },
                        86400000
                    ]
                }
            },
            settledClaimCount: { $sum: 1 }
        }
    },
    {
        $sort: { averageSettlementDays: -1 }
    }
]);
db["claims-notes"].aggregate([
    {
        $match: {
            damageCategory: { $exists: true, $ne: null }
        }
    },
    {
        $group: {
            _id: "$damageCategory",
            totalClaims: { $sum: 1 },
            totalClaimAmount: { $sum: "$claimAmount" }
        }
    },
    {
        $sort: {
            totalClaims: -1,
            totalClaimAmount: -1
        }
    },
    {
        $limit: 3
    }
]);
use("InsuranceDB");

db["claims-notes"].countDocuments();

db["claims-notes"].find();