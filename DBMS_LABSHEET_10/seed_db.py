"""
Q1 & Q11. Create MongoDB database 'HospitalDB' and collection 'medicines',
insert 8 base medicine documents (Q1) plus 3 medicine documents with embedded
supplier documents (Q11), and verify them.
"""
from pymongo import MongoClient

MONGO_URI = "mongodb://localhost:27017/"

BASE_MEDICINES = [
    {
        "medicine_id": 301,
        "name": "Paracetamol",
        "category": "Analgesic",
        "price": 25,
        "stock": 100,
        "manufacturer": "ABC Pharma",
    },
    {
        "medicine_id": 302,
        "name": "Amoxicillin",
        "category": "Antibiotic",
        "price": 80,
        "stock": 50,
        "manufacturer": "MedLife Labs",
    },
    {
        "medicine_id": 303,
        "name": "Cetirizine",
        "category": "Antihistamine",
        "price": 35,
        "stock": 75,
        "manufacturer": "ABC Pharma",
    },
    {
        "medicine_id": 304,
        "name": "Omeprazole",
        "category": "Antacid",
        "price": 60,
        "stock": 40,
        "manufacturer": "HealWell Corp",
    },
    {
        "medicine_id": 305,
        "name": "Azithromycin",
        "category": "Antibiotic",
        "price": 120,
        "stock": 25,
        "manufacturer": "MedLife Labs",
    },
    {
        "medicine_id": 306,
        "name": "Ibuprofen",
        "category": "Analgesic",
        "price": 45,
        "stock": 18,
        "manufacturer": "SunCare Pharma",
    },
    {
        "medicine_id": 307,
        "name": "Metformin",
        "category": "Antidiabetic",
        "price": 90,
        "stock": 60,
        "manufacturer": "HealWell Corp",
    },
    {
        "medicine_id": 308,
        "name": "Atorvastatin",
        "category": "Cardiac",
        "price": 150,
        "stock": 12,
        "manufacturer": "SunCare Pharma",
    },
]

# Q11: At least three medicines containing embedded supplier information
MEDICINES_WITH_SUPPLIER = [
    {
        "medicine_id": 309,
        "name": "Insulin Glargine",
        "category": "Antidiabetic",
        "price": 450,
        "stock": 15,
        "manufacturer": "BioCare Ltd",
        "supplier": {
            "name": "Apex Medical Distributors",
            "phone": "9876543210",
            "city": "Dehradun",
        },
    },
    {
        "medicine_id": 310,
        "name": "Ciprofloxacin",
        "category": "Antibiotic",
        "price": 70,
        "stock": 45,
        "manufacturer": "ABC Pharma",
        "supplier": {
            "name": "Shivalik Pharma Supply",
            "phone": "9812345678",
            "city": "Haridwar",
        },
    },
    {
        "medicine_id": 311,
        "name": "Pantoprazole",
        "category": "Antacid",
        "price": 55,
        "stock": 22,
        "manufacturer": "HealWell Corp",
        "supplier": {
            "name": "Ganga Healthcare Traders",
            "phone": "9988776655",
            "city": "Roorkee",
        },
    },
]


def main():
    client = MongoClient(MONGO_URI, serverSelectionTimeoutMS=3000)
    db = client["HospitalDB"]
    medicines = db["medicines"]

    inserted = 0
    for doc in BASE_MEDICINES + MEDICINES_WITH_SUPPLIER:
        result = medicines.update_one(
            {"medicine_id": doc["medicine_id"]},
            {"$setOnInsert": doc},
            upsert=True,
        )
        if result.upserted_id is not None:
            inserted += 1

    print(f"Seed complete. Newly inserted documents: {inserted}")
    print("\nCurrent documents in HospitalDB.medicines:")
    for med in medicines.find({}, {"_id": 0}).sort("medicine_id", 1):
        print(med)


if __name__ == "__main__":
    main()

