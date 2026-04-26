-- use mydb;
-- select *, (select customer_id from orders 
-- 			where orders.id = order_details.order_id) as customer_id
-- from order_details;

-- SELECT *
-- FROM order_details
-- WHERE order_id IN (
--     SELECT id 
--     FROM orders 
--     WHERE shipper_id = 3
-- );

-- SELECT 
--     temp.order_id, 
--     AVG(temp.quantity) AS avg_quantity
-- FROM (
--     SELECT order_id, quantity 
--     FROM order_details 
--     WHERE quantity > 10
-- ) AS temp
-- GROUP BY temp.order_id;

-- WITH temp AS (
--     SELECT order_id, quantity 
--     FROM order_details 
--     WHERE quantity > 10
-- )
-- SELECT 
--     order_id, 
--     AVG(quantity) AS avg_quantity
-- FROM temp
-- GROUP BY order_id;

-- Видаляємо функцію, якщо вона вже існує
DROP FUNCTION IF EXISTS DivideValues;

-- Створення функції
DELIMITER //

CREATE FUNCTION DivideValues(val1 FLOAT, val2 FLOAT) 
RETURNS FLOAT
DETERMINISTIC
BEGIN
    RETURN val1 / val2;
END //

DELIMITER ;

-- Застосування функції до таблиці order_details
-- Для прикладу поділимо кількість на 2.0
SELECT 
    id,
    order_id,
    product_id,
    quantity,
    DivideValues(quantity, 2.0) AS divided_quantity
FROM order_details;


