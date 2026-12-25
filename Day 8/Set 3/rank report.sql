USE RetailDB;

-- SAMPLE SALES DATA
INSERT INTO Orders
(order_id, customer_id, order_date, total_amount)
VALUES
(2, 1002, '2026-10-05', 52000),
(3, 1003, '2026-10-15', 6500),
(4, 1004, '2026-11-05', 54000),
(5, 1005, '2026-11-20', 8500),
(6, 1006, '2026-12-05', 70000);

INSERT INTO OrderLines
(order_id, product_id, quantity, price)
VALUES
(2, 301, 1, 50000),
(2, 302, 4, 500),
(3, 303, 1, 1500),
(3, 304, 1, 4000),
(4, 301, 1, 50000),
(4, 303, 1, 1500),
(4, 302, 5, 500),
(5, 304, 1, 4000),
(5, 305, 1, 7000),
(6, 301, 1, 50000),
(6, 305, 2, 7000);


-- TASK 2: CORRELATED SUBQUERY
-- Products whose stock is below category average

SELECT
    p.product_id,
    p.product_name,
    p.category,
    p.stock

FROM Products p

WHERE p.stock < (
    SELECT AVG(p2.stock)
    FROM Products p2
    WHERE p2.category = p.category
);


-- TASK 3: CTE AND ROW_NUMBER
-- Rank products by sales within each category

WITH ProductSales AS
(
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        SUM(ol.quantity) AS total_sales

    FROM Products p

    JOIN OrderLines ol
    ON p.product_id = ol.product_id

    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),

RankedProducts AS
(
    SELECT
        product_id,
        product_name,
        category,
        total_sales,

        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_sales DESC, product_id
        ) AS sales_rank

    FROM ProductSales
)

SELECT *
FROM RankedProducts
WHERE sales_rank <= 3
ORDER BY category, sales_rank;


-- TASK 4: MONTH-ON-MONTH SALES
-- Using LAG and LEAD

WITH MonthlySales AS
(
    SELECT
        ol.product_id,
        p.product_name,

        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,

        SUM(ol.quantity * ol.price) AS monthly_sales

    FROM OrderLines ol

    JOIN Orders o
    ON ol.order_id = o.order_id

    JOIN Products p
    ON ol.product_id = p.product_id

    GROUP BY
        ol.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m')
)

SELECT
    product_id,
    product_name,
    sales_month,
    monthly_sales,

    LAG(monthly_sales) OVER (
        PARTITION BY product_id
        ORDER BY sales_month
    ) AS previous_month_sales,

    LEAD(monthly_sales) OVER (
        PARTITION BY product_id
        ORDER BY sales_month
    ) AS next_month_sales,

    monthly_sales -
    LAG(monthly_sales) OVER (
        PARTITION BY product_id
        ORDER BY sales_month
    ) AS month_on_month_change

FROM MonthlySales

ORDER BY product_id, sales_month;


-- FINAL REPORTS

SELECT * FROM Products;
SELECT * FROM Orders;
SELECT * FROM OrderLines;
