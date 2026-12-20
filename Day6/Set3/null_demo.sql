USE TelecomDB;

SELECT
    COUNT(*) AS total_rows,
    COUNT(c.data_used_gb) AS non_null_usage,
    SUM(c.data_used_gb) AS total_data,
    AVG(c.data_used_gb) AS average_data
FROM subscribers s
LEFT JOIN call_records c
ON s.subscriber_id=c.subscriber_id;