USE RetailReservationDB;

-- Q1. Products with stock below their category average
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

-- Q2. CTE: Rank products by sales within each category
WITH ProductSales AS (
    SELECT
        p.product_id,
        p.product_name,
        p.category,
        COALESCE(SUM(oi.quantity), 0) AS total_sold
    FROM Products p
    LEFT JOIN Order_Items oi
        ON p.product_id = oi.product_id
    GROUP BY
        p.product_id,
        p.product_name,
        p.category
),
RankedProducts AS (
    SELECT
        product_id,
        product_name,
        category,
        total_sold,
        ROW_NUMBER() OVER (
            PARTITION BY category
            ORDER BY total_sold DESC, product_id
        ) AS product_rank
    FROM ProductSales
)
SELECT *
FROM RankedProducts
WHERE product_rank <= 3
ORDER BY category, product_rank;


-- Q3. Monthly sales for each product
WITH MonthlySales AS (
    SELECT
        p.product_id,
        p.product_name,
        DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS monthly_sales
    FROM Products p
    JOIN Order_Items oi
        ON p.product_id = oi.product_id
    JOIN Orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Completed'
    GROUP BY
        p.product_id,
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