-- #1
SELECT	det.*,
	(
        SELECT ord.customer_id
        FROM orders ord
        WHERE ord.id = det.order_id
    ) AS customer_id
FROM  order_details det;


-- #2
SELECT *
FROM   order_details det
WHERE  det.order_id IN (
    SELECT ord.id
    FROM   orders ord
    WHERE  ord.shipper_id = 3
);


-- #3
SELECT 
    t.order_id,
    AVG(t.quantity) AS avg_quantity
FROM (
    SELECT *
    FROM order_details
    WHERE quantity > 10
) AS t
GROUP BY t.order_id;


-- #4
WITH temp AS (
    SELECT *
    FROM order_details
    WHERE quantity > 10
)
SELECT 
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;


-- #5
DROP FUNCTION IF EXISTS divide_float;

CREATE FUNCTION divide_float(a FLOAT, b FLOAT)
RETURNS FLOAT
DETERMINISTIC
RETURN a / b;

SELECT 
    quantity,
    divide_float(quantity, 2.5) AS divided_value
FROM order_details;
