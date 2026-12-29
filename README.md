# 🎓 Student Tracker: MySQL Database Project

A relational database project that manages students, faculty, courses, enrollments, attendance and grades. It demonstrates schema design and SQL querying, from basic clauses to window functions.

## 📚 Table of Contents

- [Project Objectives](#-project-objectives)
- [Features](#-features)
- [Tech Stack](#️-tech-stack)
- [Database Schema](#️-database-schema)
- [Project Structure](#-project-structure)
- [Getting Started](#-getting-started)
- [SQL Concepts Covered](#-sql-concepts-covered)
- [Sample Query](#-sample-query)
- [Sample Output](#️-sample-output)
- [Key Insights](#-key-insights)
- [Notes](#-notes)
- [Future Enhancements](#-future-enhancements)
- [Contributing](#-contributing)
- [Author](#-author)

## 🎯 Project Objectives

- Keep student, course and faculty records in one place
- Identify students with low attendance or low marks
- Compare performance across courses and students
- Practise real-world SQL reporting

## 📌 Features

- Normalized schema with primary and foreign key relationships
- Sample data for departments, faculty, students and courses
- Insert, update and delete operations
- Reports on attendance, performance and enrollment
- Joins, subqueries, window functions and `CASE` expressions

## 🛠️ Tech Stack

- **Database:** MySQL 8.0 or later (required for window functions)
- **Tools:** MySQL Workbench or MySQL CLI

## 🗂️ Database Schema

| Table | Description | Key Columns |
|---|---|---|
| `Departments` | Academic departments | `department_id` (PK) |
| `Students` | Student personal and admission details | `student_id` (PK), `department_id` (FK) |
| `Faculty` | Faculty details | `faculty_id` (PK), `department_id` (FK) |
| `Courses` | Courses and assigned faculty | `course_id` (PK), `faculty_id` (FK) |
| `Enrollments` | Student course registrations | `enrollment_id` (PK), `student_id` (FK), `course_id` (FK) |
| `Attendance` | Daily attendance (Present / Absent / Late) | `attendance_id` (PK), `student_id` (FK), `course_id` (FK) |
| `Grades` | Marks and grades | `grade_id` (PK), `student_id` (FK), `course_id` (FK) |

### Entity Relationship Diagram

```mermaid
erDiagram
    Departments ||--o{ Students : has
    Departments ||--o{ Faculty : employs
    Faculty |o--o{ Courses : teaches
    Students ||--o{ Enrollments : registers
    Courses ||--o{ Enrollments : includes
    Students ||--o{ Attendance : records
    Courses ||--o{ Attendance : tracks
    Students ||--o{ Grades : receives
    Courses ||--o{ Grades : awards
```

## 📁 Project Structure

```text
Student Performance & Attendance Tracker/
├── student_tracker.sql    
└── README.md              
└── Output.txt
```

## 🚀 Getting Started

> ⚠️ The script runs `DROP DATABASE IF EXISTS STUDENT_TRACKER`, so any existing database with this name is deleted.

1. Clone or download this repository.
2. Open a terminal in the project folder.
3. Run the script:

```bash
mysql -u root -p < student_tracker.sql
```

In **MySQL Workbench**, open `student_tracker.sql` and execute the whole script.

## 📊 SQL Concepts Covered

| # | Topic | Highlights |
|---|---|---|
| 1 | CRUD Operations | Insert, update and delete records |
| 2 | SQL Clauses | `WHERE`, `GROUP BY`, `HAVING`, `ORDER BY`, `LIMIT` |
| 3 | SQL Operators | `AND`, `UNION`, `NOT EXISTS` |
| 4 | Sorting and Grouping | Students per department, average marks per course |
| 5 | Aggregate Functions | `COUNT`, `SUM`, `AVG`, `MAX`, `MIN` |
| 6 | Keys and Constraints | `UNIQUE` and `FOREIGN KEY` constraints |
| 7 | Joins | `INNER`, `LEFT`, `RIGHT`, full outer join using `UNION` |
| 8 | Subqueries and Filtering | Above-average marks, faculty experience, absences |
| 9 | Date and Time Functions | `MONTH`, `TIMESTAMPDIFF`, `CURDATE`, `DATE_FORMAT` |
| 10 | String Functions | `UPPER`, `TRIM`, plus `COALESCE` for missing values |
| 11 | Window Functions | `RANK`, cumulative attendance, running totals |
| 12 | CASE Expressions | Performance levels and attendance categories |

## 💡 Sample Query

Rank students by average marks:

```sql
SELECT
    s.student_id,
    s.name,
    AVG(g.marks_obtained) AS overall_marks,
    RANK() OVER (ORDER BY AVG(g.marks_obtained) DESC) AS student_rank
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name;
```

## 🖥️ Sample Output

**Average marks per student (query 2.2)**

| student_id | name | average_marks |
|---|---|---|
| 1 | Aarav Patel | 91.500000 |
| 2 | Diya Shah | 84.000000 |
| 4 | Mira Desai | 82.000000 |
| 5 | Kabir Mehta | 71.000000 |
| 3 | Rohan Joshi | 65.000000 |
| 6 | Anaya Trivedi | 45.000000 |

**Attendance below 75% (query 2.3)**

| student_id | name | attendance_percentage |
|---|---|---|
| 1 | Aarav Patel | 60.00 |
| 2 | Diya Shah | 66.67 |
| 3 | Rohan Joshi | 0.00 |
| 5 | Kabir Mehta | 0.00 |
| 6 | Anaya Trivedi | 0.00 |

**Students per department (query 4.2)**

| department_name | total_students |
|---|---|
| Computer Science | 3 |
| Information Technology | 2 |
| Commerce | 1 |
| Mechanical | 0 |

**Courses without faculty (query 7.3)**

| course_id | course_name | faculty_id | faculty_name |
|---|---|---|---|
| 6 | Unassigned Course | NULL | NULL |

## 🔍 Key Insights

Based on the included sample data:

- **Aarav Patel** has the highest average marks (91.50).
- **Anaya Trivedi** needs attention: 45 marks and no "Present" record (only one attendance entry).
- **Computer Science** has the most students (3).
- **Database Management** marks range from 45 to 95, with an average of 77.33.

## 📝 Notes

With the included sample data, some queries return no rows:

- **3.3:** every faculty member has a course.
- **7.2:** every remaining student is enrolled.
- **8.2:** `experience_years` is added but not populated.
- **8.3:** no student has more than 10 absences.

## 🔮 Future Enhancements

- Add `NOT NULL`, `UNIQUE` and `CHECK` constraints for data validation
- Create views for attendance and performance reports
- Add stored procedures for enrollment
- Add triggers to assign grades automatically from marks
- Add indexes for frequently searched columns
- Build a web dashboard on top of the database

## 🤝 Contributing

Suggestions and improvements are welcome:

1. Fork the repository.
2. Create a branch: `git checkout -b feature/your-feature`
3. Commit your changes: `git commit -m "Add your feature"`
4. Push the branch and open a pull request.

## 👤 Author

**Asti Sojitra**