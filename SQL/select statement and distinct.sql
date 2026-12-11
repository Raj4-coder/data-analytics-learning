SELECT * FROM parks_and_recreation.employee_demographics;


SELECT first_name FROM employee_demographics;

SELECT age FROM employee_demographics;

SELECT first_name,
last_name,
birth_date,
age,
(age+10)*10
FROM employee_demographics;

select distinct first_name from employee_demographics;

select  distinct gender from employee_demographics;

