WITH customers_multiple_hotels AS (
    SELECT
        c.ID_customer,
        c.name,
        COUNT(b.ID_booking) AS total_bookings,
        COUNT(DISTINCT h.ID_hotel) AS unique_hotels,
		SUM(r.price) AS total_spent
    FROM Customer c
    JOIN Booking b
        ON c.ID_customer = b.ID_customer
    JOIN Room r
        ON b.ID_room = r.ID_room
    JOIN Hotel h
        ON r.ID_hotel = h.ID_hotel
    GROUP BY
        c.ID_customer,
        c.name
    HAVING
        COUNT(b.ID_booking) > 2
        AND COUNT(DISTINCT h.ID_hotel) > 1
),
customers_spent_over_500 AS (
    SELECT
        c.ID_customer,
        c.name,
        SUM(r.price * (b.check_out_date - b.check_in_date)) AS total_spent,
        COUNT(b.ID_booking) AS total_bookings
    FROM Customer c
    JOIN Booking b
        ON c.ID_customer = b.ID_customer
    JOIN Room r
        ON b.ID_room = r.ID_room
    GROUP BY
        c.ID_customer,
        c.name
    HAVING
        SUM(r.price * (b.check_out_date - b.check_in_date)) > 500
)
SELECT
    cmh.ID_customer,
    cmh.name,
    cmh.total_bookings,
    cmh.total_spent,
    cmh.unique_hotels
FROM customers_multiple_hotels cmh
JOIN customers_spent_over_500 cso
    ON cmh.ID_customer = cso.ID_customer
ORDER BY
    cmh.total_spent ASC;