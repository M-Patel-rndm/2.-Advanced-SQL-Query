-- 4. List all courses and their teachers

SELECT c.title,
t.name
FROM courses c
JOIN teachers t
ON c.teacher_id = t.teacher_id;

---

-- 5. Teachers not assigned to any department

SELECT t.name
FROM teachers t
LEFT JOIN departments d
ON t.dept_id = d.dept_id
WHERE d.dept_id IS NULL;

---

-- 6. Total number of teachers in each department

SELECT dept_id,
COUNT(*) AS total_teachers
FROM teachers
GROUP BY dept_id;

---

-- 7. Department with highest average salary

SELECT d.dept_id,
d.dept_name
FROM departments d
JOIN teachers t
ON d.dept_id = t.dept_id
GROUP BY d.dept_id, d.dept_name
ORDER BY AVG(t.salary) DESC
LIMIT 1;

---

-- 8. Course titles with more than 5 students enrolled

SELECT c.title
FROM courses c
JOIN enrollments e
ON c.course_id = e.course_id
GROUP BY c.course_id, c.title
HAVING COUNT(e.student_id) > 5;

---

-- 9. Teachers earning more than average salary

SELECT name
FROM teachers
WHERE salary >
(
SELECT AVG(salary)
FROM teachers
);

---

-- 10. Students enrolled in 'Database Systems'

SELECT s.first_name,
s.last_name
FROM students s
WHERE EXISTS
(
SELECT 1
FROM enrollments e
JOIN courses c
ON e.course_id = c.course_id
WHERE e.student_id = s.student_id
AND c.title = 'Database Systems'
);
