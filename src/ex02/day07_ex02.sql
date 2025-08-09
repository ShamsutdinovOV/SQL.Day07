WITH tab AS (SELECT pizzeria.name AS name, COUNT(*) AS count, 'order' AS action_type
FROM person_order
JOIN menu ON menu.id = person_order.menu_id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
GROUP BY name,  action_type
ORDER BY count DESC
LIMIT 3),
tab1 AS (SELECT pizzeria.name AS name, COUNT(*) AS count, 'visit' AS action_type
FROM person_visits
JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
GROUP BY name,  action_type
ORDER BY count DESC
LIMIT 3)
SELECT * FROM tab
UNION ALL
SELECT * FROM tab1
ORDER BY action_type ASC, count DESC, 1 DESC