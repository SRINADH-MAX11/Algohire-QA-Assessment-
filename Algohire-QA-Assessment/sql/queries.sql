-- Query 1: List every room with its confirmed booking count and total booked value.
SELECT r.id, r.room_number, COUNT(b.id) AS confirmed_booking_count,
       COALESCE(SUM(b.totalprice), 0) AS total_booked_value
FROM rooms r
LEFT JOIN bookings b
    ON b.room_id = r.id AND LOWER(b.status) = 'confirmed'
GROUP BY r.id, r.room_number
ORDER BY r.id;
---------------------------------------------------------------------
----- Query 2: Find guests who have more than one booking.
SELECT g.id, g.firstname, g.lastname, COUNT(b.id) AS booking_count
FROM guests g
JOIN bookings b ON b.guest_id = g.id
GROUP BY g.id, g.firstname, g.lastname
HAVING COUNT(b.id) > 1
ORDER BY g.id;
----------------------------------------------------------------------
-- Query 3: Find rooms available for the night of March 12, 2026 (checkout March 14).
SELECT r.id, r.room_number
FROM rooms r
WHERE NOT EXISTS (
    SELECT 1
    FROM bookings b
    WHERE b.room_id = r.id
      AND LOWER(b.status) = 'confirmed'
      AND b.checkin < DATE '2026-03-14'
      AND b.checkout > DATE '2026-03-12'
)
ORDER BY r.id;
------------------------------------------------------------------------
-- Query 4: Calculate the number of nights booked per room during March 2026.
SELECT r.id, r.room_number,
       COALESCE(SUM(
           LEAST(b.checkout, DATE '2026-04-01') -
           GREATEST(b.checkin, DATE '2026-03-01')
       ), 0) AS nights_booked
FROM rooms r
LEFT JOIN bookings b
    ON b.room_id = r.id
   AND LOWER(b.status) = 'confirmed'
   AND b.checkin < DATE '2026-04-01'
   AND b.checkout > DATE '2026-03-01'
GROUP BY r.id, r.room_number
ORDER BY r.id;
----------------------------------------------------------------------
