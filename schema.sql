DROP TABLE  IF EXISTS Books;

CREATE TABLE Books (
    Book_ID INT PRIMARY KEY,
    Title VARCHAR(255),
    Author VARCHAR(100),
    Genre VARCHAR(50),
    Published_Year INT,
    Price DECIMAL(10,2),
    Stock INT
);

SELECT * FROM Books;

DROP TABLE IF EXISTS customer;

CREATE TABLE Customer(
 customer_id INT PRIMARY KEY,
 name  VARCHAR(50),
 email VARCHAR(150),
 phone VARCHAR(20),
 city VARCHAR(100),
country VARCHAR(100)
);


SELECT * FROM customer;

CREATE TABLE Orders (
    Order_ID INT PRIMARY KEY,
    Customer_ID INT,
    Book_ID INT,
    Order_Date DATE,
    Quantity INT,
    Total_Amount DECIMAL(10,2)
);

SELECT * FROM Orders;


