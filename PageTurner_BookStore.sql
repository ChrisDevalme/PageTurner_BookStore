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
