# Database Technologies Lab Sheet — 10 (MCA105P)
## Hospital Medicine Management System (MongoDB + Python Flask + HTML/CSS)

### Project Structure
```text
DBMS_LABSHEET_10/
├── app.py                          # Flask backend (Q4 - Q13)
├── seed_db.py                      # Seeds 8 base medicines (Q1) + 3 with embedded supplier (Q11)
├── mongodb_setup_and_queries.js    # MongoDB Shell queries (Q1, Q10, Q11)
├── requirements.txt                # Flask & PyMongo dependencies
├── static/
│   └── style.css                   # Application stylesheet (Q3)
└── templates/
    ├── base.html                   # Shared layout & navigation bar
    ├── index.html                  # Home page + MongoDB connection verification (Q4, Q13)
    ├── add_medicine.html           # Medicine + optional supplier entry form (Q2, Q5, Q11)
    ├── view_medicines.html         # View all medicines + embedded supplier info (Q6, Q11)
    ├── search_medicine.html        # Search by Medicine ID or Name (Q7)
    ├── update_stock.html           # Update stock & display updated document (Q8)
    ├── delete_medicine.html        # Delete medicine & verify removal (Q9)
    ├── low_stock.html              # Low stock view (stock < 30) (Q10d, Q13)
    ├── inventory_report.html       # Inventory summary report (Q12)
    └── queries.html                # Interactive MongoDB query practice (Q10 & Q11)
```

### How to Run
1. **Start MongoDB** (`mongod` running on `mongodb://localhost:27017/`).
2. **Seed `HospitalDB.medicines` (Q1 & Q11)**:
   ```powershell
   python seed_db.py
   ```
   *(Or run the commands in `mongodb_setup_and_queries.js` in `mongosh` / MongoDB Compass.)*
3. **Start the Flask Web Application (Q4–Q13)**:
   ```powershell
   python app.py
   ```
   Open `http://127.0.0.1:5000/` in your browser.

