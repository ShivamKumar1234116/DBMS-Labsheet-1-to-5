"""
Database Technologies Lab Sheet — 10 (MCA105P)
Hospital Medicine Management System (Flask + PyMongo + MongoDB + HTML/CSS)
Covers Q4 - Q13: Connect, Add, View, Search, Update Stock, Delete, Low Stock,
Embedded Supplier Documents, Query Practice, and Inventory Report.
"""
import os
import re
from flask import Flask, flash, redirect, render_template, request, url_for
from pymongo import MongoClient
from pymongo.errors import PyMongoError

app = Flask(__name__)
app.secret_key = os.environ.get("FLASK_SECRET_KEY", "hospitaldb_medicine_mgmt_key")

MONGO_URI = os.environ.get("MONGO_URI", "mongodb://localhost:27017/")
client = MongoClient(MONGO_URI, serverSelectionTimeoutMS=2500)
db = client["HospitalDB"]
medicines_collection = db["medicines"]


def parse_medicine_id(raw_value):
    """Parse medicine_id as int when numeric, otherwise return stripped string."""
    value = (raw_value or "").strip()
    if not value:
        return None
    try:
        return int(value)
    except ValueError:
        return value


def find_medicine_by_id(medicine_id):
    """Find a medicine by medicine_id, supporting int or string storage."""
    doc = medicines_collection.find_one({"medicine_id": medicine_id}, {"_id": 0})
    if doc is None and isinstance(medicine_id, int):
        doc = medicines_collection.find_one({"medicine_id": str(medicine_id)}, {"_id": 0})
    return doc


@app.route("/")
def home():
    """Q4 & Q13: Home page verifying MongoDB connection to HospitalDB.medicines."""
    try:
        client.admin.command("ping")
        count = medicines_collection.count_documents({})
        return render_template(
            "index.html",
            active_page="home",
            db_connected=True,
            status_message="Successfully connected to MongoDB database 'HospitalDB' (collection: 'medicines').",
            medicine_count=count,
        )
    except PyMongoError as exc:
        return render_template(
            "index.html",
            active_page="home",
            db_connected=False,
            status_message=f"Could not connect to MongoDB at {MONGO_URI}: {exc}",
            medicine_count=0,
        )


@app.route("/add", methods=["GET", "POST"])
def add_medicine():
    """Q2, Q5 & Q11: Medicine entry form and insertion (with optional embedded supplier)."""
    if request.method == "POST":
        medicine_id = parse_medicine_id(request.form.get("medicine_id"))
        name = (request.form.get("name") or "").strip()
        category = (request.form.get("category") or "").strip()
        manufacturer = (request.form.get("manufacturer") or "").strip()

        supplier_name = (request.form.get("supplier_name") or "").strip()
        supplier_phone = (request.form.get("supplier_phone") or "").strip()
        supplier_city = (request.form.get("supplier_city") or "").strip()

        try:
            price = float(request.form.get("price", ""))
            stock = int(request.form.get("stock", ""))
        except ValueError:
            flash("Please enter valid numeric values for Price and Stock.", "error")
            return render_template("add_medicine.html", active_page="add")

        if medicine_id is None or not name or not category or not manufacturer:
            flash("Medicine ID, Name, Category, Price, Stock, and Manufacturer are required.", "error")
            return render_template("add_medicine.html", active_page="add")

        if price < 0 or stock < 0:
            flash("Price and Stock cannot be negative.", "error")
            return render_template("add_medicine.html", active_page="add")

        try:
            if find_medicine_by_id(medicine_id) is not None:
                flash(f"A medicine with Medicine ID {medicine_id} already exists.", "error")
                return render_template("add_medicine.html", active_page="add")

            document = {
                "medicine_id": medicine_id,
                "name": name,
                "category": category,
                "price": price,
                "stock": stock,
                "manufacturer": manufacturer,
            }

            if supplier_name or supplier_phone or supplier_city:
                document["supplier"] = {
                    "name": supplier_name,
                    "phone": supplier_phone,
                    "city": supplier_city,
                }

            medicines_collection.insert_one(document)
            flash(f"Medicine '{name}' (ID: {medicine_id}) added successfully!", "success")
            return redirect(url_for("view_medicines"))
        except PyMongoError as exc:
            flash(f"Database error while adding medicine: {exc}", "error")

    return render_template("add_medicine.html", active_page="add")


