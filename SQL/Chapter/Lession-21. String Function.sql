SELECT * FROM product;

-- Convert UPPER() all category column
SELECT UPPER(category) AS Capital_Category
FROM product;

-- Convert LOWER() all category column
SELECT LOWER(category) AS Lower_Category
FROM product;

-- Join product and category text with hypen
SELECT CONCAT(product_name, '-', price) AS Concatinate
FROM product;

-- Extract the first 4 charector from category
SELECT SUBSTRING(category, 1,4) AS Short_Name
FROM product;

-- Count Length of product_name
SELECT product_name, LENGTH(product_name) AS Count_Len
FROM product;

-- Remove leading and trailing Spaces From string
SELECT TRIM('       Radhey	') AS Remove_Spacess;
SELECT LENGTH(TRIM('       Radhey	')) AS Remove_Spacess;
SELECT LENGTH('       Radhey	') AS Remove_Spacess;

-- Replace the word "tch" with "kel" In Product
SELECT REPLACE(product_name, 'tch', 'kel') AS Word_Replace
FROM product;

-- Get the first 3 charector from category
SELECT LEFT(category, 3) AS Left_word
FROM product;

SELECT RIGHT(category, 3) AS Left_word
FROM product;
