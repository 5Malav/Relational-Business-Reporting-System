/*
show tables;
DESCRIBE Customers;
DESCRIBE Orders;
DESCRIBE Products;
DESCRIBE OrderItems;
*/

-- select Count(*) as total_clients from Customers;

-- select Count(*) as product from Products;

-- select Count(*) as product from Orders;

-- select STATUS, Count(*) from Orders GROUP BY status;

-- select Count(*) as product from OrderItems;

-- SELECT COUNT(*) AS total_payments FROM Payments;

-- SELECT status, COUNT(*) FROM Payments GROUP BY status;

-- SELECT SUM(amount) AS total_revenue FROM Payments;

-- =========================================
-- Query 1: Total Revenue
-- What it does: Calculates total money received from completed payments
-- How it works: SUM(amount) adds all amounts in Payments table where status is 'Completed'
-- =========================================
/*
select SUM(amount) AS total_revenue
from Payments WHERE status='Completed';
*/

-- ============================================================
-- Query 2: Total Revenue Per Month
-- What it does: Shows revenue grouped by month
-- Step by Step:
-- 1. DATE_FORMAT(payment_date, '%Y-%m') → extracts month from date
-- 2. SUM(amount) → totals revenue per month
-- 3. GROUP BY month → groups rows by month
-- 4. ORDER BY month → sorts results chronologically
-- ============================================================

/*
select DATE_FORMAT(payment_date, '%Y-%m') as Month,
SUM(amount) as Monthly_Revenue
from Payments where status= 'Completed'
GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
Order BY Month;
*/

-- ============================================================
-- Query 3: Total Orders Per Customer
-- What it does: Counts how many orders each customer placed
-- Step by Step:
-- 1. JOIN Customers with Orders → match orders to customers
-- 2. COUNT(o.order_id) → counts orders per customer
-- 3. GROUP BY c.customer_id → groups results per customer
-- 4. ORDER BY total_orders DESC → shows most active customers first
-- Optimization: Index Orders(customer_id)
-- ============================================================

/*
SELECT c.name,count(o.order_id) as Total_orders
from Customers c
JOIN Orders o on c.customer_id = o.customer_id
GROUP BY c.customer_id
ORDER BY total_orders desc;
*/

-- ============================================================
-- Query 4: Total Revenue Per Customer
-- What it does: Shows total money spent per customer
-- Step by Step:
-- 1. JOIN Customers → Orders → Payments
-- 2. SUM(p.amount) → total spent per customer
-- 3. WHERE p.status='Completed' → ignore pending payments
-- 4. GROUP BY customer → aggregate per customer
-- Optimization: Index Payments(order_id, status)

/*
select c.customer_id,c.name,sum(p.amount) as money_spent
from Customers c 
JOIN Orders o ON c.customer_id=o.customer_id
JOIN Payments p on o.order_id = p.order_id
where p.status='Completed' 
GROUP BY c.customer_id,c.name
order BY money_spent desc;
*/

-- ============================================================
-- Query 5: Top 5 Products by Quantity Sold
-- What it does: Shows which products sold most units
-- Step by Step:
-- 1. JOIN Products → OrderItems
-- 2. SUM(oi.quantity) → total units sold per product
-- 3. GROUP BY product → aggregate
-- 4. ORDER BY total_sold DESC → most sold first
-- 5. LIMIT 5 → top 5 only
-- Optimization: Index OrderItems(product_id)
-- ============================================================

/*
SELECT p.name , sum(o.quantity) as total_sold
from Products p join OrderItems o on p.product_id=o.product_id
group by p.name ORDER BY total_sold desc;
*/

-- ============================================================
-- Query 6: Category-Wise Sales Revenue
-- What it does: Revenue per product category
-- Step by Step:
-- 1. JOIN Products → OrderItems → Orders → Payments
-- 2. SUM(oi.quantity * oi.unit_price) → total revenue
-- 3. WHERE p.status='Completed' → only completed payments
-- 4. GROUP BY category → aggregate by category
-- ============================================================

/*
select pr.category,sum(oi.quantity*oi.unit_price) as category_revenue
from Products pr join OrderItems oi on pr.product_id=oi.product_id
join Orders o ON oi.order_id=o.order_id
join Payments p on o.order_id=p.order_id
group by pr.category ORDER BY category_revenue desc;
*/

-- ============================================================
-- Query 7: Average Order Value
-- What it does: Average amount spent per order
-- Step by Step:
-- 1. AVG(amount) → calculates average payment amount
-- 2. WHERE status='Completed' → only include completed payments
-- Optimization: Index Payments(status)
-- ============================================================

/*
select avg(amount) as Average_order_value
from Payments WHERE status ='Completed';
*/

-- ============================================================
-- Query 8: Customers with No Orders
-- What it does: Lists customers who never placed an order
-- Step by Step:
-- 1. LEFT JOIN Orders → get all customers
-- 2. WHERE o.order_id IS NULL → filter those without orders
-- ============================================================

