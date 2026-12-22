// DAY 6 - SET 2
// INSURANCE CLAIMS NOTES
// MONGODB 8.0

const insuranceDB = db.getSiblingDB("InsuranceDB");

// Remove old sample collection if it exists.
insuranceDB["claims-notes"].drop();

// 1. INSERT EIGHT CLAIM DOCUMENTS

insuranceDB["claims-notes"].insertMany([

    {
        claimId: 501,
        policyNumber: "POL-1001",
        claimDate: ISODate("2026-02-10"),
        settlementDate: ISODate("2026-02-18"),
        claimAmount: 2000,
        claimStatus: "Settled",
        damageCategory: "Medical",
        notes: "Medical expense claim approved."
    },

    {
        claimId: 502,
        policyNumber: "POL-1001",
        claimDate: ISODate("2026-03-05"),
        settlementDate: null,
        claimAmount: 3000,
        claimStatus: "Pending",
        damageCategory: "Medical",
        notes: "Documents are awaited."
    },

    {
        claimId: 503,
        policyNumber: "POL-1007",
        claimDate: ISODate("2026-04-12"),
        settlementDate: ISODate("2026-04-26"),
        claimAmount: 5000,
        claimStatus: "Settled",
        damageCategory: "Medical",
        notes: "Medical claim settled."
    },

    {
        claimId: 504,
        policyNumber: "POL-1006",
        claimDate: ISODate("2026-05-10"),
        settlementDate: ISODate("2026-05-22"),
        claimAmount: 9000,
        claimStatus: "Settled",
        damageCategory: "Life",
        notes: "Life insurance claim processed."
    },

    {
        claimId: 505,
        policyNumber: "POL-1006",
        claimDate: ISODate("2026-06-15"),
        settlementDate: null,
        claimAmount: 4000,
        claimStatus: "Pending",
        damageCategory: "Other",
        notes: "Additional verification required."
    },

    {
        claimId: 506,
        policyNumber: "POL-1003",
        claimDate: ISODate("2026-07-01"),
        settlementDate: ISODate("2026-07-11"),
        claimAmount: 6000,
        claimStatus: "Settled",
        damageCategory: "Accident",
        notes: "Vehicle accident claim approved."
    },

    {
        claimId: 507,
        policyNumber: "POL-1004",
        claimDate: ISODate("2026-08-20"),
        settlementDate: ISODate("2026-09-05"),
        claimAmount: 15000,
        claimStatus: "Settled",
        damageCategory: "Accident",
        notes: "Vehicle damage claim settled."
    },

    {
        claimId: 508,
        policyNumber: "POL-1012",
        claimDate: ISODate("2026-09-15"),
        settlementDate: null,
        claimAmount: 4000,
        claimStatus: "Under Review",
        damageCategory: "Other",
        notes: "Claim is under investigation."
    }

]);

// 2. PIPELINE 1: CLAIMS PER STATUS

insuranceDB["claims-notes"].aggregate([

    {
        $group: {
            _id: "$claimStatus",

            totalClaims: {
                $sum: 1
            },

            totalClaimAmount: {
                $sum: "$claimAmount"
            }
        }
    },

    {
        $sort: {
            _id: 1
        }
    }

]);

// 3. PIPELINE 2: AVERAGE SETTLEMENT TIME

insuranceDB["claims-notes"].aggregate([

    {
        $match: {
            settlementDate: {
                $ne: null
            }
        }
    },

    {
        $project: {
            settlementDays: {
                $dateDiff: {
                    startDate: "$claimDate",
                    endDate: "$settlementDate",
                    unit: "day"
                }
            }
        }
    },

    {
        $group: {
            _id: null,

            averageSettlementDays: {
                $avg: "$settlementDays"
            },

            settledClaimCount: {
                $sum: 1
            }
        }
    },

    {
        $project: {
            _id: 0,
            averageSettlementDays: {
                $round: ["$averageSettlementDays", 2]
            },
            settledClaimCount: 1
        }
    }

]);

// 4. PIPELINE 3: TOP THREE DAMAGE CATEGORIES

insuranceDB["claims-notes"].aggregate([

    {
        $group: {
            _id: "$damageCategory",

            totalClaims: {
                $sum: 1
            },

            totalClaimAmount: {
                $sum: "$claimAmount"
            }
        }
    },

    {
        $sort: {
            totalClaimAmount: -1
        }
    },

    {
        $limit: 3
    }

]);

// 5. VERIFY DOCUMENT COUNT

print("Total claim documents:");
print(insuranceDB["claims-notes"].countDocuments({}));

print("MongoDB Set 2 reports completed.");