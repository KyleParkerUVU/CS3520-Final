USE cottonwood_creek;

SET FOREIGN_KEY_CHECKS = 0;
TRUNCATE TABLE reservation_extra;
TRUNCATE TABLE payment;
TRUNCATE TABLE reservation;
TRUNCATE TABLE facility_amenity;
TRUNCATE TABLE extra_item;
TRUNCATE TABLE camper;
TRUNCATE TABLE facility;
TRUNCATE TABLE facility_type;
TRUNCATE TABLE amenity;
TRUNCATE TABLE campground;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Campgrounds (IDs 1-2)
INSERT INTO campground (name, address, phone, operating_hours) VALUES
('Cottonwood Creek North', '1420 Cottonwood Canyon Rd, Provo, UT 84604', '801-555-0142', 'Daily 6:00 AM - 10:00 PM'),
('Cottonwood Creek South', '885 Creekside Overlook Dr, Springville, UT 84663', '801-555-0198', 'Daily 6:00 AM - 10:00 PM');

-- 2. Facility Types (IDs 1-5)
INSERT INTO facility_type (type_name, billing_unit, base_rate) VALUES
('Tent Site', 'Per Night', 28.00),
('RV Hookup', 'Per Night', 55.00),
('Cabin', 'Per Night', 110.00),
('Day-Use Pavilion', 'Per Day', 65.00),
('Day-Use Waterfront', 'Per Day', 40.00);

-- 3. Facilities (IDs 1-22: North = campground_id 1, South = campground_id 2)
INSERT INTO facility (campground_id, facility_type_id, spot_code, max_capacity, max_rv_length_ft, status) VALUES
(1, 1, 'T-01', 6, 0, 'Available'),
(1, 1, 'T-02', 6, 0, 'Available'),
(1, 2, 'RV-01', 6, 40, 'Available'),
(1, 2, 'RV-02', 8, 45, 'Available'),
(1, 3, 'C-01', 5, 0, 'Available'),
(1, 4, 'DU-P1', 40, 0, 'Available'),
(2, 1, 'T-10', 4, 0, 'Available'),
(2, 2, 'RV-10', 6, 38, 'Maintenance'),
(2, 3, 'C-10', 6, 0, 'Available'),
(2, 5, 'DU-W1', 25, 0, 'Available'),
(1, 1, 'T-03', 6, 0, 'Available'),
(1, 1, 'T-04', 4, 0, 'Available'),
(1, 2, 'RV-03', 6, 42, 'Available'),
(1, 2, 'RV-04', 8, 50, 'Available'),
(1, 3, 'C-02', 4, 0, 'Available'),
(1, 4, 'DU-P2', 50, 0, 'Available'),
(1, 5, 'DU-W2', 20, 0, 'Available'),
(2, 1, 'T-11', 6, 0, 'Available'),
(2, 2, 'RV-11', 8, 45, 'Available'),
(2, 3, 'C-11', 5, 0, 'Available'),
(2, 4, 'DU-P3', 35, 0, 'Available'),
(2, 5, 'DU-W3', 30, 0, 'Maintenance');

-- 4. Amenities & Hookups (IDs 1-7)
INSERT INTO amenity (amenity_name, category) VALUES
('50A Electric Hookup', 'Hookup'),
('30A Electric Hookup', 'Hookup'),
('Water Hookup', 'Hookup'),
('Sewer Hookup', 'Hookup'),
('Fire Pit', 'Site Feature'),
('Covered Picnic Shelter', 'Day-Use Feature'),
('Creek Access Trail', 'Access');

