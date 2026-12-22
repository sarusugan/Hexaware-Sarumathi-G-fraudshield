-- DAY 6 - SET 3: STRING AND DATE FUNCTIONS (SQL SERVER 2025)
USE TelecomDB;
GO
DECLARE @ReportDate DATE = '2026-12-20';

SELECT
    UPPER(s.subscriber_name) AS customer_name,
    CONCAT('INV-', RIGHT(CONCAT('000000', CONVERT(VARCHAR(6), i.invoice_id)), 6)) AS invoice_number,
    FORMAT(i.due_date, 'dd-MMM-yyyy') AS formatted_due_date,
    DATEDIFF(DAY, i.due_date, @ReportDate) AS days_from_due_date,
    ROUND(i.invoice_amount, 2) AS rounded_amount,
    CASE
        WHEN i.payment_status = 'Paid' THEN 'PAID'
        WHEN i.due_date < @ReportDate THEN 'OVERDUE'
        ELSE 'DUE'
    END AS due_date_status
FROM dbo.subscribers AS s
JOIN dbo.invoices AS i ON i.subscriber_id = s.subscriber_id
ORDER BY i.invoice_id;
GO
