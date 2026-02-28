

------------------------------------------------------------
-- 1. CREATE DATABASE
------------------------------------------------------------
CREATE DATABASE registration;
GO

USE registration;
GO

------------------------------------------------------------
-- 2. CREATE TABLES
------------------------------------------------------------

-- Student Table
CREATE TABLE student (
    student_id INT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) UNIQUE NOT NULL,
    phone      VARCHAR(15)  NOT NULL,
    batch      VARCHAR(20)  NOT NULL
);

-- Department Table
CREATE TABLE departmentss (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15) NOT NULL,
    year_of_formation YEAR
);

-- Instructor Table
CREATE TABLE instructors (
    inst_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INT NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departmentss(dept_id)
);

-- Courses Table (FIXED)
CREATE TABLE coursess (
    course_id INT PRIMARY KEY,
    coursename VARCHAR(100) NOT NULL,
    credits INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    dept_id INT,
    course_type VARCHAR(50),
    FOREIGN KEY (dept_id) REFERENCES departmentss(dept_id)
);

-- Enrollment Table
CREATE TABLE enrollmentss (
    enrollment_id INT PRIMARY KEY,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE DEFAULT '2010-01-01',
    grade VARCHAR(2),
    FOREIGN KEY (student_id) REFERENCES student(student_id),
    FOREIGN KEY (course_id) REFERENCES coursess(course_id)
);

------------------------------------------------------------
-- 3. INSERT STUDENTS (10)
------------------------------------------------------------
INSERT INTO student VALUES
(1,'Aarav Bhattarai','aarav.bhattarai@gmail.com','9841000001','2080'),
(2,'Nisha Pandey','nisha.pandey@gmail.com','9841000002','2080'),
(3,'Sujan Maharjan','sujan.maharjan@yahoo.com','9841000003','2079'),
(4,'Kritika Basnet','kritika.basnet@gmail.com','9841000004','2079'),
(5,'Rohan Adhikari','rohan.adhikari@hotmail.com','9841000005','2080'),
(6,'Pooja Bhandari','pooja.bhandari@gmail.com','9841000006','2078'),
(7,'Dipesh Khadka','dipesh.khadka@gmail.com','9841000007','2078'),
(8,'Samiksha Ghimire','samiksha.ghimire@gmail.com','9841000008','2081'),
(9,'Anil Subedi','anil.subedi@yahoo.com','9841000009','2081'),
(10,'Menuka Thapa','menuka.thapa@gmail.com','9841000010','2079');

------------------------------------------------------------
-- 4. INSERT DEPARTMENTS (10)
------------------------------------------------------------
INSERT INTO departmentss VALUES
(1,'Computer Engineering','Dr. Narayan Prasad','014200001',2005),
(2,'Electronics Engineering','Dr. Kamala Devi','014200002',2005),
(3,'Civil Engineering','Dr. Bishnu Raj','014200003',2003),
(4,'Mechanical Engineering','Dr. Tara Nath','014200004',2003),
(5,'Electrical Engineering','Dr. Sundar Mani','014200005',2004),
(6,'Architecture','Dr. Prativa Shrestha','014200006',2008),
(7,'Information Technology','Dr. Ramesh Pokhrel','014200007',2010),
(8,'Software Engineering','Dr. Milan Rai','014200008',2012),
(9,'AI Engineering','Dr. Sita KC','014200009',2018),
(10,'Data Science','Dr. Binod Sharma','014200010',2019);

------------------------------------------------------------
-- 5. INSERT INSTRUCTORS (10)
------------------------------------------------------------
INSERT INTO instructors VALUES
(1,'Prof. Bijay Shrestha','bijay.shrestha@college.edu',92000,1),
(2,'Prof. Rekha Joshi','rekha.joshi@college.edu',85000,1),
(3,'Prof. Manoj Sapkota','manoj.sapkota@college.edu',78000,2),
(4,'Prof. Lila Koirala','lila.koirala@college.edu',81000,2),
(5,'Prof. Gagan Thapa','gagan.thapa@college.edu',74000,3),
(6,'Prof. Anupama Karki','anupama.karki@college.edu',77000,4),
(7,'Prof. Sagar Rijal','sagar.rijal@college.edu',83000,5),
(8,'Prof. Pramila Bista','pramila.bista@college.edu',79000,6),
(9,'Prof. Nabin Gautam','nabin.gautam@college.edu',86000,7),
(10,'Prof. Sunita Parajuli','sunita.parajuli@college.edu',80000,8);

