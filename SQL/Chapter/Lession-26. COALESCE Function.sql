SELECT * FROM product;

ALTER TABLE product
DROP COLUMN discount_price;

ALTER TABLE product
ADD COLUMN discount_price NUMERIC(10,2);

UPDATE product
SET discount_price = NULL
WHERE product_name IN ('Mobile', 'Computer');

UPDATE product
SET discount_price = price*0.7
WHERE product_name NOT IN ('Mobile', 'Computer');

SELECT product_name,
       COALESCE(discount_price, price) AS final_price
FROM product;	   