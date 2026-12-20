

// HOSPITAL CLINICAL NOTES

use("HospitalDB");

// 1. CREATE CLINICAL NOTES COLLECTION
if (!db.getCollectionNames().includes("ClinicalNotes")) {
    db.createCollection("ClinicalNotes", {
        validator: {
            $jsonSchema: {
                bsonType: "object",
                required: ["patientId", "diagnosis"],
                properties: {
                    patientId: {
                        bsonType: "int"
                    },
                    diagnosis: {
                        bsonType: "string"
                    },
                    symptoms: {
                        bsonType: "array",
                        items: { bsonType: "string" }
                    },
                    treatment: {
                        bsonType: "string"
                    },
                    followUp: {
                        bsonType: "object"
                    },
                    doctorNotes: {
                        bsonType: "string"
                    }
                }
            }
        }
    });
}

// 2. INSERT DOCUMENTS WITH DIFFERENT STRUCTURES
db.ClinicalNotes.insertMany([
    {
        patientId: 1,
        diagnosis: "Hypertension",
        symptoms: ["Headache", "Dizziness"],
        treatment: "Blood pressure medication",
        doctorNotes: "Monitor blood pressure regularly"
    },
    {
        patientId: 2,
        diagnosis: "Migraine",
        symptoms: ["Severe headache", "Nausea"],
        followUp: {
            required: true,
            date: new Date("2027-01-05"),
            instructions: "Review symptoms"
        }
    },
    {
        patientId: 3,
        diagnosis: "Fracture",
        symptoms: ["Pain", "Swelling"],
        treatment: "Cast and rest"
    },
    {
        patientId: 4,
        diagnosis: "Fever",
        symptoms: ["High temperature"],
        treatment: "Medication and rest"
    },
    {
        patientId: 5,
        diagnosis: "Diabetes",
        symptoms: ["Fatigue", "Thirst"],
        followUp: {
            required: true,
            instructions: "Check blood sugar"
        }
    }
]);

// 3. DISPLAY ALL CLINICAL NOTES
db.ClinicalNotes.find();

// 4. QUERY BY DIAGNOSIS
db.ClinicalNotes.find({
    diagnosis: "Hypertension"
});

// 5. QUERY ALL PATIENTS WITH FEVER
db.ClinicalNotes.find({
    diagnosis: "Fever"
});

print("Hospital clinical notes task completed");
