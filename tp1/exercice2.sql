-- Question 1
DESC section;
SELECT * FROM section;

-- Question 2
SELECT * FROM course;

-- Question 3
SELECT title, dept_name FROM course;

-- Question 4
SELECT dept_name, budget FROM department;

-- Question 5
SELECT name, dept_name FROM teacher;

-- Question 6
SELECT name FROM teacher
WHERE salary > 65000;

-- Question 7
SELECT name FROM teacher
WHERE salary BETWEEN 55000 AND 85000;

-- Question 8
SELECT DISTINCT dept_name FROM teacher;

-- Question 9
SELECT name FROM teacher
WHERE dept_name = 'Comp. Sci.' AND salary > 65000;

-- Question 10
SELECT * FROM section
WHERE semester = 'Spring';

-- Question 11
SELECT title FROM course
WHERE dept_name = 'Comp. Sci.'
AND credits > 3;

-- Question 12
SELECT teacher.name, teacher.dept_name, department.building
FROM teacher, department
WHERE teacher.dept_name = department.dept_name;

-- Question 13
SELECT DISTINCT student.name
FROM student, takes, course
WHERE student.id = takes.id
AND takes.course_id = course.course_id
AND course.dept_name = 'Comp. Sci.';

-- Question 14
SELECT DISTINCT student.name
FROM student, teacher, takes, teaches
WHERE student.id = takes.id
AND takes.course_id = teaches.course_id
AND takes.sec_id = teaches.sec_id
AND takes.semester = teaches.semester
AND takes.year = teaches.year
AND teaches.id = teacher.id
AND teacher.name = 'Einstein';

-- Question 15
SELECT teacher.name, teaches.course_id
FROM teacher, teaches
WHERE teacher.id = teaches.id;

-- Question 16
SELECT takes.course_id, takes.sec_id, takes.semester, takes.year, COUNT(*)
FROM takes
WHERE takes.semester = 'Spring'
AND takes.year = 2010
GROUP BY takes.course_id, takes.sec_id, takes.semester, takes.year;

-- Question 17
SELECT dept_name, MAX(salary)
FROM teacher
GROUP BY dept_name;

-- Question 18
SELECT takes.course_id, takes.sec_id, takes.semester, takes.year, COUNT(*)
FROM takes
GROUP BY takes.course_id, takes.sec_id, takes.semester, takes.year;

-- Question 19
SELECT building, COUNT(*)
FROM section
WHERE (semester = 'Fall' AND year = 2009)
   OR (semester = 'Spring' AND year = 2010)
GROUP BY building;

-- Question 20
SELECT department.dept_name, COUNT(*)
FROM section, department, teacher, teaches
WHERE section.course_id = teaches.course_id
AND section.sec_id = teaches.sec_id
AND section.semester = teaches.semester
AND section.year = teaches.year
AND teaches.id = teacher.id
AND teacher.dept_name = department.dept_name
AND department.building = section.building
GROUP BY department.dept_name;

-- Question 21
SELECT course.title, teacher.name
FROM section, teacher, teaches, course
WHERE section.course_id = teaches.course_id
AND section.sec_id = teaches.sec_id
AND section.semester = teaches.semester
AND section.year = teaches.year
AND teaches.id = teacher.id
AND section.course_id = course.course_id
ORDER BY course.title;

-- Question 22
SELECT semester, COUNT(*)
FROM section
GROUP BY semester;

-- Question 23
SELECT student.name, SUM(credits)
FROM student, course, takes
WHERE student.id = takes.id
AND takes.course_id = course.course_id
AND student.dept_name <> course.dept_name
GROUP BY student.name;

-- Question 24
SELECT section.building, SUM(course.credits)
FROM section, course
WHERE section.course_id = course.course_id
GROUP BY section.building;