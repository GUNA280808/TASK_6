CREATE DATABASE online_sales;
USE online_sales;
CREATE TABLE orders (
    order_id INT,
    order_date DATE,
    amount DECIMAL(10,2),
    product_id INT
);
INSERT INTO orders (order_id, order_date, amount, product_id) VALUES
(1, '2024-01-05', 250.00, 101),
(2, '2024-01-12', 400.00, 102),
(3, '2024-02-07', 300.00, 103),
(4, '2024-02-18', 150.00, 101),
(5, '2024-03-03', 500.00, 104),
(6, '2024-03-15', 200.00, 102),
(7, '2024-03-25', 350.00, 105),
(8, '2024-04-05', 450.00, 103),
(9, '2024-04-10', 600.00, 104),
(10, '2024-05-01', 700.00, 102),
(11, '2024-05-20', 250.00, 101),
(12, '2024-06-14', 900.00, 105),
(13, '2024-06-28', 500.00, 104),
(14, '2024-07-02', 300.00, 103),
(15, '2024-07-18', 650.00, 102);

SELECT * FROM orders;

SELECT 
    YEAR(order_date) AS order_year,
    EXTRACT(MONTH FROM order_date) AS order_month,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY YEAR(order_date), EXTRACT(MONTH FROM order_date)
ORDER BY order_year, order_month;

SELECT 
    YEAR(order_date) AS order_year,
    MONTHNAME(order_date) AS month_name,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY YEAR(order_date), MONTHNAME(order_date)
ORDER BY order_year, STR_TO_DATE(month_name, '%M');

SELECT 
    YEAR(order_date) AS order_year,
    MONTHNAME(order_date) AS month_name,
    SUM(amount) AS total_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
WHERE YEAR(order_date) = 2024
GROUP BY YEAR(order_date), MONTHNAME(order_date)
ORDER BY STR_TO_DATE(month_name, '%M');

SELECT 
    YEAR(order_date) AS order_year,
    MONTHNAME(order_date) AS month_name,
    SUM(amount) AS total_revenue
FROM orders
GROUP BY YEAR(order_date), MONTHNAME(order_date)
ORDER BY total_revenue DESC
LIMIT 3;

SELECT 
    YEAR(order_date) AS order_year,
    SUM(amount) AS yearly_revenue,
    COUNT(DISTINCT order_id) AS yearly_orders
FROM orders
GROUP BY YEAR(order_date)
ORDER BY order_year;

SELECT 
    YEAR(order_date) AS order_year,
    MONTHNAME(order_date) AS month_name,
    FORMAT(SUM(amount), 2) AS formatted_revenue,
    COUNT(DISTINCT order_id) AS total_orders
FROM orders
GROUP BY YEAR(order_date), MONTHNAME(order_date)
ORDER BY order_year, STR_TO_DATE(month_name, '%M');
