# Database Technologies Lab Sheet — 9 (MCA105P)
## Student Record Management System (MongoDB + Python Flask + HTML/CSS)

### Project Structure
```text
DBMS_LABSHEET_9/
├── app.py                          # Flask backend (Q5 - Q12)
├── verify_setup.py                 # Environment verification script (Q1)
├── seed_db.py                      # Inserts sample documents into CollegeDB.students (Q2)
├── mongodb_setup_and_queries.js    # MongoDB Shell queries (Q2 & Q11)
├── requirements.txt                # Flask & PyMongo dependencies
├── static/
│   └── style.css                   # Application styling (Q4)
└── templates/
    ├── base.html                   # Shared layout & navigation
    ├── index.html                  # Home page + MongoDB connection status (Q5, Q12)
    ├── add_student.html            # Student registration form (Q3, Q6)
    ├── view_students.html          # View all students table (Q7)
    ├── search_student.html         # Search by Student ID (Q8)
    ├── update_student.html         # Update student record (Q9)
    ├── delete_student.html         # Delete student record (Q10)
    └── filter_students.html        # MongoDB filtering queries (Q11)
```

### How to Run
1. **Start MongoDB** (`mongod` service running on `mongodb://localhost:27017/`).
2. **Verify Python packages (Q1)**:
   ```powershell
   python verify_setup.py
   ```
   *(If Flask or PyMongo is missing, install with `python -m pip install -r requirements.txt`.)*
3. **Seed `CollegeDB.students` (Q2)**:
   ```powershell
   python seed_db.py
   ```
   *(Or run the commands in `mongodb_setup_and_queries.js` inside `mongosh` / MongoDB Compass.)*
4. **Start the Flask Web Application (Q5–Q12)**:
   ```powershell
   python app.py
   ```
   Open `http://127.0.0.1:5000/` in your browser.

