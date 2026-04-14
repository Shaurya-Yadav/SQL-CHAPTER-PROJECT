DROP TABLE IF EXISTS product;

CREATE TABLE product(
    product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(50) NOT NULL,
	category VARCHAR(30),
	price NUMERIC(10,2),
	quantity INT,
	p_date DATE,
	discount NUMERIC(10,2)
);

SELECT * FROM product;

INSERT INTO product(product_name, category, price, quantity, p_date, discount)
 VALUES
     	('Mobile', 'Electronics', 12999, 5, '2024-04-12', 499),
		 ('Computer', 'Electronics', 24599, 3, '2025-09-19', 599),
		 ('Board', 'Electronics', 99, 12, '2023-05-18', 9),
		 ('Switch', 'Electronics', 599, 13, '2025-09-29', 99),
		 ('Socket', 'Electronics', 249, 8, '2025-10-09', 59),
		 ('Watch', 'Accoseries', 999, 23, '2026-02-6', 199),
		 ('AC', 'Accoseries', 35599, 6, '2026-01-29', 1099);

-- SUM() => Total Quantity Available of all Products
SELECT SUM(quantity) AS total_Quantity
FROM product;

SELECT SUM(quantity) AS Quantity_of_Electronics
FROM product
WHERE category = 'Electronics' AND price >10000;

-- COUNT() => total category
SELECT COUNT(*) AS total_product
FROM product;

-- Count() => with condition
SELECT COUNT(*) AS total_product
FROM product
WHERE product_name LIKE '%tch%';

-- AVG() => Calculate the average price of product
SELECT AVG(price) AS Average_price
FROM product;


-- AVG() => Calculate the average price of product with Condition
SELECT AVG(price) AS Average_Condition
FROM product
WHERE category = 'Accoseries' OR p_date > '2025-10-01';

-- MAX() & MIN() Price
SELECT MAX(price) AS Max_Price,
       MIN(price) AS Min_Price
FROM product;	   
