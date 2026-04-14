--Deleting Table
DROP TABLE IF EXISTS record;

--Creating Table
CREATE TABLE record(
     user_id INT PRIMARY KEY,
	 name VARCHAR(20) NOT NULL,
	 email VARCHAR(30) UNIQUE,
	 age INTEGER CHECK (age >= 18),
	 reg_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--Inserting Data into Table
INSERT INTO record(user_id, name, email, age)
VALUES(101, 'SHAURYA YADAV', 'vishalyadav222128@gmail.com', 21);

--Inserting Data into Table Two
INSERT INTO record(user_id, name, email, age)
VALUES(102, 'SHAURYA YADAV', 'vishalyadav2222128@gmail.com', 22);

SELECT * FROM record;
