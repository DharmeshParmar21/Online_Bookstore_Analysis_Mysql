-- Create Database
CREATE DATABASE OnlineBookstore;

use OnlineBookstore;

-- Create Tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books (
    Book_ID SERIAL PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price NUMERIC(10, 2),
    Stock INT
);
DROP TABLE IF EXISTS customers;
CREATE TABLE Customers (
    Customer_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100),
    Email VARCHAR(100),
    Phone VARCHAR(15),
    City VARCHAR(50),
    Country VARCHAR(150)
);
DROP TABLE IF EXISTS orders;
CREATE TABLE Orders (
    Order_ID SERIAL PRIMARY KEY,
    Customer_ID INT REFERENCES Customers(Customer_ID),
    Book_ID INT REFERENCES Books(Book_ID),
    Order_Date DATE,
    Quantity INT,
    Total_Amount NUMERIC(10, 2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

USE OnlineBookstore;
-- Import Data into Books Table

LOAD DATA LOCAL INFILE 'C:/Users/91868/OneDrive/Documents/Learning Data Analyst/MYSQL/Satish_sir/Project/Books.csv'
INTO TABLE Books
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'  -- Try this if '\r\n' didn't work
IGNORE 1 ROWS
(Book_ID, Title, Author, Genre, Published_Year, Price, Stock);


LOAD DATA LOCAL INFILE 'C:/Users/91868/OneDrive/Documents/Learning Data Analyst/MYSQL/Satish_sir/Project/Customers.csv'
INTO TABLE Customers
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(Customer_ID, Name, Email, Phone, City, Country);


LOAD DATA LOCAL INFILE 'C:/Users/91868/OneDrive/Documents/Learning Data Analyst/MYSQL/Satish_sir/Project/Orders.csv'
INTO TABLE Orders
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(Order_ID, Customer_ID, Book_ID, Order_Date, Quantity, Total_Amount);

-- 1) Retrieve all books in the "Fiction" genre:


select * from books where Genre = 'Fiction';


-- 2) Find books published after the year 1950:

select * from books where Published_Year > '1950';


-- 3) List all customers from the Canada:

SELECT * FROM Customers where  Country =  'Canada';

-- 4) Show orders placed in November 2023:

SELECT * FROM Orders
where Order_Date between  '2023-11-01' and  '2023-11-30';

-- 5) Retrieve the total stock of books available:

select sum(stock) from books;

-- 6) Find the details of the most expensive book:

select * from books order by price desc limit 1 ;

-- 7) Show all customers who ordered more than 1 quantity of a book:

select * from customers left join orders on customers.customer_id= orders.customer_id
where quantity > 1;

-- 8) Retrieve all orders where the total amount exceeds $20:

select * from orders where total_amount > 20;

-- 9) List all genres available in the Books table:

select distinct genre from books;

-- 10) Find the book with the lowest stock:

select * from books order by stock limit 5;

-- 11) Calculate the total revenue generated from all orders:

SELECT sum(Total_Amount) as Revenue FROM Orders;


-- Advance Questions : 

-- 1) Retrieve the total number of books sold for each genre:

select g.genre, sum(o.quantity) as Total_Number from books g  join orders o on g.Book_ID= o.Book_ID
group by g.genre;




-- 2) Find the average price of books in the "Fantasy" genre:

select genre, avg(price) as average_price  from books where genre='Fantasy';

-- 3) List customers who have placed at least 2 orders:

SELECT o.Customer_ID, c.Name, COUNT(o.Order_ID) AS order_count
FROM Orders o
JOIN Customers c ON o.Customer_ID = c.Customer_ID
GROUP BY o.Customer_ID, c.Name
HAVING COUNT(o.Order_ID) >= 2;



-- 4) Find the most frequently ordered book:

select book_id, count(order_id) as Order_Count from orders
group by book_id
order by Order_Count desc limit 1;




-- 5) Show the top 3 most expensive books of 'Fantasy' Genre :

select title, genre, price from books
where genre = 'Fantasy' order by price desc limit 3;

-- 6) Retrieve the total quantity of books sold by each author:

select b.author , sum(o.quantity) as total_books_sold
from orders o
join books b on o.book_id=b.book_id
group by b.author;  
 

-- 7) List the cities where customers who spent over $30 are located:

SELECT DISTINCT c.city, total_amount
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
WHERE o.total_amount > 30;




-- 8) Find the customer who spent the most on orders:

SELECT  c.Customer_id, c.Name, sum(o.total_amount) as Total_Spent
FROM orders o
JOIN customers c ON o.customer_id=c.customer_id
group by c.Customer_id, c.Name
order by Total_Spent desc;


 -- 9) Calculate the stock remaining after fulfilling all orders:

SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,  
	b.stock- COALESCE(SUM(o.quantity),0) AS Remaining_Quantity
FROM books b
LEFT JOIN orders o ON b.book_id=o.book_id
GROUP BY b.book_id ORDER BY b.book_id;





