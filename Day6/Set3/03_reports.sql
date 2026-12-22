-- DAY 6 - SET 3: EIGHT SQL SERVER REPORTS
USE TelecomDB;
GO
DECLARE @ReportDate DATE = '2026-12-20';

-- Q1. Total call minutes per plan
SELECT p.plan_name, SUM(c.duration_minutes) AS total_call_minutes
FROM dbo.plans AS p
JOIN dbo.subscribers AS s ON s.plan_id = p.plan_id
JOIN dbo.call_records AS c ON c.subscriber_id = s.subscriber_id
GROUP BY p.plan_id, p.plan_name
ORDER BY total_call_minutes DESC;
GO

-- Q2. Subscribers exceeding their plan data limit
SELECT s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_gb,
       CAST(SUM(c.data_used_gb) AS DECIMAL(10,2)) AS total_data_used_gb
FROM dbo.subscribers AS s
JOIN dbo.plans AS p ON p.plan_id = s.plan_id
JOIN dbo.call_records AS c ON c.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name, p.plan_name, p.data_limit_gb
HAVING SUM(c.data_used_gb) > p.data_limit_gb
ORDER BY total_data_used_gb DESC;
GO

-- Q3. Month-wise invoice revenue (all invoices billed)
SELECT CONVERT(CHAR(7), invoice_date, 120) AS invoice_month,
       CAST(SUM(invoice_amount) AS DECIMAL(12,2)) AS monthly_revenue
FROM dbo.invoices
GROUP BY CONVERT(CHAR(7), invoice_date, 120)
ORDER BY invoice_month;
GO

-- Q4. Unpaid/overdue invoices more than 15 days past due
DECLARE @ReportDate DATE = '2026-12-20';
SELECT invoice_id,
       CONCAT('INV-', RIGHT(CONCAT('000000', CONVERT(VARCHAR(6), invoice_id)), 6)) AS formatted_invoice_no,
       subscriber_id, due_date, invoice_amount,
       DATEDIFF(DAY, due_date, @ReportDate) AS days_past_due
FROM dbo.invoices
WHERE payment_status IN ('Overdue','Unpaid')
  AND DATEDIFF(DAY, due_date, @ReportDate) > 15
ORDER BY days_past_due DESC, invoice_id;
GO

-- Q5. Subscribers with no usage records
SELECT s.subscriber_id, s.subscriber_name
FROM dbo.subscribers AS s
LEFT JOIN dbo.call_records AS c ON c.subscriber_id = s.subscriber_id
WHERE c.call_id IS NULL;
GO

-- Q6. Average revenue per user (ARPU) by circle.
-- Uses all billed invoice amounts, including unpaid invoices.
SELECT s.circle_name,
       CAST(SUM(i.invoice_amount) * 1.0 / COUNT(DISTINCT s.subscriber_id) AS DECIMAL(12,2)) AS arpu
FROM dbo.subscribers AS s
JOIN dbo.invoices AS i ON i.subscriber_id = s.subscriber_id
GROUP BY s.circle_name
ORDER BY arpu DESC;
GO

-- Q7. Plan popularity
SELECT p.plan_name, COUNT(s.subscriber_id) AS subscriber_count
FROM dbo.plans AS p
LEFT JOIN dbo.subscribers AS s ON s.plan_id = p.plan_id
GROUP BY p.plan_id, p.plan_name
ORDER BY subscriber_count DESC, p.plan_name;
GO

-- Q8. Top 10 data consumers
SELECT TOP (10) s.subscriber_id, s.subscriber_name,
       CAST(SUM(c.data_used_gb) AS DECIMAL(10,2)) AS total_data_used_gb
FROM dbo.subscribers AS s
JOIN dbo.call_records AS c ON c.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY total_data_used_gb DESC, s.subscriber_name;
GO
