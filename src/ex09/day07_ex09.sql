WITH tab AS(SELECT address, (MAX(age)::numeric(10,2) - (MIN(age)::numeric(10,2) / MAX(age)::numeric(10,2)))::numeric(10,2) AS formula, AVG (age)::numeric(10,2) AS average
		   FROM person
		   GROUP BY address)
SELECT address, formula, average, (SELECT CASE WHEN formula > average THEN true ELSE false END AS comparison)
FROM tab
ORDER BY address
