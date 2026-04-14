DROP TABLE IF EXISTS employee;

CREATE TABLE employee(
       employee_id SERIAL PRIMARY KEY,
	   first_name VARCHAR(30) NOT NULL,
	   last_name VARCHAR(20) NOT NULL,
	   department_id INT
);

INSERT INTO employee(first_name, last_name, department_id)
	VALUES
	      ('Shaurya', 'Yadav', 101),
		  ('Ansh', 'Yadav', 102),
		  ('Ayush', 'Singh', 103),
		  ('Ashutosh', 'Pandey', NULL),
		  ('Anil', 'Saroj', 101);

SELECT * FROM employee;		  

CREATE TABLE department(
		department_id INT PRIMARY KEY,
		department_name VARCHAR(20) NOT NULL
);

INSERT INTO department(department_id, department_name)
      VALUES
	  		(101, 'SALES'),
			(102, 'Marketing'),
			(103, 'IT'),
			(104, 'HR');

SELECT * FROM department;

SELECT e.employee_id, e.first_name, e.last_name,
		d.department_id, d.department_name
FROM employee e
INNER JOIN
department d
ON e.department_id = d.department_id;

SELECT e.employee_id, e.first_name, e.last_name,
		d.department_id, d.department_name
FROM employee e
LEFT JOIN
department d
ON e.department_id = d.department_id;

SELECT e.employee_id, e.first_name, e.last_name,
		d.department_id, d.department_name
FROM employee e
RIGHT JOIN
department d
ON e.department_id = d.department_id;

SELECT e.employee_id, e.first_name, e.last_name,
     d.department_id, d.department_name
FROM employee e
FULL OUTER JOIN
department d
ON e.department_id = d.department_id;

SELECT e.first_name, e.last_name,
		d.department_id, d.department_name
FROM employee e
CROSS JOIN
department d;

SELECT e1.first_name AS Employee_name1,
		e2.first_name AS Employee_name2,
		d.department_name
FROM employee e1 JOIN employee e2
ON e1.department_id = e2.department_id AND e1.employee_id != e2.employee_id
JOIN department d
ON 
e1.department_id = d.department_id;