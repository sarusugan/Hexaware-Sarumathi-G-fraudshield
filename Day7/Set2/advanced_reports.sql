USE BankLoanDB;

-- Q1. Loans overdue by more than three instalments
SELECT l.loan_id,c.customer_name,
       COUNT(r.repayment_id) AS overdue_instalments
FROM loans l
JOIN customers c ON l.customer_id=c.customer_id
JOIN repayments r ON l.loan_id=r.loan_id
WHERE r.payment_status='Unpaid'
AND r.due_date < '2026-12-20'
GROUP BY l.loan_id,c.customer_name
HAVING COUNT(r.repayment_id)>3;

-- Q2. Customers with loans in more than one branch
SELECT c.customer_name,
       COUNT(DISTINCT l.branch_id) AS branch_count
FROM customers c
JOIN loans l ON c.customer_id=l.customer_id
GROUP BY c.customer_id,c.customer_name
HAVING COUNT(DISTINCT l.branch_id)>1;

-- Q3. Guarantors who are also borrowers (self-related comparison)
SELECT DISTINCT g.customer_id,
       c.customer_name,
       g.loan_id AS guaranteed_loan
FROM guarantors g
JOIN customers c ON g.customer_id=c.customer_id
JOIN loans l ON g.customer_id=l.customer_id;

-- Q4. Branches with no loans
SELECT b.branch_name
FROM branches b
LEFT JOIN loans l ON b.branch_id=l.branch_id
WHERE l.loan_id IS NULL;

-- Q5. Loan details with customer and branch
SELECT l.loan_id,c.customer_name,b.branch_name,l.loan_amount
FROM loans l
INNER JOIN customers c ON l.customer_id=c.customer_id
INNER JOIN branches b ON l.branch_id=b.branch_id;

-- Q6. Repayment details with loan and customer
SELECT r.repayment_id,l.loan_id,c.customer_name,
       r.amount,r.payment_status
FROM repayments r
JOIN loans l ON r.loan_id=l.loan_id
JOIN customers c ON l.customer_id=c.customer_id;

-- Q7. Total loan amount per branch
SELECT b.branch_name,
       SUM(l.loan_amount) AS total_loan_amount
FROM branches b
LEFT JOIN loans l ON b.branch_id=l.branch_id
GROUP BY b.branch_id,b.branch_name;

-- Q8. Customers and their guarantors
SELECT c.customer_name AS guarantor,
       l.loan_id,
       borrower.customer_name AS borrower
FROM guarantors g
JOIN customers c ON g.customer_id=c.customer_id
JOIN loans l ON g.loan_id=l.loan_id
JOIN customers borrower ON l.customer_id=borrower.customer_id;

-- Q9. Loans with no repayments
SELECT l.loan_id
FROM loans l
LEFT JOIN repayments r ON l.loan_id=r.loan_id
WHERE r.repayment_id IS NULL;

-- Q10. Branches and employees
SELECT b.branch_name,e.employee_name
FROM branches b
LEFT JOIN employees e ON b.branch_id=e.branch_id;