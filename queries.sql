--Basic queries

--Retreive all books in the "Fiction" genre.
SELECT * FROM Books
WHERE genre='Fiction';

--Finds books published after the year 1950.
SELECT * FROM Books
WHERE published_year>1950;

--List all customers from the canada.
SELECT * FROM Customer
WHERE country='Israel';

--Show orders placed in November 2023.
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01'   AND  '2023-11-30';

--Retrieve the total stock of books available.
SELECT SUM(stock) AS total_stock FROM Books;


--Find the details of the most expensive book.
SELECT MAX(price) AS  Expensive_book FROM Books;

--Show all the customers who ordered more than 1 quantity of a book.
SELECT * FROM Orders
WHERE quantity>8;

--Retreive all orders where the total amount exceeds $20.
SELECT * FROM Orders
WHERE total_amount>20;

--List all genres available in the Books table.
SELECT DISTINCT genre FROM Books;

--Find the book with the lowest stock.
SELECT MIN(stock) AS Min_stock FROM Books;
SELECT * FROM Books ORDER BY stock LIMIT 1;
SELECT SUM(total_amount) AS revenue FROM Orders; 

--Advanced queries

--Retrieve the total number of books sold for each genre.
SELECT b.genre,SUM(o.quantity) AS total_sold_quantity
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY b.genre;

--Find the average price of books in the "fantasy" genre.
SELECT AVG(price) AS avg_fantasy
FROM Books
WHERE genre='Fantasy';

--List customers who have placed at least 2 orders.
SELECT  customer_id, COUNT(order_id) AS order_count
FROM Orders
GROUP BY customer_id
HAVING COUNT(order_id)>=2;

SELECT  o.customer_id, c.name, COUNT(order_id) AS order_count
FROM Orders o
JOIN customer c ON o.customer_id=c.customer_id
GROUP BY o.customer_id,c.name
HAVING COUNT(order_id)>=2;

--Show the top 3 most expensive books of 'fantasy' genre.
SELECT book_id, COUNT(order_id) AS order_count
FROM  Orders
GROUP BY book_id
ORDER BY order_count DESC LIMIT 1;
SELECT FROM Books
WHERE genre='Fantasy'
ORDER BY price DESC LIMIT 3;

--Retrieve the total quantity of books sold by each author.
SELECT b.author, SUM(o.quantity)  AS total_books_sold
FROM Orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.author;

--List the cities where customers spent over $30 are located.
SELECT  DISTINCT c.city,total_amount
FROM Orders o
JOIN Customer c ON o.customer_id=c.customer_id
WHERE o.total_amount>30;

--find the customer who spent the most the most on orders.
SELECT c.customer_id, c.name,SUM(o.total_amount) AS TOTAL_SPEND
FROM Orders o
JOIN Customer c ON o.customer_id=c.customer_id
GROUP BY c.customer_id,c.name
ORDER BY TOTAL_SPEND DESC;

--calculate the stock remaining after fulfilling all orders.
SELECT b.book_id,b.title,b.stock, COALESCE(SUM(quantity),0) AS order_quantity
FROM Books b
LEFT JOIN Orders o  ON b.book_id=o.book_id
GROUP BY b.book_id;



