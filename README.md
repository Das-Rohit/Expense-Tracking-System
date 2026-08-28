# Expense Tracker

## Project Overview

Expense Tracker is a full-stack web application built using FastAPI, MySQL, SQLAlchemy, and Streamlit.

The application allows users to manage their expenses, perform CRUD operations, and visualize spending patterns using analytics dashboards.

---

## Features

### Expense Management

* Add Expenses
* View Expenses
* Update Expenses
* Delete Expenses

### Analytics

* Total Expenses
* Total Transactions
* Category-wise Summary
* Monthly Summary
* Daily Trends
* Top Spending Categories
* Pie Chart Visualization
* Bar Chart Visualization

### Additional Features

* MySQL Database Integration
* FastAPI REST APIs
* Streamlit Dashboard
* Logging System
* Automated Testing using Pytest

---

## Tech Stack

### Backend

* FastAPI
* SQLAlchemy
* MySQL
* Uvicorn

### Frontend

* Streamlit
* Plotly

### Testing

* Pytest

### Logging

* Python Logging Module

---

## Project Structure

expense_tracker/

├── backend/

│ ├── app/

│ │ ├── api/

│ │ ├── core/

│ │ ├── models/

│ │ ├── schemas/

│ │ └── main.py

│ ├── tests/

│ ├── logs/

│ └── requirements.txt

│

├── frontend/

│ └── app.py

│

└── README.md

---

## Database Schema

### Expenses Table

| Column   | Type          |
| -------- | ------------- |
| id       | INT           |
| title    | VARCHAR(255)  |
| amount   | DECIMAL(10,2) |
| category | VARCHAR(100)  |

---

## Installation

### Clone Repository

```bash
git clone <repository-url>
cd expense_tracker
```

### Create Virtual Environment

```bash
python -m venv .venv
```

### Activate Environment

```bash
.venv\Scripts\activate
```

### Install Dependencies

```bash
pip install -r requirements.txt
```

---

## Run Backend

```bash
uvicorn app.main:app --reload
```

Open Swagger UI:

http://127.0.0.1:8000/docs

---

## Run Frontend

```bash
streamlit run app.py
```

Open Dashboard:

http://localhost:8501

---

## Run Tests

```bash
pytest
```

---



### Swagger UI

### Streamlit Dashboard

### MySQL Database


## Future Improvements

* JWT Authentication
* User Registration & Login
* Expense Export to Excel
* Budget Tracking
* Expense Notifications
* AI Expense Insights

---

## Author

Rohit Das

Built using FastAPI, MySQL, SQLAlchemy, Streamlit, and Plotly.
