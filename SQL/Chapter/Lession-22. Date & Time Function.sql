SELECT * FROM product;

-- NOW() : Current Date and Time
SELECT NOW() AS Current_DateTime;

-- CURRENT_DATE() : Only Date
SELECT CURRENT_DATE AS CurrentDate

SELECT p_date, CURRENT_DATE, (CURRENT_DATE-p_date) AS days_difference
FROM product;

-- Extract parts of date
-- Extract the year, month, date from the p_date column
SELECT product_name,
       EXTRACT(YEAR FROM p_date) AS years,
	   EXTRACT(MONTH FROM p_date) AS months,
	   EXTRACT(DAY FROM p_date) AS days
FROM product;	   

-- AGE() Calculate age between date
-- Calculate the time difference between p_date and today's date
SELECT product_name, p_date, CURRENT_DATE,
	AGE(CURRENT_DATE, p_date) AS Calculate
FROM product;	

-- TO_CHAR() : Formate Date as String
-- Formate p_date as custom formate (DD-MON-YYYY)
SELECT product_name,
     TO_CHAR(p_date, 'DD-MON-YYYY') AS formate_changed
FROM product;	 

-- DATE_PART() : Get Specific Date Part
-- Extract the Day of week from p_date
SELECT product_name, p_date,
    DATE_PART('DOW', p_date) AS days_week
FROM product;	

-- DATE_TRUNC() : Truncate Date to precision
-- Truncate p_date to start of the month
SELECT product_name, p_date,
     DATE_TRUNC('month', p_date) AS months_start
FROM product;	 

-- INTERVAL : Add or Substract time Intervals
-- Add 10 day og p_date
SELECT product_name, p_date,
    p_date + INTERVAL '10 DAYS' AS new_date
FROM product;	

-- CURRENT_TIME() : Get Current Time
-- Retrives only the current time
SELECT CURRENT_TIME AS TheCurrent_Time;

-- TO_DATE() : Convert string to date
-- Convert a string to a date formate
SELECT TO_DATE('13-04-2026', 'DD-MM-YYYY') AS The_Date;