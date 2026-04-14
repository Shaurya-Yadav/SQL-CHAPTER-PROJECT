SELECT * FROM employee2;

SELECT first_name, salary,
    CASE
	    WHEN salary >= 50000 THEN 'Expensive'
		WHEN salary >= 10000 AND salary <= 4999 THEN 'Moderate'
		ELSE 'Affordable'
  END AS price_category
FROM employee2;  