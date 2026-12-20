USE BankLoanDB;

-- Q1. Customers whose total loan exposure exceeds
-- the average loan exposure of their branch (correlated subquery)
SELECT c.customer_id,c.customer_name,
       SUM(l.loan_amount) AS total_exposure
FROM customers c
JOIN loans l ON c.customer_id=l.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING SUM(l.loan_amount) >
(
    SELECT AVG(branch_total)
    FROM (
        SELECT SUM(l2.loan_amount) AS branch_total
        FROM loans l2
        WHERE l2.branch_id=l.branch_id
        GROUP BY l2.customer_id
    ) AS branch_average
);

-- Q2. Uncorrelated subquery: loans above overall average
SELECT loan_id,loan_amount
FROM loans
WHERE loan_amount >
(SELECT AVG(loan_amount) FROM loans);

-- Q3. Customers with loans but no repayment in last 60 days
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM loans l
    WHERE l.customer_id=c.customer_id
)
AND NOT EXISTS (
    SELECT 1
    FROM loans l
    JOIN repayments r ON l.loan_id=r.loan_id
    WHERE l.customer_id=c.customer_id
      AND r.payment_status='Paid'
      AND r.payment_date >= DATE_SUB('2026-12-20',INTERVAL 60 DAY)
);

-- Q4. Branches whose highest loan is greater than
-- bank-wide average of branch maximum loans
SELECT branch_name
FROM branches
WHERE branch_id IN (
    SELECT branch_id
    FROM loans
    GROUP BY branch_id
    HAVING MAX(loan_amount) >
    (
        SELECT AVG(max_loan)
        FROM (
            SELECT MAX(loan_amount) AS max_loan
            FROM loans
            GROUP BY branch_id
        ) AS branch_maximums
    )
);

-- Q5. Correlated subquery: customers with exposure
-- higher than their branch's average customer exposure
SELECT c.customer_name
FROM customers c
WHERE (
    SELECT COALESCE(SUM(l.loan_amount),0)
    FROM loans l
    WHERE l.customer_id=c.customer_id
) >
(
    SELECT AVG(customer_exposure)
    FROM (
        SELECT l2.customer_id,
               SUM(l2.loan_amount) AS customer_exposure
        FROM loans l2
        WHERE l2.branch_id IN (
            SELECT l3.branch_id
            FROM loans l3
            WHERE l3.customer_id=c.customer_id
        )
        GROUP BY l2.customer_id
    ) AS branch_customer_totals
);

-- Q6. EXISTS demonstration
SELECT customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM loans l
    WHERE l.customer_id=c.customer_id
);

-- Q7. NOT EXISTS demonstration
SELECT customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM loans l
    WHERE l.customer_id=c.customer_id
);