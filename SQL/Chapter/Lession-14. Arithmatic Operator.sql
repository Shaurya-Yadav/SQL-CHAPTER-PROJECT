SELECT * FROM shaurya;

SELECT first_name, last_name, salary,
(salary * 0.10) AS bonus
FROM shaurya;

-- Calculate new salary
SELECT first_name, last_name, salary,
    (salary * 12) AS annual_salary,
	(salary * 0.05) AS increment_amount,
	(salary * 1.05) AS new_salary,
	(salary + salary * 0.05) AS new_salary2
FROM shaurya