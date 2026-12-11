-- UNION

SELECT first_name, last_name
FROM employee_demographics
UNION all
SELECT first_name, last_name
FROM employee_salary;

SELECT first_name, last_name, "old" AS label
FROM employee_demographics
WHERE age>40 AND gender = "Female"
union
SELECT first_name, last_name, "old" AS label
FROM employee_demographics
WHERE age>40 AND gender = "Male"
UNION
SELECT first_name, last_name, "highly paid employee" AS label
FROM employee_salary
WHERE salary > 60000
ORDER BY first_name, last_name
;

