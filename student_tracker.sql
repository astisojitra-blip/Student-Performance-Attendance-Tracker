DROP DATABASE IF EXISTS STUDENT_TRACKER;

CREATE DATABASE STUDENT_TRACKER;

USE STUDENT_TRACKER;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) 
);

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(100),
    dob DATE,
    gender VARCHAR(20),
    email VARCHAR(120),
    phone_number VARCHAR(20),
    address VARCHAR(255),
    admission_date DATE,
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(120),
    phone_number VARCHAR(20),
    department_id INT,
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    faculty_id INT,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id)
);

CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
    
);

CREATE TABLE Attendance (
    attendance_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    attendance_date DATE,
    status ENUM('Present', 'Absent', 'Late'),
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

CREATE TABLE Grades (
    grade_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    marks_obtained DECIMAL(5,2),
    grade VARCHAR(10),
    FOREIGN KEY (student_id) REFERENCES Students(student_id), 
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- ------------------------------------------------------------
-- 2. INSERT DATA
-- ------------------------------------------------------------

INSERT INTO Departments (department_id, department_name) VALUES
(1, 'Computer Science'),
(2, 'Information Technology'),
(3, 'Commerce'),
(4, 'Mechanical');

INSERT INTO Faculty
(faculty_id, name, email, phone_number, department_id) VALUES
(1, 'Amit Shah', 'amit@example.com', '9876500001', 1),
(2, 'Neha Patel', 'neha@example.com', '9876500002', 1),
(3, 'Ravi Joshi', 'ravi@example.com', '9876500003', 2),
(4, 'Pooja Mehta', 'pooja@example.com', '9876500004', 3);

INSERT INTO Students
(student_id, name, dob, gender, email, phone_number, address, admission_date, department_id) VALUES
(1, 'Aarav Patel', '2005-04-12', 'Male', 'aarav@example.com', '9000000001', 'Junagadh', '2023-06-10', 1),
(2, 'Diya Shah', '2005-08-21', 'Female', 'diya@example.com', '9000000002', 'Rajkot', '2023-06-12', 1),
(3, 'Rohan Joshi', '2004-11-05', 'Male', NULL, '9000000003', 'Ahmedabad', '2022-06-15', 2),
(4, 'Mira Desai', '2005-02-18', 'Female', 'mira@example.com', '9000000004', 'Surat', '2023-06-18', 2),
(5, 'Kabir Mehta', '2004-09-09', 'Male', 'kabir@example.com', '9000000005', 'Vadodara', '2022-06-20', 3),
(6, 'Anaya Trivedi', '2005-12-01', 'Female', 'anaya@example.com', '9000000006', 'Junagadh', '2023-06-22', 1);

INSERT INTO Courses
(course_id, course_name, faculty_id) VALUES
(1, 'Database Management', 1),
(2, 'Web Development', 2),
(3, 'Computer Networks', 1),
(4, 'Information Systems', 3),
(5, 'Accounting', 4),
(6, 'Unassigned Course', NULL);

INSERT INTO Enrollments
(enrollment_id, student_id, course_id, enrollment_date) VALUES
(1, 1, 1, '2023-07-01'),
(2, 1, 2, '2023-07-01'),
(3, 2, 1, '2023-07-02'),
(4, 2, 3, '2023-07-02'),
(5, 3, 4, '2022-07-01'),
(6, 4, 4, '2023-07-03'),
(7, 5, 5, '2022-07-05'),
(8, 6, 1, '2023-07-04');

INSERT INTO Grades
(grade_id, student_id, course_id, marks_obtained, grade) VALUES
(1, 1, 1, 95, 'A+'),
(2, 1, 2, 88, 'A'),
(3, 2, 1, 92, 'A+'),
(4, 2, 3, 76, 'B'),
(5, 3, 4, 65, 'C'),
(6, 4, 4, 82, 'A'),
(7, 5, 5, 71, 'B'),
(8, 6, 1, 45, 'F');


INSERT INTO Attendance
(attendance_id, student_id, course_id, attendance_date, status) VALUES
(1, 1, 1, '2024-01-01', 'Present'),
(2, 1, 1, '2024-01-02', 'Present'),
(3, 1, 1, '2024-01-03', 'Absent'),
(4, 1, 2, '2024-01-01', 'Present'),
(5, 1, 2, '2024-01-02', 'Late'),
(6, 2, 1, '2024-01-01', 'Present'),
(7, 2, 1, '2024-01-02', 'Absent'),
(8, 2, 3, '2024-01-01', 'Present'),
(9, 3, 4, '2024-01-01', 'Absent'),
(10, 3, 4, '2024-01-02', 'Absent'),
(11, 4, 4, '2024-01-01', 'Present'),
(12, 4, 4, '2024-01-02', 'Present'),
(13, 5, 5, '2024-01-01', 'Late'),
(14, 6, 1, '2024-01-01', 'Absent');

-- INSERT a new student

INSERT INTO Students
(student_id, name, dob, gender, email, phone_number, address, admission_date, department_id)
VALUES
(7, 'Krish Patel', '2005-05-15', 'Male','krish@example.com', '9000000007', 'Junagadh', '2024-06-10', 1);

INSERT INTO Faculty
(faculty_id, name, email, phone_number, department_id)
VALUES
(5, 'Raj Mehta', 'raj@example.com', '9000000010', 2);

INSERT INTO Courses
(course_id, course_name,faculty_id)
VALUES
(7, 'Data Science', 5);

INSERT INTO Enrollments
(enrollment_id, student_id, course_id, enrollment_date)
VALUES
(9, 7, 7, '2024-06-15');

-- Update student contact details

UPDATE Students
SET email = 'yashpatel@example.com',phone_number = '9111111111'
WHERE student_id = 7;

-- Delete dropped-out student

DELETE FROM Attendance
WHERE student_id = 7;

DELETE FROM Grades
WHERE student_id = 7;

DELETE FROM Enrollments
WHERE student_id = 7;

DELETE FROM Students
WHERE student_id = 7;

-- 2. Sql Clauses

-- 2.1
SELECT DISTINCT
    s.student_id,
    s.name,
    d.department_name
FROM Students s
JOIN Departments d
    ON s.department_id = d.department_id
JOIN Enrollments e
    ON s.student_id = e.student_id
WHERE d.department_name = 'Computer Science';

-- 2.2
SELECT
    s.student_id,
    s.name,
    AVG(g.marks_obtained) AS average_marks
FROM Students s
JOIN Grades g
    ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
ORDER BY average_marks DESC
LIMIT 10;

-- 2.3
SELECT
    s.student_id,
    s.name,
    ROUND(
        SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(a.attendance_id), 2
    ) AS attendance_percentage
FROM Students s
JOIN Attendance a
    ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 75;

-- 3. Sql Operators

-- 3.1
SELECT
    s.student_id,
    s.name,
    ROUND(
        SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(a.attendance_id), 2
    ) AS attendance_percentage,
    AVG(g.marks_obtained) AS average_marks
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
JOIN Grades g ON s.student_id = g.student_id
GROUP BY s.student_id, s.name
HAVING attendance_percentage < 50
   AND average_marks < 50;

-- 3.2
SELECT
    s.student_id,
    s.name,
    g.marks_obtained
FROM Students s
JOIN Grades g ON s.student_id = g.student_id
WHERE g.marks_obtained > 90

UNION

SELECT
    s.student_id,
    s.name,
    NULL AS marks_obtained
FROM Students s
JOIN Attendance a ON s.student_id = a.student_id
GROUP BY s.student_id, s.name
HAVING SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END)
       = COUNT(a.attendance_id);

-- 3.3
SELECT
    f.faculty_id,
    f.name,
    f.email
FROM Faculty f
WHERE NOT EXISTS (
    SELECT 1
    FROM Courses c
    WHERE c.faculty_id = f.faculty_id
);

-- 4. sorting & grouping data

-- 4.1

SELECT * FROM Students ORDER BY name ASC;

-- 4.2
SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- 4.3
SELECT
    c.course_name,
    AVG(g.marks_obtained) AS average_marks
FROM Courses c
JOIN Grades g
    ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

-- 5. Aggregate Functions

-- 5.1

SELECT
    s.student_id,
    s.name,
    ROUND(
        SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(a.attendance_id), 2
    ) AS attendance_percentage
FROM Students s
JOIN Attendance a
    ON s.student_id = a.student_id
GROUP BY s.student_id, s.name;

-- 5.2

SELECT
    c.course_name,
    MAX(g.marks_obtained) AS highest_marks,
    MIN(g.marks_obtained) AS lowest_marks
FROM Courses c
JOIN Grades g
    ON c.course_id = g.course_id
GROUP BY c.course_id, c.course_name;

-- 5.3

SELECT
    d.department_name,
    COUNT(s.student_id) AS total_students
FROM Departments d
LEFT JOIN Students s
    ON d.department_id = s.department_id
GROUP BY d.department_id, d.department_name;

-- 6 primary key and foreign key Relationships

ALTER TABLE Enrollments
ADD CONSTRAINT unique_student_course
UNIQUE (student_id, course_id);

ALTER TABLE Courses
ADD CONSTRAINT fk_course_faculty
FOREIGN KEY (faculty_id)
REFERENCES Faculty(faculty_id);

-- 7  Implement joins

-- 7.1
SELECT
    s.student_id,
    s.name,
    s.email,
    s.phone_number,
    d.department_name
FROM Students s
INNER JOIN Departments d
    ON s.department_id = d.department_id;

-- 7.2

SELECT
    s.student_id,
    s.name,
    s.email
FROM Students s
LEFT JOIN Enrollments e
    ON s.student_id = e.student_id
WHERE e.enrollment_id IS NULL;

-- 7.3

SELECT
    c.course_id,
    c.course_name,
    f.faculty_id,
    f.name AS faculty_name
FROM Faculty f
RIGHT JOIN Courses c
    ON f.faculty_id = c.faculty_id
WHERE f.faculty_id IS NULL;

-- 7.4

SELECT
    s.student_id,
    s.name,
    g.course_id,
    g.marks_obtained,
    g.grade
FROM Students s
LEFT JOIN Grades g
    ON s.student_id = g.student_id

UNION

SELECT
    s.student_id,
    s.name,
    g.course_id,
    g.marks_obtained,
    g.grade
FROM Students s
RIGHT JOIN Grades g
    ON s.student_id = g.student_id;

-- 8. Subqueries

-- 8.1

SELECT
    s.student_id,
    s.name,
    g.marks_obtained
FROM Students s
JOIN Grades g
    ON s.student_id = g.student_id
WHERE g.marks_obtained > (
    SELECT AVG(marks_obtained)
    FROM Grades
);

-- 8.2

ALTER TABLE Faculty
ADD experience_years INT;

SELECT
    c.course_id,
    c.course_name,
    f.name AS faculty_name,
    f.experience_years
FROM Courses c
JOIN Faculty f
    ON c.faculty_id = f.faculty_id
WHERE f.experience_years >= 5;

-- 8.3

SELECT
    s.student_id,
    s.name,
    COUNT(a.attendance_id) AS missed_classes
FROM Students s
JOIN Attendance a
    ON s.student_id = a.student_id
WHERE a.status = 'Absent'
GROUP BY s.student_id, s.name
HAVING COUNT(a.attendance_id) > 10;

-- 9  Date and Time Functions

-- 9.1

SELECT
    MONTH(attendance_date) AS attendance_month,
    COUNT(*) AS total_attendance
FROM Attendance
GROUP BY MONTH(attendance_date)
ORDER BY attendance_month;

-- 9.2

SELECT
    student_id,
    name,
    admission_date,
    TIMESTAMPDIFF(
        YEAR,
        admission_date,
        CURDATE()
    ) AS years_since_admission
FROM Students;

-- 9.3

SELECT
    attendance_id,
    student_id,
    DATE_FORMAT(attendance_date, '%d-%m-%Y')
        AS formatted_attendance_date
FROM Attendance;

-- 10 String Manipulation Functions

-- 10.1
SELECT
    faculty_id,
    UPPER(name) AS faculty_name
FROM Faculty;

-- 10.2
SELECT
    student_id,
    TRIM(name) AS student_name
FROM Students;

-- 10.3
SELECT
    student_id,
    name,
    COALESCE(email, 'Email Not Provided') AS email
FROM Students;

-- 11 Window Functions

-- 11.1

SELECT
    s.student_id,
    s.name,
    AVG(g.marks_obtained) AS overall_marks,
    RANK() OVER (
        ORDER BY AVG(g.marks_obtained) DESC
    ) AS student_rank
FROM Students s
JOIN Grades g
    ON s.student_id = g.student_id
GROUP BY s.student_id, s.name;

-- 11.2

SELECT
    course_id,
    student_id,
    attendance_date,
    status,
    ROUND(
        SUM(
            CASE
                WHEN status = 'Present' THEN 1
                ELSE 0
            END
        ) OVER (
            PARTITION BY course_id
            ORDER BY attendance_date, attendance_id
        ) * 100.0
        /
        COUNT(*) OVER (
            PARTITION BY course_id
            ORDER BY attendance_date, attendance_id
        ),
        2
    ) AS cumulative_attendance_percentage
FROM Attendance;

-- 11.3

SELECT
    enrollment_month,
    monthly_students,
    SUM(monthly_students) OVER (
        ORDER BY enrollment_month
    ) AS running_total_students
FROM (
    SELECT
        DATE_FORMAT(enrollment_date, '%Y-%m') AS enrollment_month,
        COUNT(DISTINCT student_id) AS monthly_students
    FROM Enrollments
    GROUP BY DATE_FORMAT(enrollment_date, '%Y-%m')
) AS monthly_data;

-- 12 SQL CASE EXPRESSION

-- 12.1

SELECT
    student_id,
    course_id,
    marks_obtained,
    CASE
        WHEN marks_obtained > 90 THEN 'Excellent'
        WHEN marks_obtained BETWEEN 75 AND 90 THEN 'Good'
        ELSE 'Needs Improvement'
    END AS performance_level
FROM Grades;


-- 12.2

SELECT
    student_id,
    name,
    attendance_percentage,
    CASE
        WHEN attendance_percentage > 80 THEN 'Regular'
        WHEN attendance_percentage BETWEEN 50 AND 80 THEN 'Irregular'
        ELSE 'Defaulter'
    END AS attendance_category
FROM (
    SELECT
        s.student_id,
        s.name,
        ROUND(
            COALESCE(
                SUM(CASE
                    WHEN a.status = 'Present' THEN 1
                    ELSE 0
                END) * 100.0 / NULLIF(COUNT(a.attendance_id), 0),
                0
            ), 2
        ) AS attendance_percentage
    FROM Students s
    LEFT JOIN Attendance a
        ON s.student_id = a.student_id
    GROUP BY s.student_id, s.name
) AS attendance_data;
