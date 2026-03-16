# 📚 Library Management System — SQL Project

A fully functional relational database project built with **MySQL**, covering everything from schema design to advanced queries.

---

## 🗂️ Project Overview

This project simulates a real-world **Library Management System** with the ability to:
- Track books, authors, and categories
- Manage library members and staff
- Record book borrowings and returns
- Calculate and manage overdue fines

---

## 🏗️ Database Schema

The database consists of **7 tables**:

| Table | Description |
|-------|-------------|
| `authors` | Stores author details |
| `categories` | Book genres/categories |
| `books` | Book titles and metadata |
| `book_copies` | Individual physical copies with availability status |
| `members` | Library member records |
| `staff` | Library staff details |
| `borrowings` | Borrowing and return records |
| `fines` | Overdue fine tracking |

### Entity Relationship Overview
```
authors ──< books >── categories
              │
          book_copies
              │
          borrowings >── members
              │               │
           staff           fines
```

---

## 📁 File Structure

```
library-management-sql/
│
├── library_management.sql   ← Main file (schema + data + queries + views)
└── README.md                ← Project documentation
```

---

## 🚀 How to Run

### Option 1 — MySQL Workbench
```sql
CREATE DATABASE IF NOT EXISTS library;
USE library;
-- Then run library_management.sql
```

### Option 2 — Online (No Setup)
1. Go to [sqliteonline.com](https://sqliteonline.com) or [db-fiddle.com](https://db-fiddle.com)
2. Select **MySQL 8**
3. Paste the contents of `library_management.sql`
4. Click **Run**

---

## 🔍 Sample Queries Included

The project includes **60+ SQL queries** ranging from beginner to advanced:

| Level | Topics |
|-------|--------|
| ⭐ Beginner | SELECT, WHERE, COUNT, basic filters |
| ⭐⭐ Easy | ORDER BY, GROUP BY, LIKE, BETWEEN |
| ⭐⭐⭐ Intermediate | JOINs, LEFT JOIN, HAVING, COALESCE |
| ⭐⭐⭐⭐ Hard | Subqueries, CASE, multi-table JOINs |
| ⭐⭐⭐⭐⭐ Advanced | CTEs, Window Functions, EXISTS, RANK() |

### Example Query — Overdue Borrowings
```sql
SELECT 
    CONCAT(m.first_name, ' ', m.last_name) AS member,
    b.title,
    br.due_date,
    DATEDIFF(CURDATE(), br.due_date) AS days_overdue
FROM borrowings br
JOIN members m      ON br.member_id = m.member_id
JOIN book_copies bc ON br.copy_id   = bc.copy_id
JOIN books b        ON bc.book_id   = b.book_id
WHERE br.status = 'overdue';
```

### Example Query — Most Borrowed Books
```sql
SELECT b.title, COUNT(br.borrowing_id) AS times_borrowed
FROM borrowings br
JOIN book_copies bc ON br.copy_id = bc.copy_id
JOIN books b        ON bc.book_id = b.book_id
GROUP BY b.book_id, b.title
ORDER BY times_borrowed DESC;
```

---

## 🛠️ SQL Concepts Used

- `SELECT`, `WHERE`, `ORDER BY`, `GROUP BY`, `HAVING`
- `INNER JOIN`, `LEFT JOIN` across multiple tables
- Aggregate functions: `COUNT`, `SUM`, `AVG`, `COALESCE`
- Subqueries and correlated subqueries
- `CASE` statements for conditional logic
- CTEs (`WITH` clause)
- Window functions: `RANK()`, `SUM() OVER()`
- `EXISTS` operator
- Views (`CREATE VIEW`)
- `DATE_FORMAT`, `DATEDIFF`, `CURDATE()`

---

## 💡 Views Created

```sql
-- Available books at a glance
SELECT * FROM available_books;

-- All overdue borrowings with fine info
SELECT * FROM overdue_summary;
```

---

## 🧰 Tech Stack

- **Database**: MySQL 8.0
- **Tool**: MySQL Workbench
- **Language**: SQL

---

## 👤 Author

Built as a portfolio project to demonstrate SQL database design and querying skills.

---

## 📌 Use Case

This project is ideal for:
- SQL practice and learning
- Portfolio/resume showcase
- Understanding relational database design
- Interview preparation for Data Analyst / DBA roles
