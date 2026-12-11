-- JOINS

SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

SELECT dem.employee_id, age,occupation
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
ON dem.employee_id =  sal.employee_id;

-- OUTER JOINS

SELECT *
FROM employee_demographics AS dem
LEFT JOIN employee_salary AS sal
ON dem.employee_id =  sal.employee_id;


SELECT *
FROM employee_demographics AS dem
right JOIN employee_salary AS sal
ON dem.employee_id =  sal.employee_id;


-- self join

SELECT emp1.employee_id as emp_santa,
emp1.first_name as first_name_santa,
emp1.last_name as last_name_santa,
emp2.employee_id as emp_santa,
emp2.first_name as first_name_santa,
emp2.last_name as last_name_santa
FROM employee_salary emp1
JOIN employee_salary emp2
ON  emp1.employee_id + 1 = emp2.employee_id
;


-- joining multi[ple tab;;es together 

SELECT *
FROM employee_demographics AS dem
INNER JOIN employee_salary AS sal
ON dem.employee_id =  sal.employee_id
INNER JOIN parks_departments pd
ON sal.dept_id = pd.department_id;


select *
from parks_departments;