@app.route("/view")
def view_medicines():
    """Q6 & Q11: Retrieve all medicine documents (including embedded supplier info)."""
    try:
        medicines = list(medicines_collection.find({}, {"_id": 0}).sort("medicine_id", 1))
    except PyMongoError as exc:
        medicines = []
        flash(f"Database error while fetching medicines: {exc}", "error")

    return render_template("view_medicines.html", active_page="view", medicines=medicines)


@app.route("/search")
def search_medicine():
    """Q7: Search by Medicine ID or Medicine Name and handle missing records."""
    search_query = (request.args.get("query") or "").strip()
    medicines = []

    if search_query:
        try:
            parsed_id = parse_medicine_id(search_query)
            conditions = [{"name": {"$regex": re.escape(search_query), "$options": "i"}}]
            if isinstance(parsed_id, int):
                conditions.append({"medicine_id": parsed_id})
                conditions.append({"medicine_id": str(parsed_id)})
            else:
                conditions.append({"medicine_id": search_query})

            medicines = list(
                medicines_collection.find({"$or": conditions}, {"_id": 0}).sort("medicine_id", 1)
            )
        except PyMongoError as exc:
            flash(f"Database error while searching: {exc}", "error")

    return render_template(
        "search_medicine.html",
        active_page="search",
        search_query=search_query,
        medicines=medicines,
    )


@app.route("/update", methods=["GET", "POST"])
def update_stock():
    """Q8: Update stock for a medicine by Medicine ID and display updated info."""
    prefill_id = (request.args.get("medicine_id") or "").strip()
    updated_medicine = None

    if request.method == "POST":
        medicine_id = parse_medicine_id(request.form.get("medicine_id"))
        prefill_id = str(medicine_id) if medicine_id is not None else ""

        try:
            new_stock = int(request.form.get("new_stock", ""))
        except ValueError:
            flash("Please enter a valid integer for New Stock.", "error")
            return render_template("update_stock.html", active_page="update", prefill_id=prefill_id)

        if new_stock < 0:
            flash("New Stock cannot be negative.", "error")
            return render_template("update_stock.html", active_page="update", prefill_id=prefill_id)

        try:
            existing = find_medicine_by_id(medicine_id)
            if existing is None:
                flash(f"No medicine found with Medicine ID {medicine_id}.", "error")
            else:
                medicines_collection.update_one(
                    {"medicine_id": existing["medicine_id"]},
                    {"$set": {"stock": new_stock}},
                )
                updated_medicine = find_medicine_by_id(existing["medicine_id"])
                flash(
                    f"Stock updated for '{updated_medicine['name']}' (ID: {medicine_id}) to {new_stock}.",
                    "success",
                )
        except PyMongoError as exc:
            flash(f"Database error while updating stock: {exc}", "error")

    return render_template(
        "update_stock.html",
        active_page="update",
        prefill_id=prefill_id,
        updated_medicine=updated_medicine,
    )


@app.route("/delete", methods=["GET", "POST"])
def delete_medicine():
    """Q9: Delete a medicine document by Medicine ID and verify removal."""
    if request.method == "POST":
        medicine_id = parse_medicine_id(request.form.get("medicine_id"))
        if medicine_id is None:
            flash("Please enter a valid Medicine ID.", "error")
            return render_template("delete_medicine.html", active_page="delete")

        try:
            existing = find_medicine_by_id(medicine_id)
            if existing is None:
                flash(f"No medicine found with Medicine ID {medicine_id}.", "error")
            else:
                medicines_collection.delete_one({"medicine_id": existing["medicine_id"]})
                still_exists = find_medicine_by_id(existing["medicine_id"]) is not None
                if not still_exists:
                    flash(
                        f"Medicine '{existing['name']}' (ID: {medicine_id}) deleted and verified removed from MongoDB.",
                        "success",
                    )
                else:
                    flash(f"Medicine ID {medicine_id} could not be removed.", "error")
        except PyMongoError as exc:
            flash(f"Database error while deleting medicine: {exc}", "error")

    return render_template("delete_medicine.html", active_page="delete")


@app.route("/low-stock")
def low_stock():
    """Q10d & Q13: Display medicines with stock less than 30."""
    try:
        medicines = list(
            medicines_collection.find({"stock": {"$lt": 30}}, {"_id": 0}).sort("stock", 1)
        )
    except PyMongoError as exc:
        medicines = []
        flash(f"Database error while fetching low stock medicines: {exc}", "error")

    return render_template("low_stock.html", active_page="low_stock", medicines=medicines)


