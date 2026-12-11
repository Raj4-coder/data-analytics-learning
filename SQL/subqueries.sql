-- SUBQUERIES = A QUERY WITHIN ANOTHER QUERY

SELECT *
from employee_demographics
WHERE employee_id IN
				( SELECt employee_id
					FROM employee_salary
                    where dept_id = 1)
;


select first_name,salary,
(select AVG(salary)
from employee_salary)
from employee_salary
group by first_name, salary
;


select gender, avg(`max(age)`)
from 
(select gender,AVG(age), max(age), count(age)
from employee_demographics
group by gender) AS agg_table
group by gender
;

