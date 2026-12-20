USE RetailReturnsDB;

-- Q1. Customers who have made returns using IN
SELECT customer_name
FROM Customers
WHERE customer_id IN (
    SELECT customer_id
    FROM Returns
);

-- Q2. Customers who have never made returns using NOT IN
SELECT customer_name
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Returns
);

-- Q3. Demonstrate the NULL problem with NOT IN
SELECT customer_name
FROM Customers
WHERE customer_id NOT IN (
    SELECT customer_id
    FROM Returns
    UNION
    SELECT NULL
);

-- Q4. Correct the NULL problem using NOT EXISTS
SELECT c.customer_name
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Returns r
    WHERE r.customer_id = c.customer_id
);

-- Q5. Stores with refunds greater than ANY other store refund total
SELECT
    s.store_name,
    SUM(f.refund_amount) AS total_refund
FROM Stores s
JOIN Returns r ON s.store_id = r.store_id
JOIN Refunds f ON r.return_id = f.return_id
GROUP BY s.store_id, s.store_name
HAVING SUM(f.refund_amount) > ANY (
    SELECT SUM(f2.refund_amount)
    FROM Stores s2
    JOIN Returns r2 ON s2.store_id = r2.store_id
    JOIN Refunds f2 ON r2.return_id = f2.return_id
    WHERE s2.region = s.region
    GROUP BY s2.store_id
);

-- Q6. Stores with refunds greater than ALL other stores in their region
SELECT
    s.store_name,
    SUM(f.refund_amount) AS total_refund
FROM Stores s
JOIN Returns r ON s.store_id = r.store_id
JOIN Refunds f ON r.return_id = f.return_id
GROUP BY s.store_id, s.store_name
HAVING SUM(f.refund_amount) > ALL (
    SELECT SUM(f2.refund_amount)
    FROM Stores s2
    JOIN Returns r2 ON s2.store_id = r2.store_id
    JOIN Refunds f2 ON r2.return_id = f2.return_id
    WHERE s2.region = s.region
      AND s2.store_id <> s.store_id
    GROUP BY s2.store_id
);

-- Q7. Nested subquery: products priced above the average product price
SELECT product_name, price
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);

-- Q8. Nested subquery: customers who returned the most expensive product
SELECT DISTINCT c.customer_name
FROM Customers c
JOIN Returns r ON c.customer_id = r.customer_id
WHERE r.product_id = (
    SELECT product_id
    FROM Products
    WHERE price = (
        SELECT MAX(price)
        FROM Products
    )
);