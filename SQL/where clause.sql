-- where clwause

select * from parks_and_recreation.employee_salary
where salary > 50000;

SELECT *
FROM employee_demographics
WHERE gender != "Female"
;

SELECT *
FROM employee_demographics
WHERE birth_date>"1985-01-01"
;


-- AND OR NOT  -- logical operatora  

SELECT * FROM employee_demographics
WHERE birth_date > "1985-01-01"
AND gender = "Female"
;

SELECT * FROM employee_demographics
WHERE (birth_date > "1985-01-01" AND gender = "Female") OR age = 35
;

-- LIKE STATEMENT 
-- % AND 
SELECT * FROM employee_demographics
WHERE first_name LIKE 'Jer%'