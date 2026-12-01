# Cottonwood Creek Campgrounds

## Project Overview

Cottonwood Creek Campgrounds is a campground reservation and management application developed for CS 3520. The application is designed to allow campers to search for available facilities, make reservations, select additional services, and record payments. It also provides campground staff with a centralized system for managing facilities and reservations.

## Features

- Search for available campsites, RV sites, cabins, and day-use facilities.
- Filter facilities by date, type, capacity, and amenities.
- Create and manage camper reservations.
- Prevent overlapping reservations.
- Track utility hookups and facility amenities.
- Add extras such as firewood and kayak rentals.
- Record and track payments.
- Manage guest check-ins and check-outs.
- View campground occupancy and revenue.

## Technologies Used

- Python
- Flask
- MySQL
- HTML
- CSS
- Jinja2
- GitHub

## Database Design

The database uses a relational structure consisting of 10 tables:

| Table | Purpose |
|---|---|
| CAMPGROUND | Stores campground information. |
| FACILITY_TYPE | Defines facility types and pricing. |
| FACILITY | Stores individual reservable facilities. |
| AMENITY | Stores available facility amenities. |
| FACILITY_AMENITY | Connects facilities to amenities. |
| CAMPER | Stores customer information. |
| RESERVATION | Tracks facility bookings. |
| PAYMENT | Records reservation payments. |
| EXTRA_ITEM | Stores optional products and services. |
| RESERVATION_EXTRA | Tracks extras purchased with reservations. |

The database uses primary keys, foreign keys, and junction tables to maintain data integrity and reduce redundancy.

## Project Structure

- `app.py`: Main Flask application.
- `database.py`: Database connection and operations.
- `schema.sql`: SQL database and table definitions.
- `seed_data.sql`: Sample data for testing.
- `requirements.txt`: Required Python packages.
- `templates/`: HTML pages.
- `static/`: CSS and other static files.
- `README.md`: Project documentation.

## Installation and Setup

1. Clone or download the GitHub repository.
2. Install Python and MySQL.
3. Install the required Python packages:

```bash
pip install -r requirements.txt
```

4. Execute `schema.sql` in MySQL to create the database and tables.
5. Execute `seed_data.sql` to populate the database with sample data.
6. Configure the MySQL connection in `database.py`.
7. Start the Flask application:

```bash
python app.py
```

8. Open the application in a web browser:

```text
http://127.0.0.1:5000
```

## Example Use Case

A camper looking for an RV site selects their desired dates and filters the available facilities for a 50-amp electrical hookup. The camper selects an available site, enters their information, adds any optional extras, and completes their reservation.

Campground staff can then view the reservation, track payment information, and update the reservation status when the camper arrives.

## Project Objective

The objective of this project is to demonstrate relational database design and the integration of a database with a functional web application. The system demonstrates SQL queries, table relationships, data integrity, and database operations in a practical business environment.

## Course Information

Course: CS 3520

Project: Cottonwood Creek Campgrounds

## Disclaimer

This application was developed for educational purposes. Payment processing is simulated and does not handle actual financial transactions.
