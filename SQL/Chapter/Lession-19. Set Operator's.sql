DROP TABLE IF EXISTS kelvin;

CREATE TABLE kelvin(
   student_id INT PRIMARY KEY,
   s_name VARCHAR(30) NOT NULL,
   course VARCHAR(30)
);

INSERT INTO kelvin(student_id, s_name, course)
  VALUES
        (1, 'Ansh Yadav', 'bca'),
        (2, 'Vishal Yadav', 'bca'),
        (3, 'Ajay kr. Maurya', 'Teacher'),
        (4, 'Vinay Vadik', 'Teacher'),
        (5, 'Priyanka', 'mam');

SELECT * FROM kelvin;

DROP TABLE IF EXISTS kelvinTwo;

CREATE TABLE kelvinTwo(
   student_id INT PRIMARY KEY,
   s_name VARCHAR(30) NOT NULL,
   course VARCHAR(30)
);

INSERT INTO kelvinTwo(student_id, s_name, course)
  VALUES
        (3, 'Ajay kr. Maurya', 'Teacher'), -- Same as Kelvin
        (4, 'Vinay Vadik', 'Teacher'),  -- Same as Kelvin
        (6, 'Himanshu Yadav', 'ITI'),
        (7, 'Ayush Singh', 'Electrician'),
        (8, 'Surjeet Kr. Yadav', 'HOD');
		
SELECT * FROM kelvinTwo;


-- Union set (Combine two table data and remove duplicate)
SELECT s_name, course
FROM kelvin
UNION
SELECT s_name, course
FROM kelvinTwo

-- Union All set (Combine result and keeps duplicate)
SELECT s_name, course
FROM kelvin
UNION ALL
SELECT s_name, course
FROM kelvinTwo

-- Intersect set (Comman data)
SELECT s_name, course
FROM kelvin
INTERSECT
SELECT s_name, course
FROM kelvinTwo

-- Except -Return results in first table but not second
SELECT s_name, course
FROM kelvin
EXCEPT
SELECT s_name, course
FROM kelvinTwo
