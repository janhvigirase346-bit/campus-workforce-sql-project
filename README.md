# Campus Operations Database | SQL Portfolio Project

A MySQL learning project with two fictional business-style datasets:
1. Learner academic results
2. Department and staff directory

It demonstrates relational table design, constraints, inserts, filtering, sorting, aggregate functions, grouping, and joins.

> All names and records in this repository are fictional sample data. This is a portfolio exercise, not a live institutional database.

## Repository structure

```text
campus-workforce-sql-project/
├── README.md
├── 01_student_academics.sql
└── 02_department_staff.sql
```

## Technology

- MySQL 8+
- SQL
- Primary keys and foreign keys
- CREATE DATABASE, CREATE TABLE, INSERT, SELECT
- WHERE, ORDER BY, GROUP BY, HAVING
- COUNT(), AVG(), MAX()
- INNER JOIN and LEFT JOIN

## Project 1 — Learner Academic Results

**File:** `01_student_academics.sql`

Creates the `campus_records` database and `learner_results` table.

| Column | Type | Purpose |
|---|---|---|
| learner_id | INT | Primary key |
| full_name | VARCHAR(100) | Learner name |
| contact_no | VARCHAR(15) | Contact number |
| programme | VARCHAR(80) | Academic programme |
| semester | TINYINT | Current semester |
| city | VARCHAR(60) | City |
| score | DECIMAL(5,2) | Score out of 100 |

Included tasks:
- Insert fictional learner records.
- Display all records or selected columns.
- Filter by score.
- Sort learners by score.
- Calculate count, average and highest score.
- Group learners by programme.
- Filter grouped results using HAVING.

Example:
```sql
SELECT programme, ROUND(AVG(score), 2) AS average_score
FROM learner_results
GROUP BY programme
HAVING AVG(score) > 80;
```

## Project 2 — Department and Staff Directory

**File:** `02_department_staff.sql`

Creates `organisation_directory` with two related tables: `departments` and `staff`.

### Departments

| Column | Type | Purpose |
|---|---|---|
| department_id | INT | Primary key |
| department_name | VARCHAR(80) | Unique department name |
| office_location | VARCHAR(60) | Office location |

### Staff

| Column | Type | Purpose |
|---|---|---|
| staff_id | INT | Primary key |
| staff_name | VARCHAR(100) | Staff member |
| job_title | VARCHAR(80) | Designation |
| monthly_pay | DECIMAL(10,2) | Fictional monthly pay |
| department_id | INT | Foreign key |

One department can have multiple staff members. `staff.department_id` references `departments.department_id`.

Included tasks:
- Create related tables and constraints.
- Insert fictional departments and staff.
- Use INNER JOIN to show staff with matching departments.
- Use LEFT JOIN to retain departments even if they have no staff.
- Calculate department-wise staff count and average pay.

Example:
```sql
SELECT d.department_name, s.staff_name
FROM departments AS d
LEFT JOIN staff AS s
    ON d.department_id = s.department_id;
```

## Run the project

1. Install MySQL Server and open MySQL Workbench (or another MySQL client).
2. Open and execute `01_student_academics.sql`.
3. Open and execute `02_department_staff.sql`.
4. Refresh the Schemas panel to see the databases and tables.

The scripts use `CREATE ... IF NOT EXISTS`. The sample INSERT statements are designed for a first run; executing them again may produce duplicate primary-key errors. Use a fresh database or clear the demo tables before rerunning the inserts.

## Interview-ready summary

"I created two small relational database examples in MySQL. The first stores learner academic results and demonstrates filtering, sorting, grouping and aggregate functions. The second models departments and staff in a one-to-many relationship using a foreign key. I used INNER JOIN to return matching staff and department records, and LEFT JOIN to keep all departments in the output even when no staff are assigned. The data is fictional and the project demonstrates SQL fundamentals."

## Possible future improvements

- Add safe UPDATE and DELETE examples.
- Add indexes and views for reporting.
- Connect the database to a backend application.
- Add validation and access controls before handling real personal data.

## Author

Maintained as a personal SQL learning and portfolio exercise. Add your name and profile links here before publishing.
