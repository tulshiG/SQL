CREATE DATABASE IF NOT EXISTS university;
CREATE TABLE students 
("Student_ID" INT PRIMARY KEY,
 "Student_Name" VARCHAR(60),
  "Age" INT,
  "City" VARCHAR(60),
  "CGPA" FLOAT)
  
CREATE TABLE courses 
("Course_ID" VARCHAR(10) UNIQUE PRIMARY KEY ,
"Course_Name" VARCHAR(50), 
"Department" VARCHAR(60))
CREATE TABLE enrollments 
("Enrollment_ID" INT PRIMARY KEY, 
"Student_ID" INT, 
FOREIGN KEY ("Student_ID") 
REFERENCES students("Student_ID"),
"Course_ID" VARCHAR(10), 
FOREIGN KEY ("Course_ID") 
REFERENCES courses("Course_ID"),
"Marks" INT)
INSERT INTO students VALUES 
(101,'Aarav Patel',20,'Ahmedabad',8.5),
(102,'Priya Shah',21,'Surat',9.1), 
(103,'Rohan Mehta',22,'Ahmedabad',7.8), 
(104,'Neha Joshi',20,'Vadodara',8.9), 
(105,'Yash Desai',23,'Rajkot',7.2), 
(106,'Ananya Gupta',21,'Surat',9.5), 
(107,'Karan Singh',22,'Ahmedabad',8.1), 
(108,'Meera Kapoor',20,'Vadodara',8.7), 
(109,'Rahul Verma',23,'Surat',6.9), 
(110,'Sneha Iyer',21,'Rajkot',9.0)

INSERT INTO courses VALUES 
('C101','Database Management Systems','Computer Science'),
('C102','Data Structures','Computer Science'), 
('C103','Operating Systems','Computer Science'), 
('C104','Digital Marketing','Management'), 
('C105','Financial Accounting','Commerce')
INSERT INTO enrollments VALUES 
(1,101,'C101',85), 
(2,101,'C102',78),
(3,102,'C101',92), 
(4,102,'C103',88),
(5,103,'C102',70), 
(6,104,'C104',95),
(7,105,'C105',67), 
(8,106,'C101',98), 
(9,106,'C103',91), 
(10,107,'C102',82), 
(11,108,'C104',89), 
(12,109,'C105',73), 
(13,110,'C101',90), 
(14,110,'C102',87)