/*
select c.name from Customers c LEFT JOIN Orders o
on c.customer_id = o.customer_id
where o.order_id IS NULL
*/

-- ============================================================
-- Query 9: Pending Payments
-- What it does: List orders with payments not yet completed
-- Step by Step:
-- 1. JOIN Orders → Customers → Payments
-- 2. WHERE p.status='Pending' → filter pending payments
-- Optimization: Index Payments(status)
-- ============================================================

/*
select o.order_id,c.name as Customer_Name,p.amount
from Orders o join Customers c on o.customer_id=c.customer_id
JOIN Payments p on o.order_id = p.order_id
where p.status = 'Pending';
*/

-- ============================================================
-- Query 10: High Value Customers (CASE)
-- What it does: Segments customers into High/Medium/Low spenders
-- Step by Step:
-- 1. JOIN Customers → Orders → Payments
-- 2. SUM(p.amount) → total spent per customer
-- 3. CASE → assign segment based on total
-- 4. GROUP BY customer
-- Optimization: Index Orders.customer_id, Payments.order_id
-- ============================================================
/*
select c.name,
    sum(p.amount) as total_spent,
    CASE
        when sum(p.amount)>20000 THEN 'High'
        when sum(p.amount) BETWEEN 2000 and 20000 THEN 'Medium'
        ELSE 'Low'
    END AS 'customer_segment'

from Customers c
join orders o on c.customer_id=o.customer_id
join Payments p on o.order_id=p.order_id
where p.status = 'Completed'
group by c.customer_id,c.name
ORDER BY total_spent desc;
*/

-- ============================================================
-- Query 11: Products Never Sold
-- What it does: Finds products that have never been purchased
-- Step by Step:
-- 1. LEFT JOIN Products → OrderItems
-- 2. WHERE oi.order_id IS NULL → products with no order items
-- Optimization: Index OrderItems(product_id), LEFT JOIN + IS NULL for anti-join
-- ============================================================

/*
select p.name,p.product_id
from Products p
LEFT JOIN OrderItems o on p.product_id = o.product_id
WHERE o.order_id is null;
*/

-- ============================================================
-- Query 12: Top 5 Customers by Total Quantity Purchased
-- What it does: Shows customers buying the most units overall
-- Step by Step:
-- 1. JOIN Customers → Orders → OrderItems
-- 2. SUM(oi.quantity) → total units per customer
-- 3. GROUP BY customer
-- 4. ORDER BY total_quantity DESC
-- 5. LIMIT 5 → top 5 customers
-- ============================================================

/*
SELECT c.name, SUM(oi.quantity) AS total_quantity
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id
JOIN OrderItems oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.name
ORDER BY total_quantity DESC
LIMIT 5;
*/

-- ============================================================
-- Query 13: Customers With Highest Number of Pending Orders
-- What it does: Lists customers with most unpaid orders
-- Step by Step:
-- 1. JOIN Customers → Orders → Payments
-- 2. Filter Payments.status = 'Pending'
-- 3. COUNT(*) → number of pending orders per customer
-- 4. ORDER BY pending_orders DESC → highest first
-- ============================================================
/*
SELECT c.name,count(*) as pending_orders
from Customers c
join Orders o on c.customer_id = o.customer_id
join Payments p on o.order_id=p.order_id
where p.status = 'Pending'
group by c.customer_id,c.name
ORDER BY pending_orders desc;
*/
-- ============================================================
-- Query 14: Cumulative Revenue Over Time
-- What it does: Tracks revenue accumulation day by day
-- Step by Step:
-- 1. Filter Payments by status = 'Completed'
-- 2. Use SUM(amount) OVER (ORDER BY payment_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) → running total
-- 3. Returns cumulative revenue per payment date
-- ============================================================

/*
select payment_date,
sum(amount) OVER (ORDER BY payment_date ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)
as cumulative_revenue
from Payments
where status = 'Completed'
*/

-- ============================================================
-- Query 15: Customers Who Bought All Products in a Category
-- What it does: Finds customers who purchased every product in 'Electronics'
-- Step by Step:
-- 1. JOIN Customers → Orders → OrderItems → Products
-- 2. Filter Products by category = 'Electronics'
-- 3. COUNT(DISTINCT p.product_id) → number of unique products bought by each customer
-- 4. HAVING count = total products in category → ensures they bought all
-- ============================================================

/*
select c.name from Customers c
join Orders o on c.customer_id = o.customer_id
join OrderItems oi on o.order_id = oi.order_id
join Products p on oi.product_id=p.product_id
GROUP BY c.customer_id,c.name
having count(DISTINCT p.product_id) = (
    select count(*) from products where category = 'Electronics'
)
*/

-- ============================================================
-- Query 16: Orders with Highest Total Value
-- What it does: Top 10 orders by total value
-- Step by Step:
-- 1. JOIN Orders → OrderItems
-- 2. SUM(oi.quantity * oi.unit_price) → total value per order
-- 3. ORDER BY order_total DESC
-- 4. LIMIT 10 → only top 10 orders
-- ============================================================

