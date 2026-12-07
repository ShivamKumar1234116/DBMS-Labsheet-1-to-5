"""
Q2. Create MongoDB database 'CollegeDB' and collection 'students',
insert sample student documents, and verify them.
"""
from pymongo import MongoClient

MONGO_URI = "mongodb://localhost:27017/"

SAMPLE_STUDENTS = [
    {
        "student_id": 101,
        "name": "Amit Sharma",
        "age": 20,
        "gender": "Male",
        "department": "Computer Science",
        "marks": 85.5,
    },
    {
        "student_id": 102,
        "name": "Priya Verma",
        "age": 21,
        "gender": "Female",
        "department": "Pharmacy",
        "marks": 92.0,
    },
    {
        "student_id": 103,
        "name": "Rahul Mehta",
        "age": 19,
        "gender": "Male",
        "department": "Computer Science",
        "marks": 76.5,
    },
    {
        "student_id": 104,
        "name": "Neha Gupta",
        "age": 22,
        "gender": "Female",
        "department": "Commerce",
        "marks": 68.0,
    },
    {
        "student_id": 105,
        "name": "Arjun Singh",
        "age": 23,
        "gender": "Male",
        "department": "Mathematics",
        "marks": 54.0,
    },
    {
        "student_id": 106,
        "name": "Sneha Patel",
        "age": 21,
        "gender": "Female",
        "department": "Computer Science",
        "marks": 79.0,
    },
]


def main():
    client = MongoClient(MONGO_URI, serverSelectionTimeoutMS=3000)
    db = client["CollegeDB"]
    students = db["students"]

    inserted = 0
    for doc in SAMPLE_STUDENTS:
        result = students.update_one(
            {"student_id": doc["student_id"]},
            {"$setOnInsert": doc},
            upsert=True,
        )
        if result.upserted_id is not None:
            inserted += 1

    print(f"Seed complete. Newly inserted documents: {inserted}")
    print("\nCurrent documents in CollegeDB.students:")
    for student in students.find({}, {"_id": 0}).sort("student_id", 1):
        print(student)


if __name__ == "__main__":
    main()

