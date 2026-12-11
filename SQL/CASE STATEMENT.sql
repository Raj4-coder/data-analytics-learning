-- case statement

select first_name, last_name, age,
CASE
	WHEN age<=30 THEN 'Young' 
    when age between 31 and 50 THEN 'old'
    when age>60 then 'senior citizen'
END as age_bracket
from employee_demographics
;


-- pay increase and bonus
-- <50000 =5%
-- >50000 = 7%
-- finance = 10% bonus

select first_name, last_name, salary,
CASE
	WHEN salary<=50000 then salary + (salary*0.05)
    WHEN salary>=50000 then salary + (salary*0.07)
END AS new_salary,
CASE
	when dept_id = 6 then salary*.10
end as BONUS
from employee_salary;


SELECT *
FROM employee_salary;