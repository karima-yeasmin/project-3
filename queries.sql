-- Query 1 · Booking history

SELECT
bookings.id AS booking_id,
users.name AS attendee_name,
events.id AS event_id,
events.title AS event_title,
bookings.tickets_booked,
bookings.total_price,
bookings.status

FROM bookings 
INNER JOIN users on users.id = bookings.attendee_id
INNER JOIN events on events.id = bookings.event_id
ORDER BY booking_id ASC;


-- Query 2 · Events with no booking history 

SELECT 
events.id AS event_id,
events.title,
events.category

FROM Events
WHERE NOT EXISTS (
    SELECT 1 
    FROM bookings 
    WHERE bookings.event_id = events.id
)
ORDER BY event_id ASC;


-- Query 3 · Available tech events

SELECT
id AS event_id,
title,
available_seats,
price

FROM events 
WHERE category = 'tech' 
AND available_seats >= 1
AND date >= '2027-02-01 09:00:00+06'
ORDER BY date ASC, event_id ASC;


-- Query 4: Ticket Sales & Revenue

SELECT 
events.id AS event_id,
events.title,
COUNT(bookings.id) AS confirmed_bookings,
SUM(bookings.tickets_booked) AS tickets_sold,
SUM(bookings.total_price) AS revenue

FROM events 
INNER JOIN bookings 
ON bookings.event_id = events.id
WHERE bookings.status = 'confirmed'
GROUP BY events.id, events.title HAVING COUNT(bookings.id) > 2
ORDER BY revenue DESC, 
event_id ASC;
