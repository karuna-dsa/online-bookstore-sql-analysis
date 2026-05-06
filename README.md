📊 Online Bookstore SQL Analysis

📌 Project Overview

This project analyzes an online bookstore dataset using SQL to extract insights about sales, customers, and books.

📂 Dataset

- Books.csv
- Customer.csv
- Orders.csv

🛠️ Tools Used

- SQL (PostgreSQL)

🔍 Analysis Performed

- Top-selling books
- Customer behavior analysis
- Revenue trends
- Order insights

📈 Sample Query

SELECT b.title, SUM(o.quantity) AS total_sold
FROM orders o
JOIN books b ON o.book_id = b.book_id
GROUP BY b.title
ORDER BY total_sold DESC;

🚀 Key Insights

- Identified most popular books
- Found high-value customers
- Analyzed sales trends

🔗 Connect with me
https://www.linkedin.com/in/karuna-singh-087477314
