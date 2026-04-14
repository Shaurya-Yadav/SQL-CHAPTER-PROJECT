DROP TABLE IF EXISTS shaurya;

CREATE TABLE shaurya(
    employee_id INT PRIMARY KEY,
	first_name VARCHAR(30) NOT NULL,
	last_name VARCHAR(30) NOT NULL,
	email VARCHAR(50),
	department VARCHAR(30),
	salary NUMERIC(10,2),
	joining_date DATE,
	age INT
);

SELECT * FROM shaurya;