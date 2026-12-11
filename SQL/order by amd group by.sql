-- group by 

SELECT *
FROM employee_demographics;

SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender
;

SELECT occupation, salary
FROM employee_salary
GROUP BY occupation, salary
;

SELECT gender, AVG(age), MAX(age), COUNT(Age)
FROM employee_demographics
GROUP BY gender
;


-- ORDER BY
  
  
SELECT *
FROM employee_demographics
ORDER BY first_name DEsc;

SELECT *
FROM employee_demographics
ORDER BY 5, 4;