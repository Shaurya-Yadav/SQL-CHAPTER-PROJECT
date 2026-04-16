-- Create the database
CREATE DATABASE Online_Bookstore;

-- Switch the database
\c OnlineBookstore;

DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
	Book_ID SERIAL PRIMARY KEY,
	Title VARCHAR(80),
	Author VARCHAR(80),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC(10,2),
	Stock INT
);
SELECT * FROM Books;

DROP TABLE IF EXISTS Costomers;
CREATE TABLE Customers(
	Customer_ID SERIAL PRIMARY KEY,
	Name VARCHAR(80),
	Email VARCHAR(80),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(110)
);


DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders(
	Order_ID SERIAL PRIMARY KEY,
	Customer_ID INT REFERENCES Customers(Customer_ID),
	Book_ID INT REFERENCES Books(Book_ID),
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

-- import data into Books Table
COPY Books(Book_ID, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'D:\SQL\Books.csv'
CSV HEADER;

-- Import data into Customers Table
COPY Customers(Customer_ID, Name, Email, Phone, City, Country)
FROM 'D:\SQL\Customers.csv'
CSV HEADER;

-- Import data into Orders Table
COPY Orders (Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount)
FROM 'D:\SQL\Orders.csv'
CSV HEADER;

-- 1) Retrives all books in the 'Fiction' Genre
SELECT * FROM Books
WHERE Genre = 'Fiction';

-- 2) Find the Books Published after year 1960
SELECT * FROM Books
WHERE Published_Year > 1960;

-- 3) List all the customers from the 'Canada'
SELECT * FROM Customers
WHERE Country = 'Canada';

-- 4) Show order placed in nov '2023'
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

-- 5) Retrives the total stocks of books available
SELECT SUM(stock) AS total_stock
FROM Books;

-- 6) Find the details of the most expensive book
SELECT * FROM Books ORDER BY price DESC LIMIT 1;

-- 7) Show all customer who Order more than 1 quantity of book
SELEC T * FROM orders
WHERE quantity > 1;

-- 8) Retrives all order where the total amount axceed the $20
SELECT * FROM orders
WHERE total_amount > 20;

-- 9) List all the genre available in the books table
SELECT DISTINCT genre FROM books;

-- 10) Find the book with the lowest stock
SELECT * FROM books
ORDER BY stock LIMIT 1;

-- 11) Calculate the total revenue generated from all order
SELECT SUM(total_amount) AS revenue
FROM orders;

-- Advance Question
-- 1) Retrives the total number of books sold for each genre
SELECT * FROM Orders;

SELECT b.Genre, SUM(o.quantity) As Total_book_sold
FROM Orders o
JOIN Books b ON o.Book_id = b.Book_id
GROUP BY b.Genre;

-- 2) Find the average price of books in the 'Fantasy' genre
SELECT AVG(price) AS Average_price
FROM Books
WHERE Genre = 'Fantasy';

-- 3) List Customer who have placed at least 2 orders
SELECT o.customer_id, c.name, COUNT(o.order_id) AS Order_count
FROM Orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(Order_id) >= 2;

-- 4) Find the most frequently Ordered book
SELECT o.Book_id, b.title, COUNT(o.order_id) AS Order_Count
FROM orders o
JOIN books b ON o.Book_id = b. book_id
GROUP BY o.book_id, b.title
ORDER BY Order_Count DESC LIMIT 1;

-- 5) Find the most expensive books of 'fantasy' Genre
SELECT * FROM books
WHERE genre = 'Fantasy'
ORDER BY price DESC LIMIT 3;

-- 6) Find the total Quantity of Books sold by each Other
SELECT b.author, SUM(o.quantity) AS Total_books_Sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.Author;

-- 7) List the cities where customers who spent over $30 are located
SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.total_amount > 30;

-- 8) Find the customer who spent the most on orders
SELECT c.customer_id, c.name, SUM(o.total_amount) AS Total_spent
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent DESC LIMIT 1;

-- 9) Calculate the stock remaining after fulfilling all order
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,
  b.stock - COALESCE(SUM(o.quantity),0) AS Remaining_quantity
FROM books b
LEFT JOIN orders o ON b.book_id = o.book_id
GROUP BY b.book_id ORDER BY b.book_id;

