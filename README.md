# MySQL Assignment 2: Employee Database Analysis

This repository contains my second MySQL assignment focused on building a relational **Employee Database (`employee_db`)** and practicing intermediate-to-advanced SQL querying techniques—including constraints, filtering, sorting, aggregations, joins, and window functions.

## 📁 Repository Contents
* **`MySQL Assignment 2.sql`** – Complete SQL script covering database creation, table definitions, data insertion, and analytical queries.
* **`SQL-2 ASS PDF.pdf`** – Documentation of the executed queries along with screenshots of the MySQL Workbench result grids.

---

## 🗄️ Database Schema & Relationships

The database consists of **three relational tables** connected via foreign key constraints:

| Table Name | Primary Key | Description | Record Count |
| :--- | :--- | :--- | :---: |
| **`departments`** | `department_id` | Stores department IDs and names (e.g., HR, Engineering, Finance, IT) | 10 |
| **`Location`** | `location_id` | Stores office locations across India and international cities (e.g., Chennai, Bengaluru, Singapore, London) | 25 |
| **`Employees`** | `employee_id` | Stores employee details including gender (`ENUM`), age, hire date (`DEFAULT CURRENT_DATE()`), designation, salary, and foreign keys referencing `departments` and `Location` | 25 |

---

## 🛠️ Key SQL Concepts Covered

### 1. Data Definition & Manipulation (DDL / DML)
* Creating the database and tables with **`PRIMARY KEY`**, **`FOREIGN KEY`**, **`ENUM`**, and **`DEFAULT`** constraints.
* Populating tables with multi-row **`INSERT INTO`** statements.
* Modifying existing records using **`UPDATE`** (updating Employee ID `104` to `'Data Scientist'`).

### 2. Clauses, Operators & Filtering
* **`DISTINCT`**: Retrieving unique salary values.
* **`AS` (Aliases)**: Renaming columns for readable output (`Employee_age`, `Employee_salary`).
* **`WHERE` & Operators**: Filtering with multiple conditions (`AND`, `>`, `<`) and checking for missing values (`IS NULL`).

### 3. Sorting, Limiting & Aggregations
* **`ORDER BY` & `LIMIT`**: Sorting department IDs ascending, salaries descending, and retrieving top-N records.
* **Aggregate Functions**: Calculating total payroll (`SUM`), youngest employee age (`MIN`), highest salary per location (`MAX`), and average salary (`AVG`).
* **`GROUP BY` & `HAVING`**: Grouping employees by department and location, and filtering aggregated groups (e.g., departments with `< 3` employees and locations where female employees' average age is `< 30`).

### 4. SQL Joins
* **`INNER JOIN`**: Combining employee names and designations with their department names.
* **`LEFT JOIN`**: Counting total employees per department (including departments with zero matches if any).
* **`RIGHT JOIN`**: Listing all office locations alongside assigned employees.
* **`CROSS JOIN`**: Generating the Cartesian product of all departments and locations (250 combinations).
* **`SELF JOIN`**: Pairing employees who work in the same department.

### 5. Window Functions
* **`RANK()`**: Ranking employees company-wide by salary in descending order.
* **`DENSE_RANK()`**: Ranking employees by salary within each department (`PARTITION BY department_id`).
* **`SUM() OVER()`**: Computing a running total of salaries within each department.

---

## 📊 Highlighted Query Results
* **Total Company Payroll:** `1,854,000.00`
* **Minimum Employee Age:** `24`
* **Highest Paid Employee:** Siddharth Joshi (`140,000.00`, Finance Director)
* **Department Pairs (`SELF JOIN`):** 40 rows returned
* **Department × Location Matrix (`CROSS JOIN`):** 250 rows returned

---

## 🚀 How to Run This Script
1. Open **MySQL Workbench** (or any MySQL client).
2. Open `MySQL Assignment 2.sql`.
3. Execute the full script (`Ctrl + Shift + Enter`) to create `employee_db`, insert the sample dataset, and view the query results.

---

## 🧰 Tools Used
* **MySQL** & **MySQL Workbench**
```[cite: 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]

If you'd like me to adjust the tone, add badges (like MySQL/GitHub badges), or save this directly as a downloadable `.md` file, just let me know!
