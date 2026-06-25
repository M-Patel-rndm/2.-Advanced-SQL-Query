
## Part 1: Conceptual Understanding

### 1. Difference Between INNER JOIN and LEFT JOIN

**INNER JOIN**

* Returns only matching records from both tables.
* Rows without a match are excluded.

Example:

```sql
SELECT *
FROM teachers t
INNER JOIN departments d
ON t.dept_id = d.dept_id;
```

**LEFT JOIN**

* Returns all records from the left table.
* Matching records from the right table are included.
* If no match exists, NULL values are returned.

Example:

```sql
SELECT *
FROM teachers t
LEFT JOIN departments d
ON t.dept_id = d.dept_id;
```

---

### 2. Difference Between WHERE and HAVING

**WHERE**

* Filters rows before grouping.
* Cannot be used with aggregate functions.

Example:

```sql
SELECT *
FROM teachers
WHERE salary > 50000;
```

**HAVING**

* Filters groups after GROUP BY.
* Can use aggregate functions.

Example:

```sql
SELECT dept_id, COUNT(*)
FROM teachers
GROUP BY dept_id
HAVING COUNT(*) > 5;
```

---

### 3. Set Theory

**Question:** You want to find students who are not enrolled in any courses. Which clause is typically more efficient for checking existence/non-existence in a subquery?

**Answer:**
**B) WHERE ... EXISTS (...)**

**Explanation:**
EXISTS stops searching as soon as a matching row is found, making it generally more efficient than IN for large datasets.
