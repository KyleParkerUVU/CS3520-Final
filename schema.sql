CREATE DATABASE IF NOT EXISTS cottonwood_creek;
USE cottonwood_creek;

-- 1. Campgrounds
CREATE TABLE campground (
    campground_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone VARCHAR(25) NOT NULL,
    operating_hours VARCHAR(100) NOT NULL
);

-- 2. Facility Types (Tent, RV Hookup, Cabin, Day-Use Pavilion, Waterfront, etc.)
CREATE TABLE facility_type (
    facility_type_id INT AUTO_INCREMENT PRIMARY KEY,
    type_name VARCHAR(80) NOT NULL UNIQUE,
    billing_unit ENUM('Per Night', 'Per Day') NOT NULL,
    base_rate DECIMAL(10, 2) NOT NULL CHECK (base_rate >= 0)
);

-- 3. Individual Reservable Facilities (Overnight sites + Day-Use spots)
CREATE TABLE facility (
    facility_id INT AUTO_INCREMENT PRIMARY KEY,
    campground_id INT NOT NULL,
    facility_type_id INT NOT NULL,
    spot_code VARCHAR(25) NOT NULL,
    max_capacity INT NOT NULL CHECK (max_capacity > 0),
    max_rv_length_ft INT NOT NULL DEFAULT 0 CHECK (max_rv_length_ft >= 0),
    status ENUM('Available', 'Maintenance', 'Closed') NOT NULL DEFAULT 'Available',
    CONSTRAINT fk_facility_campground
        FOREIGN KEY (campground_id) REFERENCES campground(campground_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_facility_type
        FOREIGN KEY (facility_type_id) REFERENCES facility_type(facility_type_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT uq_facility_campground_spot
        UNIQUE (campground_id, spot_code)
);

-- 4. Amenities & Utility Hookups
CREATE TABLE amenity (
    amenity_id INT AUTO_INCREMENT PRIMARY KEY,
    amenity_name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL
);

-- 5. Junction Table: Facility <-> Amenity (M:N)
CREATE TABLE facility_amenity (
    facility_id INT NOT NULL,
    amenity_id INT NOT NULL,
    PRIMARY KEY (facility_id, amenity_id),
    CONSTRAINT fk_fa_facility
        FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_fa_amenity
        FOREIGN KEY (amenity_id) REFERENCES amenity(amenity_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 6. Campers / Customers
CREATE TABLE camper (
    camper_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone VARCHAR(25) NOT NULL,
    emergency_contact VARCHAR(150)
);

-- 7. Reservations (Overnight stays require end_date > start_date; Day-Use allows end_date >= start_date)
CREATE TABLE reservation (
    reservation_id INT AUTO_INCREMENT PRIMARY KEY,
    camper_id INT NOT NULL,
    facility_id INT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    booking_type ENUM('Overnight', 'Day-Use') NOT NULL,
    num_guests INT NOT NULL CHECK (num_guests > 0),
    status ENUM('Pending', 'Confirmed', 'Checked-In', 'Completed', 'Cancelled') NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_res_camper
        FOREIGN KEY (camper_id) REFERENCES camper(camper_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT fk_res_facility
        FOREIGN KEY (facility_id) REFERENCES facility(facility_id)
        ON DELETE RESTRICT ON UPDATE CASCADE,
    CONSTRAINT chk_res_dates_and_type
        CHECK (
            (booking_type = 'Overnight' AND end_date > start_date)
            OR
            (booking_type = 'Day-Use' AND end_date >= start_date)
        )
);

-- 8. Payments
CREATE TABLE payment (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    reservation_id INT NOT NULL,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount >= 0),
    payment_date DATE NOT NULL,
    payment_method ENUM('Credit Card', 'Debit Card', 'Cash', 'Online Transfer') NOT NULL,
    payment_status ENUM('Paid', 'Pending', 'Refunded') NOT NULL DEFAULT 'Pending',
    CONSTRAINT fk_payment_reservation
        FOREIGN KEY (reservation_id) REFERENCES reservation(reservation_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- 9. Optional Add-On Items (Firewood, Kayak Rental, Extra Vehicle Pass, etc.)
CREATE TABLE extra_item (
    extra_item_id INT AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL UNIQUE,
    unit_price DECIMAL(10, 2) NOT NULL CHECK (unit_price >= 0)
);

-- 10. Junction Table: Reservation <-> ExtraItem (M:N)
CREATE TABLE reservation_extra (
    reservation_id INT NOT NULL,
    extra_item_id INT NOT NULL,
    quantity INT NOT NULL DEFAULT 1 CHECK (quantity > 0),
    PRIMARY KEY (reservation_id, extra_item_id),
    CONSTRAINT fk_re_reservation
        FOREIGN KEY (reservation_id) REFERENCES reservation(reservation_id)
        ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_re_extra_item
        FOREIGN KEY (extra_item_id) REFERENCES extra_item(extra_item_id)
        ON DELETE RESTRICT ON UPDATE CASCADE
);

-- Indexes for lookups, joins, and availability/date checks
CREATE INDEX idx_facility_campground_type ON facility (campground_id, facility_type_id);
CREATE INDEX idx_reservation_camper ON reservation (camper_id);
CREATE INDEX idx_reservation_facility_dates ON reservation (facility_id, start_date, end_date, status);
CREATE INDEX idx_payment_reservation ON payment (reservation_id, payment_status);