------------------------------------------------------------
-- 6. INSERT COURSES (10)
------------------------------------------------------------
INSERT INTO coursess VALUES
(101,'Database Management System',3,'Fall',1,'Core'),
(102,'Data Structures',4,'Spring',1,'Core'),
(103,'Digital Logic',3,'Fall',2,'Theory'),
(104,'Microprocessor',4,'Spring',2,'Core'),
(105,'Engineering Mathematics',3,'Fall',3,'Core'),
(106,'Thermodynamics',3,'Spring',4,'Theory'),
(107,'Power Systems',4,'Fall',5,'Core'),
(108,'Computer Graphics',3,'Spring',1,'Lab'),
(109,'Artificial Intelligence',3,'Fall',9,'Elective'),
(110,'Machine Learning',4,'Spring',10,'Elective');

------------------------------------------------------------
-- 7. INSERT ENROLLMENTS (10)
------------------------------------------------------------
INSERT INTO enrollmentss VALUES
(1,1,101,'2024-01-10','A'),
(2,2,102,'2024-01-11','B'),
(3,3,103,'2024-01-12','A'),
(4,4,104,'2024-01-13','B'),
(5,5,105,'2024-01-14','A'),
(6,6,106,'2024-01-15','C'),
(7,7,107,'2024-01-16','B'),
(8,8,108,'2024-01-17','A'),
(9,9,109,'2024-01-18','A'),
(10,10,110,'2024-01-19','B');

------------------------------------------------------------
-- 8. REQUIRED QUERIES
------------------------------------------------------------

-- INNER JOIN
SELECT s.student_id, s.name, c.coursename, e.grade
FROM student s
INNER JOIN enrollmentss e ON s.student_id = e.student_id
INNER JOIN coursess c ON e.course_id = c.course_id;

-- LEFT JOIN
SELECT s.student_id, s.name, c.coursename, e.grade
FROM student s
LEFT JOIN enrollmentss e ON s.student_id = e.student_id
LEFT JOIN coursess c ON e.course_id = c.course_id;

-- RIGHT JOIN
SELECT s.name, c.coursename
FROM student s
RIGHT JOIN enrollmentss e ON s.student_id = e.student_id
RIGHT JOIN coursess c ON e.course_id = c.course_id;

-- FULL OUTER JOIN
SELECT s.student_id, s.name, c.coursename, e.grade
FROM student s
FULL OUTER JOIN enrollmentss e ON s.student_id = e.student_id
FULL OUTER JOIN coursess c ON e.course_id = c.course_id;

-- COUNT + GROUP BY
SELECT c.coursename, COUNT(e.student_id) AS total_students
FROM coursess c
LEFT JOIN enrollmentss e ON c.course_id = e.course_id
GROUP BY c.coursename;

-- AVG
SELECT d.dept_name, AVG(i.salary) AS avg_salary
FROM departmentss d
JOIN instructors i ON d.dept_id = i.dept_id
GROUP BY d.dept_name;

-- SUBQUERY
SELECT name
FROM student
WHERE student_id IN (
    SELECT student_id
    FROM enrollmentss
    WHERE grade = 'A'
);

-- VIEW
CREATE VIEW student_course_view AS
SELECT s.student_id, s.name, c.coursename, e.grade
FROM student s
JOIN enrollmentss e ON s.student_id = e.student_id
JOIN coursess c ON e.course_id = c.course_id;

SELECT * FROM student_course_view;

-- TRANSACTION COMMIT
BEGIN TRANSACTION;
UPDATE instructors SET salary = salary + 5000 WHERE dept_id = 1;
COMMIT;

-- TRANSACTION ROLLBACK
BEGIN TRANSACTION;
UPDATE instructors SET salary = salary - 5000 WHERE dept_id = 1;
ROLLBACK;