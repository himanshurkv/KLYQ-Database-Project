USE klyq_event_management;

INSERT INTO venues (venue_name, address, capacity, rental_cost)
VALUES
('Schloss Frizzante', 'Berlin Center, Germany', 250, 1200.00),
('Volksbar Berlin', 'Berlin Mitte, Germany', 180, 900.00),
('Neon Hall', 'Friedrichshain, Berlin', 300, 1500.00);

INSERT INTO events (event_name, event_date, start_time, end_time, venue_id, theme, expected_guests)
VALUES
('KLYQ Bollywood Tech Night', '2026-04-25', '22:00:00', '04:00:00', 1, 'Bollywood-Tech', 200),
('KLYQ Midnight Pulse', '2026-05-10', '21:00:00', '03:00:00', 2, 'Nightlife Fusion', 150),
('KLYQ Neon Beats', '2026-05-24', '23:00:00', '05:00:00', 3, 'Neon Party', 250);

INSERT INTO customers (full_name, email, phone)
VALUES
('Palak Gunwal', 'palak1@email.com', '1111111111'),
('Ashish Sharma', 'ashish@email.com', '2222222222'),
('Riya Kapoor', 'riya@email.com', '3333333333'),
('Aman Mehta', 'aman@email.com', '4444444444');

INSERT INTO ticket_types (event_id, ticket_name, price, quantity_available)
VALUES
(1, 'Early Bird', 15.00, 50),
(1, 'General Admission', 25.00, 100),
(1, 'VIP', 40.00, 30),
(2, 'General Admission', 20.00, 100),
(2, 'VIP', 35.00, 20),
(3, 'Early Bird', 18.00, 60),
(3, 'General Admission', 28.00, 120);

INSERT INTO bookings (customer_id, ticket_type_id, booking_date, quantity, booking_status)
VALUES
(1, 1, '2026-04-01', 2, 'Confirmed'),
(2, 2, '2026-04-02', 1, 'Confirmed'),
(3, 3, '2026-04-03', 2, 'Pending'),
(4, 4, '2026-04-05', 3, 'Confirmed');

INSERT INTO payments (booking_id, amount, payment_method, payment_status, payment_date)
VALUES
(1, 30.00, 'Card', 'Paid', '2026-04-01'),
(2, 25.00, 'PayPal', 'Paid', '2026-04-02'),
(3, 80.00, 'Card', 'Pending', '2026-04-03'),
(4, 60.00, 'Cash', 'Paid', '2026-04-05');

INSERT INTO artists (artist_name, role, fee)
VALUES
('DJ Arjun', 'DJ', 500.00),
('Ashish Live', 'Guitarist', 300.00),
('Nina Vox', 'Singer', 400.00);

INSERT INTO event_artists (event_id, artist_id, performance_time)
VALUES
(1, 1, '23:00:00'),
(1, 2, '22:30:00'),
(2, 3, '00:00:00');

INSERT INTO staff (staff_name, role, phone)
VALUES
('Rohan Singh', 'Security', '5551111'),
('Meera Jain', 'Event Coordinator', '5552222'),
('Kabir Das', 'Ticket Desk', '5553333');

INSERT INTO event_staff (event_id, staff_id, shift_start, shift_end)
VALUES
(1, 1, '21:30:00', '04:30:00'),
(1, 2, '20:00:00', '04:00:00'),
(1, 3, '21:00:00', '01:00:00'),
(2, 2, '20:00:00', '03:00:00');