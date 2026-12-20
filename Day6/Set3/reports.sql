USE TelecomDB;

-- Q1 Total call minutes per plan
SELECT p.plan_name,
       SUM(c.duration_minutes) AS total_call_minutes
FROM plans p
JOIN subscribers s ON p.plan_id=s.plan_id
JOIN call_records c ON s.subscriber_id=c.subscriber_id
GROUP BY p.plan_name;

-- Q2 Subscribers exceeding data limit
SELECT s.subscriber_name,
       p.data_limit_gb,
       SUM(c.data_used_gb) AS total_data_used
FROM subscribers s
JOIN plans p ON s.plan_id=p.plan_id
JOIN call_records c ON s.subscriber_id=c.subscriber_id
GROUP BY s.subscriber_id,s.subscriber_name,p.data_limit_gb
HAVING SUM(c.data_used_gb)>p.data_limit_gb;

-- Q3 Month-wise revenue
SELECT DATE_FORMAT(invoice_date,'%Y-%m') AS month,
       SUM(invoice_amount) AS revenue
FROM invoices
GROUP BY DATE_FORMAT(invoice_date,'%Y-%m')
ORDER BY month;

-- Q4 Invoices overdue more than 15 days
SELECT invoice_id,subscriber_id,due_date,invoice_amount,
       DATEDIFF('2026-12-20',due_date) AS overdue_days
FROM invoices
WHERE payment_status IN ('Overdue','Unpaid')
AND DATEDIFF('2026-12-20',due_date)>15;

-- Q5 Subscribers with no usage
SELECT s.subscriber_name
FROM subscribers s
LEFT JOIN call_records c
ON s.subscriber_id=c.subscriber_id
WHERE c.call_id IS NULL;

-- Q6 ARPU by circle
SELECT s.circle_name,
       ROUND(SUM(i.invoice_amount)/COUNT(DISTINCT s.subscriber_id),2) AS ARPU
FROM subscribers s
JOIN invoices i ON s.subscriber_id=i.subscriber_id
GROUP BY s.circle_name;

-- Q7 Plan popularity
SELECT p.plan_name,
       COUNT(s.subscriber_id) AS subscriber_count
FROM plans p
LEFT JOIN subscribers s ON p.plan_id=s.plan_id
GROUP BY p.plan_id,p.plan_name
ORDER BY subscriber_count DESC;

-- Q8 Top 10 data consumers
SELECT s.subscriber_name,
       SUM(c.data_used_gb) AS total_data_used
FROM subscribers s
JOIN call_records c ON s.subscriber_id=c.subscriber_id
GROUP BY s.subscriber_id,s.subscriber_name
ORDER BY total_data_used DESC
LIMIT 10;