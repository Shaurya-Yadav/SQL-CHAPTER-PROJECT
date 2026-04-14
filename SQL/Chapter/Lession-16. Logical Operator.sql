SELECT * FROM shaurya;

SELEcT first_name, last_name, age
FROM shaurya
WHERE age = 25 or age = 30;

SELECT first_name, salary, age
FROM shaurya
WHERE age = 25 and salary > 90000;

SELECT first_name, salary, department
FROM shaurya
WHERE department = upper('hr') AND salary > 98000;

SELECT first_name, salary, age
FROM shaurya
WHERE NOT(age = 25 OR salary < 90000);