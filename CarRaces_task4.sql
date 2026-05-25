WITH car_stats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(r.race) AS race_count,
        cl.country AS car_country
    FROM Cars c
    JOIN Results r ON r.car = c.name
    JOIN Classes cl ON cl.class = c.class
    GROUP BY
        c.name,
        c.class,
        cl.country
),
class_stats AS (
    SELECT
        car_class,
        AVG(average_position) AS class_average_position,
        COUNT(*) AS cars_in_class
    FROM car_stats
    GROUP BY car_class
)
SELECT
    cs.car_name,
    cs.car_class,
    ROUND(cs.average_position, 4) AS average_position,
    cs.race_count,
    cs.car_country
FROM car_stats cs
JOIN class_stats cls ON cls.car_class = cs.car_class
WHERE
    cls.cars_in_class >= 2
    AND cs.average_position < cls.class_average_position
ORDER BY
    cs.car_class,
    cs.average_position;