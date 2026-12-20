USE RetailReturnsDB;

-- Q1. Products with return rate above 10 percent
SELECT
    p.product_name,
    SUM(s.quantity) AS total_sold,
    COUNT(r.return_id) AS total_returns,
    ROUND(COUNT(r.return_id) * 100.0 /
        NULLIF(SUM(s.quantity),0),2) AS return_rate
FROM Products p
LEFT JOIN Sales s ON p.product_id = s.product_id
LEFT JOIN Returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name
HAVING return_rate > 10;

-- Q2. Customers with returns but no refund
SELECT DISTINCT
    c.customer_id,
    c.customer_name
FROM Customers c
JOIN Returns r ON c.customer_id = r.customer_id
LEFT JOIN Refunds f ON r.return_id = f.return_id
WHERE f.refund_id IS NULL;

-- Q3. Stores with the highest refund value
SELECT
    s.store_name,
    SUM(f.refund_amount) AS total_refund
FROM Stores s
JOIN Returns r ON s.store_id = r.store_id
JOIN Refunds f ON r.return_id = f.return_id
GROUP BY s.store_id, s.store_name
ORDER BY total_refund DESC;

-- Q4. Employees and their managers
SELECT
    e.employee_name AS employee,
    m.employee_name AS manager
FROM Employees e
LEFT JOIN Employees m ON e.manager_id = m.employee_id;

-- Q5. Stores with no returns
SELECT
    s.store_name
FROM Stores s
LEFT JOIN Returns r ON s.store_id = r.store_id
WHERE r.return_id IS NULL;

-- Q6. Total number of returns by product
SELECT
    p.product_name,
    COUNT(r.return_id) AS return_count
FROM Products p
LEFT JOIN Returns r ON p.product_id = r.product_id
GROUP BY p.product_id, p.product_name;

-- Q7. Total refunds by region
SELECT
    s.region,
    SUM(f.refund_amount) AS total_refund
FROM Stores s
JOIN Returns r ON s.store_id = r.store_id
JOIN Refunds f ON r.return_id = f.return_id
GROUP BY s.region;

-- Q8. Customers with more than one return
SELECT
    c.customer_name,
    COUNT(r.return_id) AS return_count
FROM Customers c
JOIN Returns r ON c.customer_id = r.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(r.return_id) > 1;

-- Q9. Returns with no feedback
SELECT
    r.return_id,
    r.return_reason
FROM Returns r
LEFT JOIN ReturnFeedback f ON r.return_id = f.return_id
WHERE f.feedback_id IS NULL;

-- Q10. All stores and their return counts
SELECT
    s.store_name,
    COUNT(r.return_id) AS return_count
FROM Stores s
LEFT JOIN Returns r ON s.store_id = r.store_id
GROUP BY s.store_id, s.store_name;