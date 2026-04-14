SELECT * FROM product;

SELECT product_name, quantity,
      CASE
	     WHEN quantity >= 10 THEN 'In Stock'
		 WHEN quantity <=9 AND quantity >= 5 THEN 'Limited Stock'
		 ELSE 'Out of Stock Soon'
	END AS Stock_Status
FROM product;	


SELECT * FROM product;

SELECT product_name, category,
     CASE
	     WHEN category LIKE 'Ele%' THEN 'Electronic_Item'
	  ELSE 'Accoseries_Item'
	  END AS category_type
FROM product;	