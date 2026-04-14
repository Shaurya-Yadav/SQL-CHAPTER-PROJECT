-- Drop the table if it already axists

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
	first_name VARCHAR(30) NOT NULL,
	last_name VARCHAR(30) NOT NULL,
	department VARCHAR(30),
	salary DECIMAL(10,2) CHECK (salary > 0),
	joining_date DATE NOT NULL,
	age INT CHECK (age >= 18)
 );

 SELECT * FROM employees;

-- Insert data into employees table

INSERT INTO employees(first_name, last_name, department, salary, joining_date, age)
  VALUES
		 ('Shaurya', 'Yadav', 'Data Scientist', 37000, '03-07-2026', 22),
		 ('Ansh', 'Yadav', 'Data Analytics', 40000, '03-08-2026', 23),
		 ('Rajiv', 'Yadav', 'Electrician', '18000', '12-07-2026', 20),
		 ('Ayush', 'Singh', 'Fitter', '19000', '17-09-2026', 21),
		 ('Himanshu', 'Yadav', 'Computer Operator', '23000', '16-08-2026', 20),
		 ('Ashutosh', 'Tiwari', 'Machenical', '17000', '23-08-2026', 21),
		 ('Adarsh', 'Yadav', 'Electrician', '18500', '01-07-2026', 22)

 TRUNCATE TABLE employees;
TRUNCATE TABLE employees RESTART IDENTITY;

-- Assignment Questions

-- Q1. Retrives all employees 'first_name and their departments'.
SELECT FIRST_NAME, DEPARTMENT
FROM EMPLOYEES;

-- Q2. Update the salary off all employees in the Electrician department by increasing it by 10%

UPDATE employees 
SET salary = salary + (salary * 0.1)
WHERE department = 'Electrician';

 SELECT * FROM employees ORDER BY employee_id ASC;

 -- Q3. Delete all employees who are older than or equal to 21

 DELETE FROM employees
 WHERE age >= 21;

 -- Q4. ADD a new Column 'email' to the employees Table

 ALTER TABLE employees
 ADD COLUMN email VARCHAR(50);

 -- Q5. Rename the `department` column to `dept_name`
 
 ALTER TABLE employees
 RENAME COLUMN department TO dept_name;

 -- Q6. Retrive the name of employees who join after july 12, 2026

SELECT first_name, last_name, joining_date FROM employees
WHERE joining_date > '2026-07-12';

 SELECT * FROM employees ORDER BY employee_id ASC;

 -- Q7. Change the data type of the salary column to integer.

ALTER TABLE employees
ALTER COLUMN salary TYPE INTEGER USING salary :: INTEGER;

 -- Q8. List all employees with their age and salary in descending order of salary

 SELECT first_name, age, salary FROM employees
 ORDER BY salary DESC;

 -- Q9. Insert a new employee with the following details.
     -- ('Vikash', 'Yadav', 'Driver', 12000, '2026-04-05', 25)

  INSERT INTO employees(first_name, last_name, dept_name, salary, joining_date, age)
  VALUES ('Vikash', 'Yadav', 'Driver', 12000, '2026-04-05', 25);

 -- Q10. Update age of employees +1 to every employee.

 UPDATE employees
 SET age = age+1;
 
 SELECT * FROM employees ORDER BY employee_id ASC;