@app.route("/report")
def inventory_report():
    """Q12: Display total medicines, total stock, low stock list, most expensive, and cheapest."""
    report = {
        "total_medicines": 0,
        "total_stock": 0,
        "low_stock_medicines": [],
        "most_expensive": None,
        "cheapest": None,
    }

    try:
        all_medicines = list(medicines_collection.find({}, {"_id": 0}))
        report["total_medicines"] = len(all_medicines)
        report["total_stock"] = sum(med.get("stock", 0) for med in all_medicines)
        report["low_stock_medicines"] = list(
            medicines_collection.find({"stock": {"$lt": 30}}, {"_id": 0}).sort("stock", 1)
        )
        report["most_expensive"] = medicines_collection.find_one(
            {}, {"_id": 0}, sort=[("price", -1)]
        )
        report["cheapest"] = medicines_collection.find_one(
            {}, {"_id": 0}, sort=[("price", 1)]
        )
    except PyMongoError as exc:
        flash(f"Database error while generating inventory report: {exc}", "error")

    return render_template("inventory_report.html", active_page="report", report=report)


@app.route("/queries")
def query_practice():
    """Q10 & Q11: Interactive MongoDB filter, sort, and embedded-document queries."""
    active_q = request.args.get("q")
    category = (request.args.get("category") or "").strip()
    manufacturer = (request.args.get("manufacturer") or "").strip()
    medicines = None
    query_description = None
    mongo_query = None

    try:
        if active_q == "category" and category:
            query = {"category": {"$regex": f"^{re.escape(category)}$", "$options": "i"}}
            medicines = list(medicines_collection.find(query, {"_id": 0}).sort("medicine_id", 1))
            query_description = f"(a) Medicines belonging to category '{category}'"
            mongo_query = f'db.medicines.find({{ category: "{category}" }})'

        elif active_q == "price_gt_50":
            medicines = list(
                medicines_collection.find({"price": {"$gt": 50}}, {"_id": 0}).sort("price", 1)
            )
            query_description = "(b) Medicines costing more than ₹50"
            mongo_query = "db.medicines.find({ price: { $gt: 50 } })"

        elif active_q == "price_lt_100":
            medicines = list(
                medicines_collection.find({"price": {"$lt": 100}}, {"_id": 0}).sort("price", 1)
            )
            query_description = "(c) Medicines costing less than ₹100"
            mongo_query = "db.medicines.find({ price: { $lt: 100 } })"

        elif active_q == "stock_lt_30":
            medicines = list(
                medicines_collection.find({"stock": {"$lt": 30}}, {"_id": 0}).sort("stock", 1)
            )
            query_description = "(d) Medicines having stock less than 30"
            mongo_query = "db.medicines.find({ stock: { $lt: 30 } })"

        elif active_q == "manufacturer" and manufacturer:
            query = {"manufacturer": {"$regex": f"^{re.escape(manufacturer)}$", "$options": "i"}}
            medicines = list(medicines_collection.find(query, {"_id": 0}).sort("medicine_id", 1))
            query_description = f"(e) Medicines manufactured by '{manufacturer}'"
            mongo_query = f'db.medicines.find({{ manufacturer: "{manufacturer}" }})'

        elif active_q == "sort_price":
            medicines = list(medicines_collection.find({}, {"_id": 0}).sort("price", 1))
            query_description = "(f) All medicines sorted by price (ascending)"
            mongo_query = "db.medicines.find().sort({ price: 1 })"

        elif active_q == "sort_stock":
            medicines = list(medicines_collection.find({}, {"_id": 0}).sort("stock", 1))
            query_description = "(g) All medicines sorted by stock (ascending)"
            mongo_query = "db.medicines.find().sort({ stock: 1 })"

        elif active_q == "with_supplier":
            medicines = list(
                medicines_collection.find({"supplier": {"$exists": True}}, {"_id": 0}).sort(
                    "medicine_id", 1
                )
            )
            query_description = "(Q11) Medicines containing embedded supplier information"
            mongo_query = "db.medicines.find({ supplier: { $exists: true } })"
    except PyMongoError as exc:
        flash(f"Database error while running query: {exc}", "error")

    return render_template(
        "queries.html",
        active_page="queries",
        active_q=active_q,
        category=category,
        manufacturer=manufacturer,
        medicines=medicines,
        query_description=query_description,
        mongo_query=mongo_query,
    )


if __name__ == "__main__":
    app.run(debug=True, port=5000)

