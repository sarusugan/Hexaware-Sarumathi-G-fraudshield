-- DAY 6 - SET 3: NULL BEHAVIOUR IN AGGREGATE FUNCTIONS
USE TelecomDB;
GO

-- Show all subscribers, including subscribers without usage rows.
SELECT s.subscriber_id, s.subscriber_name, c.data_used_gb
FROM dbo.subscribers AS s
LEFT JOIN dbo.call_records AS c ON c.subscriber_id = s.subscriber_id
ORDER BY s.subscriber_id, c.call_id;
GO

-- COUNT(*) counts joined rows.
-- COUNT(data_used_gb) counts only non-NULL data values.
-- SUM and AVG ignore NULL values.
SELECT
    COUNT(*) AS joined_rows,
    COUNT(c.data_used_gb) AS rows_with_non_null_usage,
    SUM(c.data_used_gb) AS total_data_gb,
    AVG(c.data_used_gb) AS average_recorded_data_gb
FROM dbo.subscribers AS s
LEFT JOIN dbo.call_records AS c ON c.subscriber_id = s.subscriber_id;
GO

-- Subscriber-level NULL example: Nila P appears with NULL total usage.
SELECT s.subscriber_id, s.subscriber_name,
       COUNT(c.call_id) AS usage_record_count,
       SUM(c.data_used_gb) AS total_data_used_gb,
       AVG(c.data_used_gb) AS average_data_per_record_gb
FROM dbo.subscribers AS s
LEFT JOIN dbo.call_records AS c ON c.subscriber_id = s.subscriber_id
GROUP BY s.subscriber_id, s.subscriber_name
ORDER BY s.subscriber_id;
GO
