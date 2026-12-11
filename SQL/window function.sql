-- Window Function = allow us to look at group keeping their unique function

SELECT gender, AVG(salary) as AVG_SALALRY
FROM employee_demographics dm
JOIN employee_salary sl
on dm.employee_id = sl.employee_id
GROUP by gender;


-- window function
SELECT dm.first_name, gender, AVG(salary) OVER(PARTITION BY gender)
FROM employee_demographics dm
JOIN employee_salary sl
on dm.employee_id = sl.employee_id;


SELECT dm.first_name, gender, 
SUM(salary) OVER(PARTITION BY gender Order by dm.employee_id)
FROM employee_demographics dm
JOIN employee_salary sl
on dm.employee_id = sl.employee_id;


SELECT dm.first_name, gender, salary,
ROW_NUMBER() OVER(Partition by gender order by salary desc) row_num,
rank() OVER(Partition by gender order by salary desc)
FROM employee_demographics dm
JOIN employee_salary sl
on dm.employee_id = sl.employee_id;