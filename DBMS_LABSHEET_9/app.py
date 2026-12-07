"""
Database Technologies Lab Sheet — 9 (MCA105P)
Student Record Management System (Flask + PyMongo + MongoDB + HTML/CSS)
Covers Q5 - Q12: Connect, Add, View, Search, Update, Delete, and Filter.
"""
import os
import re
from flask import Flask, flash, redirect, render_template, request, url_for
from pymongo import MongoClient
from pymongo.errors import PyMongoError

app = Flask(__name__)
app.secret_key = os.environ.get("FLASK_SECRET_KEY", "collegedb_student_mgmt_key")

MONGO_URI = os.environ.get("MONGO_URI", "mongodb://localhost:27017/")
client = MongoClient(MONGO_URI, serverSelectionTimeoutMS=2500)
db = client["CollegeDB"]
students_collection = db["students"]


def parse_student_id(raw_value):
    """Parse student_id as integer when numeric, otherwise return stripped string."""
    value = (raw_value or "").strip()
    if not value:
        return None
    try:
        return int(value)
    except ValueError:
        return value


def find_student_by_id(student_id):
    """Find a student by student_id, supporting int or string storage."""
    doc = students_collection.find_one({"student_id": student_id}, {"_id": 0})
    if doc is None and isinstance(student_id, int):
        doc = students_collection.find_one({"student_id": str(student_id)}, {"_id": 0})
    return doc


@app.route("/")
def home():
    """Q5 & Q12: Home page displaying MongoDB connection status and navigation."""
    try:
        client.admin.command("ping")
        count = students_collection.count_documents({})
        return render_template(
            "index.html",
            active_page="home",
            db_connected=True,
            status_message="Successfully connected to MongoDB database 'CollegeDB' (collection: 'students').",
            student_count=count,
        )
    except PyMongoError as exc:
        return render_template(
            "index.html",
            active_page="home",
            db_connected=False,
            status_message=f"Could not connect to MongoDB at {MONGO_URI}: {exc}",
            student_count=0,
        )


@app.route("/add", methods=["GET", "POST"])
def add_student():
    """Q3 & Q6: Display student registration form and insert into MongoDB."""
    if request.method == "POST":
        student_id = parse_student_id(request.form.get("student_id"))
        name = (request.form.get("name") or "").strip()
        gender = (request.form.get("gender") or "").strip()
        department = (request.form.get("department") or "").strip()

        try:
            age = int(request.form.get("age", ""))
            marks = float(request.form.get("marks", ""))
        except ValueError:
            flash("Please enter valid numeric values for Age and Marks.", "error")
            return render_template("add_student.html", active_page="add")

        if student_id is None or not name or not gender or not department:
            flash("All fields are required.", "error")
            return render_template("add_student.html", active_page="add")

        try:
            if find_student_by_id(student_id) is not None:
                flash(f"A student with Student ID {student_id} already exists.", "error")
                return render_template("add_student.html", active_page="add")

            students_collection.insert_one(
                {
                    "student_id": student_id,
                    "name": name,
                    "age": age,
                    "gender": gender,
                    "department": department,
                    "marks": marks,
                }
            )
            flash(f"Student '{name}' (ID: {student_id}) added successfully!", "success")
            return redirect(url_for("view_students"))
        except PyMongoError as exc:
            flash(f"Database error while adding student: {exc}", "error")

    return render_template("add_student.html", active_page="add")


@app.route("/view")
def view_students():
    """Q7: Retrieve all student documents from MongoDB and display in a table."""
    try:
        students = list(students_collection.find({}, {"_id": 0}).sort("student_id", 1))
    except PyMongoError as exc:
        students = []
        flash(f"Database error while fetching students: {exc}", "error")

    return render_template("view_students.html", active_page="view", students=students)


@app.route("/search", methods=["GET"])
def search_student():
    """Q8: Search for a student by Student ID and handle missing records."""
    raw_id = request.args.get("student_id")
    searched_id = parse_student_id(raw_id)
    student = None

    if searched_id is not None:
        try:
            student = find_student_by_id(searched_id)
        except PyMongoError as exc:
            flash(f"Database error while searching: {exc}", "error")

    return render_template(
        "search_student.html",
        active_page="search",
        searched_id=searched_id,
        student=student,
    )


