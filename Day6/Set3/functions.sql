USE TelecomDB;

SELECT
    UPPER(subscriber_name) AS customer_name,
    CONCAT('INV-',LPAD(invoice_id,6,'0')) AS invoice_number,
    DATE_FORMAT(due_date,'%d-%b-%Y') AS due_date,
    DATEDIFF('2026-12-20',due_date) AS days_from_due_date,
    ROUND(invoice_amount,2) AS invoice_amount
FROM subscribers s
JOIN invoices i
ON s.subscriber_id=i.subscriber_id;