-- 11. Fix the Query

-- Original Query

SELECT s.first_name, COUNT(e.enroll_id)
FROM students s
JOIN enrollments e ON s.id = e.student_id;

---

-- Problems:
-- 1. Aggregate function COUNT() is used.
-- 2. first_name is not included in GROUP BY.
-- 3. Column name may be student_id instead of id.

---

-- Correct Query

SELECT s.first_name,
COUNT(e.enroll_id) AS total_enrollments
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.first_name;

---

-- Better Version

SELECT s.student_id,
s.first_name,
COUNT(e.enroll_id) AS total_enrollments
FROM students s
JOIN enrollments e
ON s.student_id = e.student_id
GROUP BY s.student_id, s.first_name;
