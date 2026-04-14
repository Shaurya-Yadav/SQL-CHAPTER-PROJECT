-- Alter Columns and Data Type

--Drop the table if it already exists
DROP TABLE IF EXISTS student;

--Create the user table
CREATE TABLE IF NOT EXISTS student(
      student_id SERIAL PRIMARY KEY,
	  student_name VARCHAR(30) NOT NULL,
	  fee INT,
	  age INT,
	  course VARCHAR(20),
	  location VARCHAR(30)
);

SELECT * FROM student;

INSERT INTO student(student_name, fee, age, course, location)
VALUES
	('VIKASH YADAV', 12000, '27','DRIVING', 'Junpur'),
	('RAJIV YADAV', 9000, '22','ITI', 'Malhani'),
	('AYUSH SINGH', 500, '22', 'ITI', 'Machhalisahar'),
	('ANIL SAROJ', 17000, '25','DMLT', 'Mau'),
	('Ansh Yadav', 37474, '21','BCA', 'PALI');

SELECT student_name,age FROM student;

UPDATE student
SET course = 'Medical Collage'
WHERE course = 'DMLT';

TRUNCATE TABLE student;
TRUNCATE TABLE STUDENT RESTART IDENTITY;

SELECT * FROM student ORDER BY student_id ASC;

UPDATE student
SET location = 'Faridabad'
WHERE age >= 26;

UPDATE student
SET age = 24, location='Faridabad VBSPU'
WHERE student_name='VIKASH YADAV';

UPDATE student
SET age = age+1
WHERE student_name LIKE '% YADAV';

DELETE FROM student WHERE student_id = 6;


SELECT * FROM student ORDER BY student_id ASC;

-- To rename student_name column to full_name

ALTER TABLE student
RENAME COLUMN student_name TO full_name;

-- To change the age column's data type from int to SMALLINT

ALTER TABLE student
ALTER COLUMN age TYPE SMALLINT;

-- To add NOT NULL Constraints to location

ALTER TABLE student
ALTER COLUMN location SET NOT NULL;

-- Adding cheak Constraints to age column

ALTER TABLE student
ADD CONSTRAINT age CHECK(age>=18);

INSERT INTO student(full_name, fee, age, course, location)
VALUES
	('Abhay Mishra', 12000, 18,'Biotech', 'Junpur');

ALTER TABLE student
RENAME TO boys_data

SELECT * FROM boys_data ORDER BY student_id ASC;


