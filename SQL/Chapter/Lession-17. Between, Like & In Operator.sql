SELECT * FROM shaurya;

-- Using between Operator (salary 50000 - 70000)
SELECT first_name, last_name, salary
FROM shaurya
WHERE salary BETWEEN 50000 AND 70000

-- Using like operator 
SELECT first_name, last_name, email
From shaurya
where email like '%gmail.com'

-- Using in  operator

select first_name, last_name, department
from shaurya
where department in ('HR','IT')