// DAY 5 - SET 3 - TASK 5
// HOSPITAL CLINICAL NOTES - MONGODB

// 1. SELECT DATABASE
const hospitalDB = db.getSiblingDB("HospitalClinicalDB");

// 2. CREATE COLLECTION WITH JSON SCHEMA VALIDATION
if (!hospitalDB.getCollectionNames().includes("clinical_notes")) {

    hospitalDB.createCollection("clinical_notes", {

        validator: {
            $jsonSchema: {

                bsonType: "object",

                required: [
                    "noteId",
                    "patientId",
                    "visitId",
                    "diagnosis",
                    "noteDate",
                    "noteType"
                ],

                properties: {

                    noteId: {
                        bsonType: "int"
                    },

                    patientId: {
                        bsonType: "int"
                    },

                    visitId: {
                        bsonType: "int"
                    },

                    diagnosis: {
                        bsonType: "string"
                    },

                    noteDate: {
                        bsonType: "date"
                    },

                    noteType: {
                        bsonType: "string",
                        enum: ["Consultation", "FollowUp"]
                    },

                    symptoms: {
                        bsonType: "array",
                        items: {
                            bsonType: "string"
                        }
                    },

                    prescriptionDetails: {
                        bsonType: "string"
                    },

                    observations: {
                        bsonType: "object"
                    },

                    followUp: {
                        bsonType: "string"
                    }
                }
            }
        },

        validationLevel: "strict",
        validationAction: "error"
    });
}

// 3. INSERT DOCUMENTS WITH TWO DIFFERENT SHAPES

hospitalDB.clinical_notes.insertMany([

    // CONSULTATION DOCUMENT
    {
        noteId: NumberInt(1),
        patientId: NumberInt(1),
        visitId: NumberInt(1),

        diagnosis: "Hypertension",

        noteDate: ISODate("2026-12-02T09:00:00Z"),

        noteType: "Consultation",

        symptoms: [
            "Headache",
            "Dizziness"
        ],

        prescriptionDetails:
            "Monitor blood pressure and follow medical advice"
    },

    // CONSULTATION DOCUMENT
    {
        noteId: NumberInt(2),
        patientId: NumberInt(2),
        visitId: NumberInt(2),

        diagnosis: "Chest discomfort",

        noteDate: ISODate("2026-12-04T10:30:00Z"),

        noteType: "Consultation",

        symptoms: [
            "Mild chest discomfort"
        ],

        prescriptionDetails:
            "Follow-up advised"
    },

    // FOLLOW-UP DOCUMENT
    {
        noteId: NumberInt(3),
        patientId: NumberInt(3),
        visitId: NumberInt(3),

        diagnosis: "Knee pain",

        noteDate: ISODate("2026-11-10T08:45:00Z"),

        noteType: "FollowUp",

        observations: {
            painLevel: "Mild",
            mobility: "Improving"
        },

        followUp: "Continue physiotherapy"
    },

    // FOLLOW-UP DOCUMENT
    {
        noteId: NumberInt(4),
        patientId: NumberInt(4),
        visitId: NumberInt(4),

        diagnosis: "Back pain",

        noteDate: ISODate("2026-10-18T11:15:00Z"),

        noteType: "FollowUp",

        observations: {
            painLevel: "Moderate",
            mobility: "Needs review"
        },

        followUp: "Review after two weeks"
    },

    // CONSULTATION DOCUMENT
    {
        noteId: NumberInt(5),
        patientId: NumberInt(5),
        visitId: NumberInt(5),

        diagnosis: "Skin allergy",

        noteDate: ISODate("2026-12-12T12:00:00Z"),

        noteType: "Consultation",

        symptoms: [
            "Itching",
            "Redness"
        ],

        prescriptionDetails:
            "Topical medication as prescribed"
    }

]);

// 4. DISPLAY ALL CLINICAL NOTES
hospitalDB.clinical_notes.find().pretty();

// 5. QUERY NOTES BY DIAGNOSIS
hospitalDB.clinical_notes.find(
    {
        diagnosis: "Hypertension"
    }
).pretty();

// 6. QUERY DIAGNOSIS CONTAINING THE WORD PAIN
hospitalDB.clinical_notes.find(
    {
        diagnosis: {
            $regex: "pain",
            $options: "i"
        }
    }
).pretty();