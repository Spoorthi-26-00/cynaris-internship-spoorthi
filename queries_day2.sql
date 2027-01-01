SELECT name FROM sqlite_master WHERE type = 'table';
SELECT * FROM employees LIMIT 10;

SELECT * FROM departments LIMIT 10;

SELECT * FROM dept_emp LIMIT 10;

SELECT * FROM dept_manager LIMIT 10;

SELECT * FROM salaries LIMIT 10;

SELECT * FROM titles LIMIT 10;
SELECT
    e.c1,
    e.c3,
    e.c4,
    d.c2
FROM employees e
INNER JOIN dept_emp de
    ON e.c1 = de.c1
INNER JOIN departments d
    ON de.c2 = d.c1;
    
SELECT
    e.c1,
    e.c3,
    e.c4,
    d.c2
FROM employees e
LEFT JOIN dept_emp de
    ON e.c1 = de.c1
LEFT JOIN departments d
    ON de.c2 = d.c1;    
SELECT
    d.c1,
    d.c2,
    de.c1
FROM dept_emp de
RIGHT JOIN departments d
    ON de.c2 = d.c1;    
SELECT
    e.c1,
    e.c3,
    e.c4,
    de.c2
FROM employees e
FULL OUTER JOIN dept_emp de
    ON e.c1 = de.c1
LIMIT 10;    
SELECT
    e1.c1 AS employee_id_1,
    e1.c3 AS employee_1,
    e2.c1 AS employee_id_2,
    e2.c3 AS employee_2,
    e1.c5
FROM employees e1
INNER JOIN employees e2
    ON e1.c5 = e2.c5
    AND e1.c1 < e2.c1
LIMIT 10;

SELECT
    c1,
    COUNT(*) AS total_salary_records
FROM salaries
GROUP BY c1
HAVING COUNT(*) > 1;

SELECT
    e.c1,
    e.c3,
    e.c4,
    s.c2,
    t.c2
FROM employees AS e
INNER JOIN salaries AS s
    ON e.c1 = s.c1
INNER JOIN titles AS t
    ON e.c1 = t.c1
LIMIT 20;

SELECT
    d.c2,
    COUNT(DISTINCT de.c1) AS total_employees
FROM departments d
LEFT JOIN dept_emp de
    ON d.c1 = de.c2
GROUP BY d.c1, d.c2
ORDER BY total_employees DESC;

