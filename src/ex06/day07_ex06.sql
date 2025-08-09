WITH tab AS (SELECT pizzeria.name AS name, COUNT(*) AS count_orders, AVG(price)::numeric(10, 2) AS average_price, MAX(price) AS max_price, MIN(price) AS min_price
FROM person_order
JOIN menu ON menu.id = person_order.menu_id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
GROUP BY name)
SELECT * FROM tab
ORDER BY name