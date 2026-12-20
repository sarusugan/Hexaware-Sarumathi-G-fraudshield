USE LogisticsDB;

-- Q1. Carriers whose average delay is above the overall average
SELECT carrier_name
FROM carriers
WHERE carrier_id IN (
    SELECT carrier_id
    FROM shipments
    WHERE actual_delivery IS NOT NULL
    GROUP BY carrier_id
    HAVING AVG(DATEDIFF(actual_delivery,expected_delivery)) >
    (
        SELECT AVG(DATEDIFF(actual_delivery,expected_delivery))
        FROM shipments
        WHERE actual_delivery IS NOT NULL
    )
);

-- Q2. Customers who have shipments
SELECT customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1 FROM shipments sh
    WHERE sh.customer_id=c.customer_id
);

-- Q3. Customers whose shipment cost is greater than ANY
-- shipment cost of customer 101
SELECT DISTINCT c.customer_name
FROM customers c
JOIN shipments sh ON c.customer_id=sh.customer_id
WHERE sh.shipping_cost > ANY (
    SELECT shipping_cost
    FROM shipments
    WHERE customer_id=101
);

-- Q4. Shipments costing more than ALL shipments of customer 101
SELECT shipment_id,shipping_cost
FROM shipments
WHERE shipping_cost > ALL (
    SELECT shipping_cost
    FROM shipments
    WHERE customer_id=101
);

-- Q5. Second-highest shipping cost per hub
SELECT h.hub_name,
       (
          SELECT MAX(s1.shipping_cost)
          FROM shipments s1
          WHERE s1.origin_hub_id=h.hub_id
          AND s1.shipping_cost < (
              SELECT MAX(s2.shipping_cost)
              FROM shipments s2
              WHERE s2.origin_hub_id=h.hub_id
          )
       ) AS second_highest_cost
FROM hubs h;

-- Q6. Rewrite subquery as JOIN
SELECT DISTINCT c.customer_id,c.customer_name
FROM customers c
JOIN shipments sh ON c.customer_id=sh.customer_id;

-- Q7. Rewrite EXISTS as JOIN
SELECT DISTINCT ca.carrier_id,ca.carrier_name
FROM carriers ca
JOIN shipments sh ON ca.carrier_id=sh.carrier_id;