-- (ASSIGNMENT 4 WORKSHOPPPPPPPP)
create database excel;
use excel;
-- 1- Query the total number of records.
SELECT COUNT(*) AS total_records
FROM student_grades_assignment;

-- 2- Query the average grade of all students.
SELECT AVG(Grade) AS average_grade
FROM Grade;

-- 3- Query the highest grade obtained.
SELECT MAX(Grade) AS highest_grade
FROM student_grades_assignment;

-- 4- Query the lowest grade obtained.
SELECT min(Grade) AS lowest_grade
FROM student_grades_assignment;

-- 5- Query the number of distinct students.
SELECT COUNT(DISTINCT StudentID) AS total_students
FROM student_grades_assignment;

-- 6- Query the average grade for each course.
SELECT
CourseID,
AVG(Grade) AS average_grade
FROM student_grades_assignment
GROUP BY CourseID;

-- 7- Query the number of students in each department.
SELECT
Department,
COUNT(DISTINCT StudentID) AS total_students
FROM student_grades_assignment
GROUP BY Department;

-- 8- Query the maximum grade for each course.
select CourseID,max(Grade) from student_grades_assignment
group by CourseID;

-- 9- Query the minimum grade for each department.
SELECT
Department,
MIN(Grade) AS lowest_grade
FROM student_grades_assignment
GROUP BY Department;

-- 10- Query the number of courses taken by each student.
SELECT
StudentID,
COUNT(DISTINCT CourseID) AS total_courses
FROM student_grades_assignment
GROUP BY StudentID;

-- B- Intermediate Questions:
-- 11- Query courses where the average grade is greater than 75.
select CourseID , avg(Grade) from student_grades_assignment
group by CourseID
having avg(Grade) >75 ;

-- 12- Query students who have taken more than 3 courses.
SELECT
    StudentID,
    COUNT(DISTINCT CourseID) AS total_courses
FROM student_grades_assignment
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) > 3;

-- 13- Query departments where the average grade is less than 65.
select Department,avg(Grade)
from student_grades_assignment
group by Department
having avg(Grade)< 65;

-- 14- Query students whose maximum grade is 100.
SELECT
    StudentID,
    MAX(Grade) AS highest_grade
FROM student_grades_assignment
GROUP BY StudentID
HAVING MAX(Grade) = 100;

-- 15- Query courses that have been taken by at least 20 students.
select CourseID, count(distinct StudentID)
from student_grades_assignment
group by CourseID
having count(distinct StudentID)>=20;

-- C- Advanced Questions:
-- 16- Query students who have taken at least 4 courses and whose average grade is greater than 80.
SELECT
    StudentID,
    COUNT(DISTINCT CourseID) AS total_courses,
    AVG(Grade) AS average_grade
FROM student_grades_assignment
GROUP BY StudentID
HAVING COUNT(DISTINCT CourseID) >= 4
   AND AVG(Grade) > 80;

-- 17- Query departments where the maximum grade is at least twice the average grade.
SELECT
    Department,
    MAX(Grade) AS highest_grade,
    AVG(Grade) AS average_grade
FROM student_grades_assignment
GROUP BY Department
HAVING MAX(Grade) >= 2 * AVG(Grade);

-- 18- Query courses whose average grade is higher than the overall average grade.
SELECT
    CourseID,
    AVG(Grade) AS course_average
FROM student_grades_assignment
GROUP BY CourseID
HAVING AVG(Grade) > (
    SELECT AVG(Grade)
    FROM student_grades_assignment
);

-- 19- Query students whose lowest grade is greater than 70.
SELECT
    StudentID,
    min(Grade) AS lowest_grade
FROM student_grades_assignment
GROUP BY StudentID
having min(Grade) > 70;