-- 1.Display all students.
SELECT * FROM students
-- 2.Display student names and their CGPA only.
SELECT "Student_Name","CGPA" FROM students
-- 3.Find students whose CGPA is greater than 8.5.
SELECT "Student_Name","CGPA" FROM students WHERE "CGPA">8.5;
-- 4.Find students from Ahmedabad.
SELECT "Student_Name","City" FROM students WHERE "City"='Ahmedabad';
-- 5.Find students whose age is between 20 and 22.
SELECT "Student_Name","Age" 
FROM students 
BETWEEN 20 AND 22;
-- 6.Display students whose names start with 'A'.
SELECT "Student_Name" FROM students WHERE "Student_Name" LIKE 'A%';
-- 7.Find students with CGPA between 8.0 and 9.0.
SELECT "Student_Name","CGPA" 
FROM students 
WHERE "CGPA" 
BETWEEN 8.0 AND 9.0;
-- 8.Display enrollments where marks are greater than 85.
SELECT "Enrollment_ID" FROM enrollments WHERE "Marks">85;
-- 9.Display all students sorted by CGPA in descending order.
SELECT "Student_Name","CGPA" FROM students ORDER BY "CGPA" DESC;
-- 10.Display students sorted by age in ascending order.
SELECT "Student_Name","Age" FROM students ORDER BY "Age" ASC;
-- 11.Display enrollments sorted by marks from highest to lowest.
SELECT "Enrollment_ID","Marks" 
FROM enrollments 
ORDER BY "Marks" ASC;
-- 12.Display courses sorted alphabetically by course name.
SELECT "Course_Name" FROM courses
ORDER BY "Course_Name" ASC;
-- 13.Display students sorted by city and then by CGPA (highest first).
SELECT * FROM students 
ORDER BY "City" ASC,"CGPA" DESC;
-- 14.Find the total number of students.
SELECT COUNT(*) FROM students;
-- 15.Find the average CGPA of all students.
SELECT AVG("CGPA") FROM students;
-- 16.Find the highest marks scored in any course.
SELECT MAX("Marks") FROM enrollments;
-- 17.Find the lowest marks scored in any course.
SELECT MIN("Marks") FROM enrollments;
-- 18.Find the average marks of all enrollments.
SELECT AVG("Marks") FROM enrollments;
-- 19.Find the number of students from each city.
SELECT COUNT(*),"City" 
FROM students 
GROUP BY "City";
-- 20.Find the average CGPA of students from each city.
SELECT AVG("CGPA") 
FROM students 
GROUP BY "City";
-- 21.Find the highest CGPA from each city.
SELECT MAX("CGPA"),"City" FROM students 
GROUP BY "City";
-- 22.Find the number of students enrolled in each course.
SELECT COUNT(*),"Course_ID" FROM enrollments
GROUP BY "Course_ID";
-- 23.Find the average marks obtained in each course.
SELECT AVG("Marks"),"Course_ID" FROM enrollments
GROUP BY "Course_ID";
-- 24.Display cities having more than 2 students.
SELECT "City" FROM students
GROUP BY "City" HAVING COUNT(*)>2;
-- 25.Display courses having more than 2 enrollments.
SELECT courses."Course_Name" FROM courses
INNER JOIN  enrollments
ON courses."Course_ID"=enrollments."Course_ID"
GROUP BY courses."Course_ID", courses."Course_Name"
HAVING count(*)>2;
-- 26.Display cities where the average CGPA is greater than 8.5
SELECT "City" FROM students
GROUP BY "City" 
HAVING AVG("CGPA")>8.5;
-- 27.Display courses where the average marks are greater than 85.
SELECT courses."Course_Name" FROM courses
INNER JOIN  enrollments
ON courses."Course_ID"=enrollments."Course_ID"
GROUP BY courses."Course_ID", courses."Course_Name"
HAVING AVG("Marks")>85;
-- 28.Display student names along with the 
-- courses they are enrolled in.
SELECT "Student_Name","Course_Name"
FROM students
INNER JOIN enrollments
ON students."Student_ID"=enrollments."Student_ID"
INNER JOIN courses
ON enrollments."Course_ID"=courses."Course_ID";
-- 29.Display student names, course names, and marks obtained.
SELECT "Student_Name","Course_Name","Marks" 
FROM students
LEFT JOIN enrollments
ON students."Student_ID"=enrollments."Student_ID"
LEFT JOIN courses
ON enrollments."Course_ID"=courses."Course_ID";
-- 30.Display course names along with their departments.
SELECT "Course_Name","Department" 
FROM courses;
-- 31.Find students enrolled in "Database Management Systems"
SELECT "Student_Name","Course_Name" 
FROM students
INNER JOIN enrollments
ON students."Student_ID"=enrollments."Student_ID"
INNER JOIN courses
ON enrollments."Course_ID"=courses."Course_ID"
WHERE "Course_Name"='Database Management Systems';
-- 32.Display all students and their enrolled courses, including 
-- students who are not enrolled in any course
SELECT "Student_Name","Course_Name" 
FROM students
LEFT JOIN enrollments
ON students."Student_ID"=enrollments."Student_ID"
LEFT JOIN courses
ON enrollments."Course_ID"=courses."Course_ID";
-- 33.Find the number of students enrolled in each course.
SELECT "Course_Name",COUNT(enrollments."Student_ID") 
FROM students
INNER JOIN enrollments
ON students."Student_ID"=enrollments."Student_ID"
INNER JOIN courses
ON enrollments."Course_ID"=courses."Course_ID"
GROUP BY courses."Course_ID" ;
-- 34.Find the top 3 students based on CGPA.
SELECT "Student_Name","CGPA" FROM students
ORDER BY "CGPA" DESC LIMIT 3;
-- 35.Find students who scored more than 90 marks in any course.
SELECT "Student_Name","Marks"
FROM students
INNER JOIN enrollments
ON students."Student_ID"=enrollments."Student_ID"
WHERE "Marks">90;

-- 36.Find the course with the highest average marks.
SELECT "Course_Name" ,AVG("Marks")AS avg_marks
FROM courses
INNER JOIN enrollments
ON enrollments."Course_ID"=courses."Course_ID"
GROUP BY courses."Course_ID" 
ORDER BY avg_marks DESC LIMIT 1;
-- 37.Find cities having an average CGPA below 8.0.
SELECT "City" FROM students
GROUP BY "City"
HAVING AVG("CGPA")<8.0;
-- 38.Display students who are enrolled in more than one course.
SELECT students."Student_ID",students."Student_Name",
COUNT(enrollments."Course_ID") AS total_courses
FROM students
INNER JOIN enrollments
ON students."Student_ID" = enrollments."Student_ID"
GROUP BY students."Student_ID", students."Student_Name"
HAVING COUNT(enrollments."Course_ID") > 1;
-- 39.Find the department with the maximum number of enrollments.
SELECT courses."Department",COUNT(enrollments."Enrollment_ID") AS total_id
FROM enrollments
INNER JOIN courses
ON enrollments."Course_ID"=courses."Course_ID"
GROUP BY courses."Department"
ORDER BY total_id DESC
LIMIT 1 ;

-- 40.Display students who have never scored below 80 marks.
SELECT students."Student_Name"
FROM students
INNER JOIN enrollments
ON students."Student_ID"=enrollments."Student_ID"
GROUP BY students."Student_ID"
Having MIN(enrollments."Marks") >= 80;