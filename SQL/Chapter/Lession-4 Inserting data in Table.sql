SELECT * FROM student;

INSERT INTO student(name, cource, department, starting_date, fee)
     VALUES ('Shaurya Yadav', 'BCA', 'Computer Application', '23-08-2023', 37474.00),
	       ('Ajay Yadav', 'ITI', 'Fiter', '20-09-2023', 500.00),
		   ('Himanshu Yadav', 'ADCA', 'SRJ Computer', '07-06-2024', 6000.00),
		   ('Adarsh Yadav', 'ITi', 'Electrical', '12-10-2024', 14000.00);


ALTER TABLE student
RENAME COLUMN starting_join TO starting_date;

TRUNCATE TABLE student;
TRUNCATE TABLE student RESTART IDENTITY;