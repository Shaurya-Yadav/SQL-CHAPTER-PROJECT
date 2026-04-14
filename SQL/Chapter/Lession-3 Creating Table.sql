CREATE TABLE student(
     student_id SERIAL primary key,
	 name VARCHAR(50) not null,
	 cource VARCHAR(20) not null,
	 department VARCHAR(30) ,
	 starting_join VARCHAR,
	 fee NUMERIC(10,2)
);

SELECT * FROM student;