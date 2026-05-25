WITH car_stats AS (
    SELECT
        c.name AS car_name,
        c.class AS car_class,
        AVG(r.position) AS average_position,
        COUNT(r.race) AS race_count
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.name, c.class
),
class_stats AS (
    SELECT
        c.class AS car_class,
        COUNT(DISTINCT c.name) AS low_position_count,
        COUNT(r.race) AS total_races
    FROM Cars c
    JOIN Results r ON c.name = r.car
    GROUP BY c.class
)
SELECT
    cs.car_name,
    cs.car_class,
    ROUND(cs.average_position, 4) AS average_position,
    cs.race_count,
    cl.country AS car_country,
    cls.total_races,
    cls.low_position_count
FROM car_stats cs
JOIN Classes cl ON cs.car_class = cl.class
JOIN class_stats cls ON cs.car_class = cls.car_class
WHERE cs.average_position > 3.0
ORDER BY
    cls.low_position_count DESC;
-- можно добавить cs.average_position в сортировку, чтобы привести в соответствие с ожидаемым результатом.