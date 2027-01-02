USE classicmodels;

-- 1. Top 5 products by revenue
SELECT p.productCode, p.productName,
       ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS revenue
FROM products p
JOIN orderdetails od ON od.productCode = p.productCode
GROUP BY p.productCode, p.productName
ORDER BY revenue DESC
LIMIT 5;

-- 2. Month-wise sales
SELECT DATE_FORMAT(o.orderDate, '%Y-%m') AS sales_month,
       ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS monthly_sales
FROM orders o
JOIN orderdetails od ON od.orderNumber = o.orderNumber
GROUP BY DATE_FORMAT(o.orderDate, '%Y-%m')
ORDER BY sales_month;

-- 3. Customers with more than three orders (HAVING)
SELECT c.customerNumber,
       UPPER(c.customerName) AS customer_name,
       COUNT(o.orderNumber) AS total_orders
FROM customers c
JOIN orders o ON o.customerNumber = c.customerNumber
GROUP BY c.customerNumber, c.customerName
HAVING COUNT(o.orderNumber) > 3
ORDER BY total_orders DESC;

-- 4. Average basket value per city
-- Basket value is calculated per order, then averaged for each city.
SELECT c.city,
       ROUND(AVG(order_totals.basket_value), 2) AS average_basket_value
FROM customers c
JOIN (
    SELECT o.orderNumber, o.customerNumber,
           SUM(od.quantityOrdered * od.priceEach) AS basket_value
    FROM orders o
    JOIN orderdetails od ON od.orderNumber = o.orderNumber
    GROUP BY o.orderNumber, o.customerNumber
) AS order_totals ON order_totals.customerNumber = c.customerNumber
GROUP BY c.city
ORDER BY average_basket_value DESC;

-- 5. Orders without a payment record
-- IMPORTANT: classicmodels payments are linked to customers, not individual orders.
-- Therefore this query finds customers with orders but no payment records;
-- it cannot prove that a particular order is unpaid.
SELECT o.orderNumber, o.orderDate, c.customerNumber,
       CONCAT(c.contactFirstName, ' ', c.contactLastName) AS customer_name
FROM orders o
JOIN customers c ON c.customerNumber = o.customerNumber
LEFT JOIN payments p ON p.customerNumber = c.customerNumber
WHERE p.checkNumber IS NULL
ORDER BY o.orderDate;

-- 6. Customers with no orders
SELECT c.customerNumber, UPPER(c.customerName) AS customer_name,
       c.city
FROM customers c
LEFT JOIN orders o ON o.customerNumber = c.customerNumber
WHERE o.orderNumber IS NULL
ORDER BY c.customerNumber;

-- 7. Product-category revenue share
SELECT pl.productLine,
       ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS category_revenue,
       ROUND(
           100 * SUM(od.quantityOrdered * od.priceEach) /
           (SELECT SUM(quantityOrdered * priceEach) FROM orderdetails),
           2
       ) AS revenue_share_percent
FROM productlines pl
JOIN products p ON p.productLine = pl.productLine
JOIN orderdetails od ON od.productCode = p.productCode
GROUP BY pl.productLine
ORDER BY category_revenue DESC;

-- 8. Day with the highest sales
SELECT o.orderDate,
       ROUND(SUM(od.quantityOrdered * od.priceEach), 2) AS daily_sales,
       DATEDIFF(CURDATE(), o.orderDate) AS days_since_order
FROM orders o
JOIN orderdetails od ON od.orderNumber = o.orderNumber
GROUP BY o.orderDate
ORDER BY daily_sales DESC
LIMIT 1;

-- 9. Demonstrate NULL behaviour in COUNT(*), COUNT(column), SUM and AVG
-- LEFT JOIN keeps every customer, including customers without payment rows.
SELECT c.customerNumber,
       COUNT(*) AS joined_rows,
       COUNT(p.amount) AS non_null_payment_count,
       SUM(p.amount) AS total_payment,
       AVG(p.amount) AS average_payment,
       ROUND(IFNULL(SUM(p.amount), 0), 2) AS total_payment_zero_if_null
FROM customers c
LEFT JOIN payments p ON p.customerNumber = c.customerNumber
GROUP BY c.customerNumber
ORDER BY c.customerNumber;

-- WHERE vs HAVING example:
-- WHERE filters individual orders before grouping.
-- HAVING filters grouped customers after COUNT() is calculated.
SELECT c.customerNumber, c.customerName,
       COUNT(o.orderNumber) AS total_orders
FROM customers c
JOIN orders o ON o.customerNumber = c.customerNumber
WHERE o.status <> 'Cancelled'
GROUP BY c.customerNumber, c.customerName
HAVING COUNT(o.orderNumber) > 3;