/*
select o.order_id,
sum(oi.quantity*oi.unit_price) as order_total from Orders o
JOIN OrderItems oi on o.order_id = oi.order_id
group by o.order_id
order by order_total desc
limit 10;
*/

-- ============================================================
-- Query 17: Average Quantity per Product
-- What it does: Average units sold per product per order
-- Step by Step:
-- 1. JOIN Products → OrderItems
-- 2. AVG(oi.quantity) → average quantity per product
-- ============================================================
/*
select p.name,avg(o.quantity) as avg_quantity_per_product
FROM Products p join OrderItems o on p.product_id=o.product_id
group by p.product_id,p.name
order by avg_quantity_per_product desc;
*/

-- ============================================================
-- Query 18: Total Revenue by Payment Method
-- What it does: Shows which payment methods bring most revenue
-- Step by Step:
-- 1. GROUP BY payment_method
-- 2. SUM(amount) → total revenue per method
-- 3. ORDER BY revenue DESC
-- ============================================================

/*
select payment_method,sum(amount) as Total_Revenue
from Payments
where status = 'Completed'
group by payment_method
order by Total_Revenue desc;
*/

-- ============================================================
-- Query 19: Stock Alert — Products Low in Stock
-- What it does: Lists products with stock less than 5
-- Step by Step:
-- 1. Filter Products with stock_quantity < 50
-- 2. ORDER BY stock_quantity ASC → lowest stock first
-- ============================================================
/*
SELECT name, category, stock_quantity
FROM Products
WHERE stock_quantity < 50
ORDER BY stock_quantity ASC;
*/

-- ============================================================
-- Query 20: Orders with Multiple Products
-- What it does: Find orders containing more than 3 different products
-- Step by Step:
-- 1. JOIN Orders → OrderItems
-- 2. COUNT(DISTINCT oi.product_id) → number of unique products per order
-- 3. HAVING product_count > 2 → filter orders
-- Optimization: Index OrderItems(order_id)
-- ============================================================

/*
SELECT o.order_id,
       COUNT(DISTINCT oi.product_id) AS product_count
FROM Orders o
JOIN OrderItems oi ON o.order_id = oi.order_id
GROUP BY o.order_id
HAVING product_count > 2;
*/

-- ============================================================
-- Query 21: Average Order Value Per Customer
-- What it does: Shows average money spent per order per customer
-- Step by Step:
-- 1. JOIN Customers → Orders → Payments
-- 2. AVG(p.amount) → average payment per customer
-- 3. Filter completed payments
-- ============================================================

/*
SELECT c.name,avg(p.amount) as avg_order_value
from Customers c 
join Orders o on c.customer_id = o.customer_id
join Payments p on o.order_id=p.order_id
WHERE p.status='Completed'
group by c.customer_id,c.name
order by avg_order_value desc;
*/

-- ============================================================
-- Query 22: Monthly Category Revenue Trend
-- What it does: Revenue per category per month
-- Step by Step:
-- 1. Extract month from payment_date
-- 2. JOIN Products → OrderItems → Orders → Payments
-- 3. SUM(oi.quantity * oi.unit_price) → revenue per category per month
-- 4. GROUP BY month, category
-- 5. ORDER BY month for timeline
-- ============================================================

/*
select date_format(p.payment_date,'%y-%m') as month,
pr.category, sum(oi.quantity*oi.unit_price) as revenue
from OrderItems oi
join Orders o on oi.order_id = o.order_id
join Payments p on o.order_id = p.order_id
join Products pr on oi.product_id = pr.product_id

where p.status = 'Completed'
GROUP BY month,pr.category
ORDER BY month,revenue desc;
*/

-- ============================================================
-- Query 23: Top 3 Customers by Monthly Spending
-- What it does: Shows 3 highest-spending customers per month
-- Step by Step:
-- 1. DATE_FORMAT(p.payment_date, '%Y-%m') → extract month
-- 2. JOIN Customers → Orders → Payments → get customer payments
-- 3. SUM(p.amount) → total spent per customer per month
-- 4. RANK() OVER (PARTITION BY month ORDER BY SUM(p.amount) DESC) → rank customers per month
-- 5. HAVING rank <= 3 → keep top 3 per month
-- Optimization: Index Payments(payment_date, status), Orders(customer_id)
-- ============================================================

/*
SELECT month, customer_name, total_spent, `rank`
FROM (
    SELECT DATE_FORMAT(p.payment_date, '%Y-%m') AS month,
           c.name AS customer_name,
           SUM(p.amount) AS total_spent,
           RANK() OVER (PARTITION BY DATE_FORMAT(p.payment_date, '%Y-%m') 
                        ORDER BY SUM(p.amount) DESC) AS `rank`
    FROM Customers c
    JOIN Orders o ON c.customer_id = o.customer_id
    JOIN Payments p ON o.order_id = p.order_id
    WHERE p.status = 'Completed'
    GROUP BY month, c.customer_id, c.name
) t
WHERE `rank` <= 3
ORDER BY month, `rank`;
*/
