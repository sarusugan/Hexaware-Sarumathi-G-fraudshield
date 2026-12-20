USE LogisticsDB;

-- Q1. Shipments delayed by more than two days with carrier names
SELECT sh.shipment_id, c.carrier_name,
       DATEDIFF(sh.actual_delivery,sh.expected_delivery) AS delay_days
FROM shipments sh
INNER JOIN carriers c ON sh.carrier_id=c.carrier_id
WHERE sh.actual_delivery IS NOT NULL
AND DATEDIFF(sh.actual_delivery,sh.expected_delivery)>2;

-- Q2. Hubs with no outbound shipments
SELECT h.hub_name
FROM hubs h
LEFT JOIN shipments sh ON h.hub_id=sh.origin_hub_id
WHERE sh.shipment_id IS NULL;

-- Q3. Employees and their supervisors (SELF JOIN)
SELECT e.employee_name AS employee,
       s.employee_name AS supervisor
FROM employees e
LEFT JOIN employees s ON e.supervisor_id=s.employee_id;

-- Q4. Shipment details with customer and carrier
SELECT sh.shipment_id,c.customer_name,ca.carrier_name,
       sh.shipping_cost
FROM shipments sh
INNER JOIN customers c ON sh.customer_id=c.customer_id
INNER JOIN carriers ca ON sh.carrier_id=ca.carrier_id;

-- Q5. All hubs and shipments (LEFT JOIN)
SELECT h.hub_name,sh.shipment_id
FROM hubs h
LEFT JOIN shipments sh ON h.hub_id=sh.origin_hub_id;

-- Q6. All customers and their shipment details
SELECT c.customer_name,sh.shipment_id
FROM customers c
LEFT JOIN shipments sh ON c.customer_id=sh.customer_id;

-- Q7. Shipment count per carrier
SELECT ca.carrier_name,COUNT(sh.shipment_id) AS shipment_count
FROM carriers ca
LEFT JOIN shipments sh ON ca.carrier_id=sh.carrier_id
GROUP BY ca.carrier_id,ca.carrier_name;

-- Q8. Shipment and delivery event details
SELECT sh.shipment_id,de.event_status,de.event_date
FROM shipments sh
LEFT JOIN delivery_events de ON sh.shipment_id=de.shipment_id;

-- Q9. Customers who shipped to every hub (NOT EXISTS)
SELECT c.customer_id,c.customer_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1 FROM hubs h
    WHERE NOT EXISTS (
        SELECT 1 FROM shipments sh
        WHERE sh.customer_id=c.customer_id
        AND sh.destination_hub_id=h.hub_id
    )
);

-- Q10. FULL OUTER JOIN equivalent in MySQL
SELECT h.hub_name,sh.shipment_id
FROM hubs h
LEFT JOIN shipments sh ON h.hub_id=sh.origin_hub_id

UNION

SELECT h.hub_name,sh.shipment_id
FROM hubs h
RIGHT JOIN shipments sh ON h.hub_id=sh.origin_hub_id;