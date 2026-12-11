-- string function

select first_name, length(first_name)
From employee_demographics
order by 2;

select upper("sky");

select ltrim("             sky    ");


select first_name, LEFT(first_name, 4),
right(first_name, 4),
substring(first_name, 2, 3),
substring(birth_date, 6,2) AS birth_month 
from employee_demographics;


select first_name, replace(first_name, 'a', 'c')
from employee_demographics;

-- concatination

select first_name, last_name,

CONCAT(first_name,' ',last_name) AS full_name
from employee_demographics;


