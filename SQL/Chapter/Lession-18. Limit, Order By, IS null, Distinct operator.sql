SELECT * FROM shaurya;

-- IS NULL operator
SELECT first_name, last_name, email
FROM shaurya
WHERE email IS NULL;

-- ORDER BY operator Ascending ans Decending
SELECT first_name, salary
FROM shaurya
ORDER BY salary;

SELECT first_name, salary
FROM shaurya
ORDER BY first_name DESC;

-- LIMIT operator
SELECT first_name, salary
FROM shaurya
ORDER BY salary DESC
LIMIT 5;

-- DISTINCT Operator
SELECT DISTINCT department
FROM shaurya

SELECT  COUNT(DISTINCT department)
FROM shaurya