-- 5. Facility <-> Amenity Links
INSERT INTO facility_amenity (facility_id, amenity_id) VALUES
(1, 5), (1, 7),
(2, 5), (2, 7),
(3, 1), (3, 3), (3, 4), (3, 5),
(4, 1), (4, 3), (4, 4), (4, 5),
(5, 2), (5, 3), (5, 5),
(6, 6), (6, 5), (6, 7),
(7, 5), (7, 7),
(8, 2), (8, 3), (8, 5),
(9, 1), (9, 3), (9, 5),
(10, 6), (10, 7),
(11, 5), (11, 7),
(12, 5),
(13, 1), (13, 3), (13, 4), (13, 5),
(14, 1), (14, 3), (14, 4), (14, 5), (14, 7),
(15, 2), (15, 3), (15, 5),
(16, 6), (16, 5), (16, 7),
(17, 7),
(18, 5), (18, 7),
(19, 1), (19, 3), (19, 4), (19, 5),
(20, 2), (20, 3), (20, 5),
(21, 6), (21, 5), (21, 7),
(22, 6), (22, 7);

-- 6. Campers (IDs 1-17)
INSERT INTO camper (first_name, last_name, email, phone, emergency_contact) VALUES
('Hannah', 'Miller', 'hannah.miller84@gmail.com', '801-555-0211', 'David Miller - 801-555-0212'),
('Carlos', 'Reyes', 'carlos.reyes.ut@outlook.com', '801-555-0233', 'Sofia Reyes - 801-555-0234'),
('Megan', 'Brooks', 'megan.brooks90@icloud.com', '385-555-0255', 'Tom Brooks - 385-555-0256'),
('Noah', 'Patel', 'noah.patel.work@yahoo.com', '801-555-0277', 'Priya Patel - 801-555-0278'),
('Claire', 'Bennett', 'claire.bennett79@proton.me', '435-555-0299', 'Mark Bennett - 435-555-0300'),
('Yared', 'Nevarez', 'yared.nevarez88@gmail.com', '801-419-7721', 'Kyle Parker - 801-520-9134'),
('Kyle', 'Parker', 'kyle.parker.dev@outlook.com', '801-520-9134', 'Yared Nevarez - 801-419-7721'),
('Gregory', 'Mortensen', 'greg.mortensen@icloud.com', '801-682-3390', 'Hannah Mortensen - 801-682-4412'),
('Hannah', 'Mortensen', 'hannah.mortensen@yahoo.com', '801-682-4412', 'Gregory Mortensen - 801-682-3390'),
('Devon', 'Carter', 'devon.carter94@gmail.com', '385-290-1184', 'Lauren Carter - 385-290-1185'),
('Maya', 'Lin', 'mayalin.travels@proton.me', '435-771-6023', 'Kevin Lin - 435-771-6024'),
('Caleb', 'Jensen', 'caleb.jensen@hotmail.com', '801-934-2267', 'Rachel Jensen - 801-934-2268'),
('Rachel', 'Jensen', 'rachel.jensen21@gmail.com', '801-934-2268', 'Caleb Jensen - 801-934-2267'),
('Sofia', 'Alvarez', 'sofia.alvarez.ut@icloud.com', '385-612-8840', 'Mateo Alvarez - 385-612-8841'),
('Trevor', 'Hall', 'trevor.hall82@yahoo.com', '801-309-5519', 'Ashley Hall - 801-309-5520'),
('Naomi', 'Kim', 'naomi.kim.work@outlook.com', '435-518-9042', 'Daniel Kim - 435-518-9043'),
('Liam', 'OConnor', 'liam.oconnor77@gmail.com', '801-745-1938', 'Claire OConnor - 801-745-1939');

