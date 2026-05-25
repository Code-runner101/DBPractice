SELECT
    c.name AS car_name,
    c.class AS car_class,
    ROUND(AVG(r.position), 4) AS average_position,
    COUNT(r.race) AS race_count,
    cl.country AS car_country
FROM Cars c
JOIN Results r ON r.car = c.name
JOIN Classes cl ON cl.class = c.class
GROUP BY
    c.name,
    c.class,
    cl.country
ORDER BY
    AVG(r.position),
    c.name
LIMIT 1;