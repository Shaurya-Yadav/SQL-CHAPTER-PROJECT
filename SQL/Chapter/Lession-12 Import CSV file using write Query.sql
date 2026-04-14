DROP TABLE IF EXISTS employee2;

CREATE TABLE employee2(
     employee_id INT PRIMARY KEY,
	 first_name VARCHAR(30) NOT NULL,
	 last_name VARCHAR(30) NOT NULL,
	 department VARCHAR(30),
	 salary NUMERIC(10,2),
	 joining_date DATE,
	 age INT
);

SELECT * FROM employee2;

COPY
employee2 (employee_id, first_name, last_name, department, salary, joining_date, age)
FROM 'D:\SQL\employee_data.csv.csv'
DELIMITER ','
CSV HEADER;