# Cottonwood Creek Campgrounds — Reservation Database & Web App

Database implementation and web interface for **Cottonwood Creek Campgrounds**, supporting overnight stays (tent sites, RV hookups, cabins) and single-day reservations (day-use pavilions and waterfront areas).

## Database Setup (MySQL)

1. Open **MySQL Workbench** and connect to your local MySQL server.
2. Run `schema.sql` to create the `cottonwood_creek` database, tables, constraints, and indexes.
3. Run `seed_data.sql` to populate sample campgrounds, facility types, facilities, amenities, campers, reservations, payments, and add-on extras.
4. Create the dedicated MySQL user used by the application:
   ```sql
   CREATE USER 'campground'@'localhost' IDENTIFIED BY 'Camping2026!';
   GRANT SELECT, INSERT, UPDATE, DELETE ON cottonwood_creek.* TO 'campground'@'localhost';
