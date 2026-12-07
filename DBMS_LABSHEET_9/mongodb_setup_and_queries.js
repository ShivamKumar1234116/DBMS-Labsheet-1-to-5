// ============================================================
// Database Technologies Lab Sheet — 9 (MCA105P)
// MongoDB Shell (mongosh) Setup & Queries (Q2 & Q11)
// ============================================================

// Q2: Switch to / create database CollegeDB
use CollegeDB;

// Insert 5+ student documents into 'students' collection
db.students.insertMany([
    { student_id: 101, name: "Amit Sharma", age: 20, gender: "Male", department: "Computer Science", marks: 85.5 },
    { student_id: 102, name: "Priya Verma", age: 21, gender: "Female", department: "Pharmacy", marks: 92.0 },
    { student_id: 103, name: "Rahul Mehta", age: 19, gender: "Male", department: "Computer Science", marks: 76.5 },
    { student_id: 104, name: "Neha Gupta", age: 22, gender: "Female", department: "Commerce", marks: 68.0 },
    { student_id: 105, name: "Arjun Singh", age: 23, gender: "Male", department: "Mathematics", marks: 54.0 },
    { student_id: 106, name: "Sneha Patel", age: 21, gender: "Female", department: "Computer Science", marks: 79.0 }
]);

// Verify inserted documents
db.students.find().pretty();

// ============================================================
// Part D — Q11: MongoDB Filtering Queries
// ============================================================

// (a) Students belonging to a particular department (e.g., Computer Science)
db.students.find({ department: "Computer Science" });

// (b) Students having marks greater than 75
db.students.find({ marks: { $gt: 75 } });

// (c) Students having marks between 50 and 80
db.students.find({ marks: { $gte: 50, $lte: 80 } });

// (d) Students older than 20
db.students.find({ age: { $gt: 20 } });

