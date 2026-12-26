select * from netflix_customer;


-- ======================================================
-- Q1. What is the total number of customers?
-- ======================================================
SELECT COUNT(*) AS total_customers
FROM netflix_customer;


-- ======================================================
-- Q2. How many active customers are there?
-- ======================================================
SELECT COUNT(*) AS active_customers
FROM netflix_customer
WHERE "Account_Status" = 'Active';


-- ======================================================
-- Q3. How many customers by subscription plan?
-- ======================================================
SELECT "Subscription_Plan", 
       COUNT(*) AS total_customers
FROM netflix_customer
GROUP BY "Subscription_Plan"
ORDER BY total_customers DESC;


-- ======================================================
-- Q4. What is the revenue by subscription plan?
-- ======================================================
SELECT "Subscription_Plan",
       SUM("Customer_Revenue") AS total_revenue
FROM netflix_customer
GROUP BY "Subscription_Plan"
ORDER BY total_revenue DESC;


-- ======================================================
-- Q5. What are the most popular genres?
-- ======================================================
SELECT "Genre",
       COUNT(*) AS total_customers
FROM netflix_customer
GROUP BY "Genre"
ORDER BY total_customers DESC;


-- ======================================================
-- Q6. What is the country wise customers count?
-- ======================================================
SELECT "Country",
       COUNT(*) AS total_customers
FROM netflix_customer
GROUP BY "Country"
ORDER BY total_customers DESC;


-- ======================================================
-- Q7. What is the device usage distribution?
-- ======================================================
SELECT "Device",
       COUNT(*) AS total_customers
FROM netflix_customer
GROUP BY "Device"
ORDER BY total_customers DESC;


-- ======================================================
-- Q8. What is the average watch hours by subscription plan?
-- ======================================================
SELECT "Subscription_Plan",
       ROUND(AVG("Watch_Hours")::numeric, 2) AS avg_watch_hours
FROM netflix_customer
GROUP BY "Subscription_Plan"
ORDER BY avg_watch_hours DESC;


-- ======================================================
-- Q9. Who are the top 10 customers by revenue?
-- ======================================================
SELECT "Customer_ID",
       "Customer_Name",
       "Customer_Revenue"
FROM netflix_customer
ORDER BY "Customer_Revenue" DESC
LIMIT 10;


-- ======================================================
-- Q10. What is the count of Movie vs TV Show?
-- ======================================================
SELECT "Content_Type",
       COUNT(*) AS total_customers
FROM netflix_customer
GROUP BY "Content_Type"
ORDER BY total_customers DESC;


-- ======================================================
-- Q11. What is the average rating by genre?
-- ======================================================
SELECT "Genre",
       ROUND(AVG("Avg_Rating")::numeric, 2) AS Avg_rating
FROM netflix_customer
GROUP BY "Genre"
ORDER BY avg_rating DESC;


-- ======================================================
-- Q12. What is the account status distribution?
-- ======================================================
SELECT "Account_Status",
       COUNT(*) AS total_customers
FROM netflix_customer
GROUP BY "Account_Status"
ORDER BY total_customers DESC;