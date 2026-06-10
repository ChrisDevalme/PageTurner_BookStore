USE bookstore;
SELECT COUNT(*) FROM books;

#Tier 1 - Querying a Single Table
#1. List every book's title and price, with the most expensive first.
SELECT title, price
FROM books
order by price DESC;

#2. Show the titles and publication years of all books published after the year 2000
SELECT title, publication_year
FROM books b
WHERE b.publication_year > 2000;

#3. List the full details of all customers from the USA
SELECT *
FROM customers
WHERE country = "USA";

#4. The marketing team wants to know which countries we have customers in. List each country only once.
SELECT DISTINCT country 
FROM customers;

#5. Show the 5 cheapest books (title and price)
SELECT title, price
FROM books
ORDER BY price 
LIMIT 5;

#6. Find every book whose title contains the word "Foundation".
SELECT * 
FROM books 
WHERE title LIKE '%Foundation%';

#7. List all books that are out of stock (stock quantity of 0).
SELECT *
FROM books
WHERE stock_quantity = 0;

#Tier 2 - Summarizing Data
#8. How many books does the store carry in total?
SELECT COUNT(*) AS `Total Books`
FROM books;

#9. What is the average price of a book? (Round it to 2 decimal places.)
SELECT ROUND(AVG(price), 2) AS `Average Price`
FROM books;

#10. What are the highest and lowest book prices in the store?
SELECT MAX(price) AS `Highest Price`, MIN(price) AS `Lowest Price` 
FROM books;

-- 11. How many books belong to each genre? Show the genre_id and the count. (Stretch
-- the moment you're comfortable: show the genre name instead of its id — that needs a
-- join, which is Tier 3.)

SELECT g.genre_id, g.name, COUNT(*) AS `Total Books`
FROM genres g
JOIN books b ON b.genre_id = g.genre_id
GROUP BY g.genre_id, g.name;

#12. What is the total stock quantity held in each genre?
SELECT g.genre_id, g.name, COUNT(*) AS `Total Books`, SUM(b.stock_quantity) as `Books In Stock`
FROM genres g
JOIN books b ON b.genre_id = g.genre_id
GROUP BY g.genre_id, g.name;

#13. List only the genres that contain more than 3 books.
SELECT g.genre_id, g.name, COUNT(*) AS `Total Books`, SUM(b.stock_quantity) as `Books In Stock`
FROM genres g
JOIN books b ON b.genre_id = g.genre_id
GROUP BY g.genre_id, g.name
HAVING COUNT(*) > 3;

#14. For each order status (Completed, Shipped, etc.), count how many orders have it.
SELECT status, COUNT(*) AS `Total Orders`
FROM orders
GROUP BY status;

#Tier 3 — Combining Tables with JOINs
-- 15. List each book title alongside its author's full name (first and last name). 
SELECT b.title, a.first_name, a.last_name
FROM books b
JOIN authors a ON a.author_id = b.author_id;

-- 16. List each book title alongside its genre name.
SELECT b.title, g.name AS `Genre Name`
FROM books b
JOIN genres g ON b.genre_id = g.genre_id;

-- 17. Show every order's order id, order date, and the customer's full name.
SELECT o.order_date, o.order_id, CONCAT(c.first_name, ' ', c.last_name) AS `Full Name`
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;

-- 18. Show each order item's book title, quantity, and unit price.
SELECT b.title AS `Book Title`, oi.quantity, oi.unit_price
FROM order_items oi
JOIN books b ON oi.book_id = b.book_id;

-- 19. List every author and how many books they have written. Authors with no books should still appear, showing a count of 0.
SELECT CONCAT(a.first_name, ' ', a.last_name) AS `Author Full Name`, COUNT(*) AS `Books Written`
FROM authors a
JOIN books b ON a.author_id = b.author_id
GROUP BY a.author_id, a.first_name, a.last_name;

-- 20. List every customer's full name and how many orders they have placed. Customers who have never ordered should still appear, showing 0.
SELECT CONCAT(c.first_name, ' ', c.last_name) AS `Full Name`, COUNT(o.order_id) As `Orders. Placed`
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id;

-- 21. For each book that has at least one review, show its title and its average rating (rounded to 1 decimal place).
SELECT b.title, ROUND(AVG(r.rating), 1) AS `Average Rating`
FROM books b
JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title;

# Tier 4 — Subqueries & Nested Questions. 
-- 22. Find all books priced above the average book price.
SELECT *, (SELECT ROUND(AVG(price), 2) FROM books) AS `Average Price`
FROM books
WHERE price > (SELECT AVG(price) FROM books);

-- 23. Find all books that have never been ordered (they appear in books but never in order_items).
SELECT *
FROM books
WHERE book_id NOT IN (SELECT book_id FROM order_items);

-- 24. Find all customers who have never placed an order.
SELECT *
FROM customers c
WHERE c.customer_ID NOT IN (SELECT customer_id FROM orders);

-- 25. Which book has the most total reviews? Show the title and the number of reviews.
SELECT b.title AS `Book Title`, count(*) AS Reviews
FROM books b
JOIN reviews r ON b.book_id = r.book_id
GROUP BY b.book_id, b.title
ORDER BY Reviews DESC
LIMIT 1;

-- 26. Which single book has sold the most total copies?
SELECT b.title, SUM(oi.quantity) AS `Total Copies Sold`
FROM books b
JOIN order_items oi ON b.book_id = oi.book_id
GROUP BY b.book_id, b.title
ORDER BY `Total Copies Sold` DESC
LIMIT 1;

-- 27. Show the total revenue generated by each genre, highest first.
SELECT g.name AS `Genre`,ROUND(SUM(oi.quantity * oi.unit_price), 2) AS `Total Revenue`
FROM genres g
JOIN books b ON g.genre_id = b.genre_id
JOIN order_items oi ON b.book_id = oi.book_id
GROUP BY g.genre_id, g.name
ORDER BY `Total Revenue` DESC;

-- 28. Show each customer's full name and total amount spent, highest spender first. (No customers with 0)
SELECT 
    CONCAT(c.first_name, ' ', c.last_name) AS `Full Name`,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS `Total Spent`
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY `Total Spent` DESC;

-- 29. Which author has the highest average review rating across all of their books?
SELECT 
    CONCAT(a.first_name, ' ', a.last_name) AS `Author Full Name`,
    ROUND(AVG(r.rating), 1) AS `Average Rating`
FROM authors a
JOIN books b ON a.author_id = b.author_id
JOIN reviews r ON b.book_id = r.book_id
GROUP BY a.author_id, a.first_name, a.last_name
ORDER BY `Average Rating` DESC
LIMIT 1;

-- 30. For each genre, find the most expensive book in that genre.
SELECT g.name AS `Genre`,b.title AS `Book Title`,b.price
FROM genres g
JOIN books b ON g.genre_id = b.genre_id
WHERE b.price = (
    SELECT MAX(b2.price)
    FROM books b2
    WHERE b2.genre_id = b.genre_id
)
ORDER BY g.name;