-- 7. Reservations (IDs 1-20)
INSERT INTO reservation (camper_id, facility_id, start_date, end_date, booking_type, num_guests, status) VALUES
(1, 3, '2026-07-10', '2026-07-13', 'Overnight', 4, 'Completed'),
(2, 6, '2026-07-18', '2026-07-18', 'Day-Use', 28, 'Confirmed'),
(3, 5, '2026-08-01', '2026-08-04', 'Overnight', 4, 'Confirmed'),
(4, 1, '2026-08-07', '2026-08-09', 'Overnight', 3, 'Pending'),
(5, 10, '2026-08-12', '2026-08-12', 'Day-Use', 15, 'Confirmed'),
(1, 9, '2026-06-15', '2026-06-17', 'Overnight', 2, 'Cancelled'),
(6, 3, '2026-08-14', '2026-08-17', 'Overnight', 4, 'Completed'),
(6, 14, '2026-08-22', '2026-08-22', 'Day-Use', 24, 'Completed'),
(6, 5, '2026-09-18', '2026-09-20', 'Overnight', 3, 'Confirmed'),
(7, 15, '2026-08-20', '2026-08-23', 'Overnight', 3, 'Completed'),
(7, 16, '2026-09-05', '2026-09-05', 'Day-Use', 32, 'Confirmed'),
(7, 11, '2026-10-02', '2026-10-04', 'Overnight', 4, 'Pending'),
(8, 19, '2026-08-25', '2026-08-29', 'Overnight', 6, 'Completed'),
(8, 21, '2026-09-12', '2026-09-12', 'Day-Use', 22, 'Confirmed'),
(8, 20, '2026-10-09', '2026-10-12', 'Overnight', 5, 'Confirmed'),
(9, 17, '2026-09-14', '2026-09-14', 'Day-Use', 14, 'Completed'),
(10, 12, '2026-09-25', '2026-09-27', 'Overnight', 3, 'Cancelled'),
(11, 13, '2026-10-16', '2026-10-18', 'Overnight', 4, 'Confirmed'),
(12, 18, '2026-10-23', '2026-10-25', 'Overnight', 2, 'Confirmed'),
(13, 10, '2026-11-07', '2026-11-07', 'Day-Use', 18, 'Confirmed');

-- 8. Payments (IDs 1-20)
INSERT INTO payment (reservation_id, amount, payment_date, payment_method, payment_status) VALUES
(1, 165.00, '2026-07-01', 'Credit Card', 'Paid'),
(2, 65.00, '2026-07-12', 'Debit Card', 'Paid'),
(3, 330.00, '2026-07-20', 'Online Transfer', 'Paid'),
(4, 56.00, '2026-08-01', 'Credit Card', 'Pending'),
(5, 40.00, '2026-08-05', 'Cash', 'Paid'),
(6, 220.00, '2026-06-01', 'Credit Card', 'Refunded'),
(7, 165.00, '2026-08-01', 'Credit Card', 'Paid'),
(8, 65.00, '2026-08-12', 'Debit Card', 'Paid'),
(9, 220.00, '2026-09-05', 'Credit Card', 'Paid'),
(10, 330.00, '2026-08-10', 'Online Transfer', 'Paid'),
(11, 65.00, '2026-08-28', 'Credit Card', 'Paid'),
(12, 56.00, '2026-09-20', 'Debit Card', 'Pending'),
(13, 220.00, '2026-08-15', 'Credit Card', 'Paid'),
(14, 65.00, '2026-09-01', 'Cash', 'Paid'),
(15, 330.00, '2026-09-25', 'Online Transfer', 'Paid'),
(16, 40.00, '2026-09-08', 'Debit Card', 'Paid'),
(17, 56.00, '2026-09-15', 'Credit Card', 'Refunded'),
(18, 165.00, '2026-10-01', 'Credit Card', 'Paid'),
(19, 56.00, '2026-10-10', 'Debit Card', 'Paid'),
(20, 40.00, '2026-10-28', 'Cash', 'Paid');

-- 9. Add-On Extra Items (IDs 1-4)
INSERT INTO extra_item (item_name, unit_price) VALUES
('Firewood Bundle', 8.00),
('Single Kayak Rental (Day)', 25.00),
('Extra Vehicle Pass', 12.00),
('Cooler Ice Bag', 5.00);

-- 10. Reservation <-> Extra Items Links
INSERT INTO reservation_extra (reservation_id, extra_item_id, quantity) VALUES
(1, 1, 3),
(1, 4, 2),
(2, 1, 4),
(2, 3, 5),
(3, 2, 2),
(5, 1, 2),
(7, 1, 3),
(7, 4, 2),
(8, 1, 2),
(8, 3, 5),
(9, 1, 2),
(10, 1, 4),
(10, 2, 2),
(11, 1, 3),
(11, 3, 6),
(13, 1, 5),
(13, 2, 3),
(14, 1, 2),
(14, 4, 3),
(15, 1, 4),
(18, 1, 2),
(19, 4, 2),
(20, 2, 2);
