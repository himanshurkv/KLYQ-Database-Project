USE klyq_event_management;

INSERT INTO customers (full_name, email, phone)
VALUES ('Simran Khanna', 'simran@email.com', '7777777777');

UPDATE payments
SET payment_status = 'Paid'
WHERE payment_id = 3;

DELETE FROM customers
WHERE full_name = 'Simran Khanna';

SELECT * FROM events;

SELECT e.event_name, e.event_date, v.venue_name
FROM events e
JOIN venues v ON e.venue_id = v.venue_id;

SELECT b.booking_id, c.full_name, b.quantity, b.booking_status
FROM bookings b
JOIN customers c ON b.customer_id = c.customer_id;

SELECT e.event_name, t.ticket_name, t.price
FROM ticket_types t
JOIN events e ON t.event_id = e.event_id;

SELECT e.event_name, a.artist_name, a.role, ea.performance_time
FROM event_artists ea
JOIN events e ON ea.event_id = e.event_id
JOIN artists a ON ea.artist_id = a.artist_id;

SELECT e.event_name, s.staff_name, s.role
FROM event_staff es
JOIN events e ON es.event_id = e.event_id
JOIN staff s ON es.staff_id = s.staff_id;

SELECT e.event_name, SUM(p.amount) AS total_revenue
FROM payments p
JOIN bookings b ON p.booking_id = b.booking_id
JOIN ticket_types t ON b.ticket_type_id = t.ticket_type_id
JOIN events e ON t.event_id = e.event_id
GROUP BY e.event_name;

SELECT e.event_name, SUM(b.quantity) AS tickets_sold
FROM bookings b
JOIN ticket_types t ON b.ticket_type_id = t.ticket_type_id
JOIN events e ON t.event_id = e.event_id
GROUP BY e.event_name;

SELECT c.full_name, SUM(p.amount) AS total_spent
FROM customers c
JOIN bookings b ON c.customer_id = b.customer_id
JOIN payments p ON b.booking_id = p.booking_id
GROUP BY c.full_name
HAVING SUM(p.amount) > 30;