@app.route("/update", methods=["GET", "POST"])
def update_student():
    """Q9: Update a student's Name, Age, Department, and Marks."""
    if request.method == "POST":
        student_id = parse_student_id(request.form.get("student_id"))
        name = (request.form.get("name") or "").strip()
        department = (request.form.get("department") or "").strip()

        try:
            age = int(request.form.get("age", ""))
            marks = float(request.form.get("marks", ""))
        except ValueError:
            flash("Please provide valid numeric values for Age and Marks.", "error")
            return redirect(url_for("update_student", student_id=student_id))

        try:
            existing = find_student_by_id(student_id)
            if existing is None:
                flash(f"No student found with Student ID {student_id}.", "error")
                return redirect(url_for("update_student"))

            students_collection.update_one(
                {"student_id": existing["student_id"]},
                {
                    "$set": {
                        "name": name,
                        "age": age,
                        "department": department,
                        "marks": marks,
                    }
                },
            )
            flash(f"Student ID {student_id} updated successfully!", "success")
            return redirect(url_for("update_student", student_id=student_id))
        except PyMongoError as exc:
            flash(f"Database error while updating student: {exc}", "error")

    lookup_id = parse_student_id(request.args.get("student_id"))
    student = None
    if lookup_id is not None:
        try:
            student = find_student_by_id(lookup_id)
        except PyMongoError as exc:
            flash(f"Database error while loading student: {exc}", "error")

    return render_template(
        "update_student.html",
        active_page="update",
        lookup_id=lookup_id,
        student=student,
    )


@app.route("/delete", methods=["GET", "POST"])
def delete_student():
    """Q10: Delete a student document by Student ID and display a status message."""
    if request.method == "POST":
        student_id = parse_student_id(request.form.get("student_id"))
        if student_id is None:
            flash("Please enter a valid Student ID.", "error")
            return render_template("delete_student.html", active_page="delete")

        try:
            existing = find_student_by_id(student_id)
            if existing is None:
                flash(f"No student found with Student ID {student_id}.", "error")
            else:
                students_collection.delete_one({"student_id": existing["student_id"]})
                flash(f"Student '{existing['name']}' (ID: {student_id}) deleted successfully.", "success")
        except PyMongoError as exc:
            flash(f"Database error while deleting student: {exc}", "error")

    return render_template("delete_student.html", active_page="delete")


@app.route("/filter")
def filter_students():
    """Q11: Execute MongoDB filter queries (a)-(d) and display results."""
    active_filter = request.args.get("filter")
    department = (request.args.get("department") or "").strip()
    students = None
    query_description = None
    mongo_query = None

    try:
        if active_filter == "department" and department:
            query = {"department": {"$regex": f"^{re.escape(department)}$", "$options": "i"}}
            students = list(students_collection.find(query, {"_id": 0}).sort("student_id", 1))
            query_description = f"(a) Students belonging to department '{department}'"
            mongo_query = f'db.students.find({{ department: "{department}" }})'

        elif active_filter == "marks_gt_75":
            query = {"marks": {"$gt": 75}}
            students = list(students_collection.find(query, {"_id": 0}).sort("marks", -1))
            query_description = "(b) Students having marks greater than 75"
            mongo_query = "db.students.find({ marks: { $gt: 75 } })"

        elif active_filter == "marks_50_80":
            query = {"marks": {"$gte": 50, "$lte": 80}}
            students = list(students_collection.find(query, {"_id": 0}).sort("marks", -1))
            query_description = "(c) Students having marks between 50 and 80"
            mongo_query = "db.students.find({ marks: { $gte: 50, $lte: 80 } })"

        elif active_filter == "age_gt_20":
            query = {"age": {"$gt": 20}}
            students = list(students_collection.find(query, {"_id": 0}).sort("age", 1))
            query_description = "(d) Students older than 20"
            mongo_query = "db.students.find({ age: { $gt: 20 } })"
    except PyMongoError as exc:
        flash(f"Database error while running filter query: {exc}", "error")

    return render_template(
        "filter_students.html",
        active_page="filter",
        active_filter=active_filter,
        department=department,
        students=students,
        query_description=query_description,
        mongo_query=mongo_query,
    )


if __name__ == "__main__":
    app.run(debug=True, port=5000)
