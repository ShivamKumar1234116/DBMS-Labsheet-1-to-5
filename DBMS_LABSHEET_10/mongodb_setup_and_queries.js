// ============================================================
// Database Technologies Lab Sheet — 10 (MCA105P)
// MongoDB Shell (mongosh) Setup & Queries (Q1, Q10, Q11)
// ============================================================

// Q1: Create / switch to HospitalDB
use HospitalDB;

// Insert 8 medicine documents into 'medicines' collection
db.medicines.insertMany([
    { medicine_id: 301, name: "Paracetamol", category: "Analgesic", price: 25, stock: 100, manufacturer: "ABC Pharma" },
    { medicine_id: 302, name: "Amoxicillin", category: "Antibiotic", price: 80, stock: 50, manufacturer: "MedLife Labs" },
    { medicine_id: 303, name: "Cetirizine", category: "Antihistamine", price: 35, stock: 75, manufacturer: "ABC Pharma" },
    { medicine_id: 304, name: "Omeprazole", category: "Antacid", price: 60, stock: 40, manufacturer: "HealWell Corp" },
    { medicine_id: 305, name: "Azithromycin", category: "Antibiotic", price: 120, stock: 25, manufacturer: "MedLife Labs" },
    { medicine_id: 306, name: "Ibuprofen", category: "Analgesic", price: 45, stock: 18, manufacturer: "SunCare Pharma" },
    { medicine_id: 307, name: "Metformin", category: "Antidiabetic", price: 90, stock: 60, manufacturer: "HealWell Corp" },
    { medicine_id: 308, name: "Atorvastatin", category: "Cardiac", price: 150, stock: 12, manufacturer: "SunCare Pharma" }
]);

// Verify inserted documents
db.medicines.find().pretty();

// ============================================================
// Part D — Q10: MongoDB Query Practice
// ============================================================

// (a) Display medicines belonging to a particular category (e.g., Antibiotic)
db.medicines.find({ category: "Antibiotic" });

// (b) Display medicines costing more than Rs. 50
db.medicines.find({ price: { $gt: 50 } });

// (c) Display medicines costing less than Rs. 100
db.medicines.find({ price: { $lt: 100 } });

// (d) Display medicines having stock less than 30
db.medicines.find({ stock: { $lt: 30 } });

// (e) Display medicines manufactured by a particular manufacturer (e.g., ABC Pharma)
db.medicines.find({ manufacturer: "ABC Pharma" });

// (f) Sort medicines according to price (1 = ascending, -1 = descending)
db.medicines.find().sort({ price: 1 });

// (g) Sort medicines according to stock (1 = ascending, -1 = descending)
db.medicines.find().sort({ stock: 1 });

// ============================================================
// Part E — Q11: Embedded Supplier Documents
// ============================================================
db.medicines.insertMany([
    {
        medicine_id: 309,
        name: "Insulin Glargine",
        category: "Antidiabetic",
        price: 450,
        stock: 15,
        manufacturer: "BioCare Ltd",
        supplier: { name: "Apex Medical Distributors", phone: "9876543210", city: "Dehradun" }
    },
    {
        medicine_id: 310,
        name: "Ciprofloxacin",
        category: "Antibiotic",
        price: 70,
        stock: 45,
        manufacturer: "ABC Pharma",
        supplier: { name: "Shivalik Pharma Supply", phone: "9812345678", city: "Haridwar" }
    },
    {
        medicine_id: 311,
        name: "Pantoprazole",
        category: "Antacid",
        price: 55,
        stock: 22,
        manufacturer: "HealWell Corp",
        supplier: { name: "Ganga Healthcare Traders", phone: "9988776655", city: "Roorkee" }
    }
]);

// Query medicines that contain embedded supplier information
db.medicines.find({ supplier: { $exists: true } }).pretty();

