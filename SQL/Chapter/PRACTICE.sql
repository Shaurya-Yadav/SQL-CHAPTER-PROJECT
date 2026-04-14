-- Create Student table

SELECT * FROM student;
CREATE TABLE student(
     student_id SERIAL PRIMARY KEY,
	 student_name VARCHAR(30) NOT NULL,
	 fee VARCHAR(10)
);


INSERT INTO student(student_name, fee)
  VALUES
	   ('Ansh Yadav', 37474),
       ('Vishal Yadav', 37245)	


	   
	   