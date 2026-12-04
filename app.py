from contextlib import closing
from datetime import date

from flask import Flask, abort, redirect, render_template, request, url_for

from database import connect

app = Flask(__name__)

FACILITY_QUERY = """
    SELECT f.facility_id, f.spot_code, f.max_capacity, f.max_rv_length_ft,
           f.status, c.name AS campground_name, t.type_name,
           t.billing_unit, t.base_rate
    FROM facility AS f
    JOIN campground AS c ON c.campground_id = f.campground_id
    JOIN facility_type AS t ON t.facility_type_id = f.facility_type_id
"""


def get_amenities(cursor, facility_id):
    cursor.execute(
        """
        SELECT a.amenity_name
        FROM facility_amenity AS fa
        JOIN amenity AS a ON a.amenity_id = fa.amenity_id
        WHERE fa.facility_id = %s
        ORDER BY a.amenity_name
        """,
        (facility_id,),
    )
    return [row["amenity_name"] for row in cursor.fetchall()]


@app.get("/")
def index():
    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        cursor.execute("SELECT type_name FROM facility_type ORDER BY type_name")
        facility_types = cursor.fetchall()

        cursor.execute("SELECT * FROM amenity ORDER BY amenity_name")
        amenities = cursor.fetchall()

    return render_template(
        "index.html",
        facility_types=facility_types,
        amenities=amenities
    )


@app.get("/facilities")
def facilities():
    start_date = request.args.get("start_date", "")
    end_date = request.args.get("end_date", "")
    booking_type = request.args.get("booking_type", "")
    facility_type = request.args.get("facility_type", "")
    amenity = request.args.get("amenity", type=int)
    guests = request.args.get("num_guests", type=int)

    query = FACILITY_QUERY + " WHERE 1 = 1"
    params = []

    if request.args:
        query += " AND f.status = 'Available'"

    if guests is not None:
        if guests < 1:
            abort(400)

        query += " AND f.max_capacity >= %s"
        params.append(guests)

    if booking_type == "Overnight":
        query += " AND t.billing_unit = 'Per Night'"
    elif booking_type == "Day-Use":
        query += " AND t.billing_unit = 'Per Day'"

    if facility_type:
        query += " AND t.type_name = %s"
        params.append(facility_type)

    if amenity:
        query += """
            AND EXISTS (
                SELECT 1
                FROM facility_amenity AS fa
                WHERE fa.facility_id = f.facility_id
                AND fa.amenity_id = %s
            )
        """
        params.append(amenity)

    if start_date:
        try:
            start = date.fromisoformat(start_date)
            end = date.fromisoformat(end_date) if end_date else start
        except ValueError:
            abort(400)

        if start < date.today() or end < start:
            abort(400)

        if end == start:
            query += " AND t.billing_unit = 'Per Day'"

        query += """
            AND NOT EXISTS (
                SELECT 1
                FROM reservation AS r
                WHERE r.facility_id = f.facility_id
                AND r.status <> 'Cancelled'
                AND (
                    (
                        t.billing_unit = 'Per Night'
                        AND r.start_date < %s
                        AND (
                            (r.booking_type = 'Overnight' AND r.end_date > %s)
                            OR
                            (r.booking_type = 'Day-Use' AND r.end_date >= %s)
                        )
                    )
                    OR
                    (
                        t.billing_unit = 'Per Day'
                        AND r.start_date <= %s
                        AND (
                            (r.booking_type = 'Overnight' AND r.end_date > %s)
                            OR
                            (r.booking_type = 'Day-Use' AND r.end_date >= %s)
                        )
                    )
                )
            )
        """
        params.extend([end, start, start, start, start, start])

    query += " ORDER BY c.name, f.spot_code"

    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        cursor.execute(query, tuple(params))
        sites = cursor.fetchall()

        cursor.execute("""
            SELECT fa.facility_id, a.amenity_name
            FROM facility_amenity AS fa
            JOIN amenity AS a ON a.amenity_id = fa.amenity_id
            ORDER BY a.amenity_name
        """)

        amenities = {}

        for row in cursor.fetchall():
            amenities.setdefault(
                row["facility_id"], []
            ).append(row["amenity_name"])

    return render_template(
        "facilities.html",
        sites=sites,
        amenities=amenities
    )

@app.route("/facilities/<int:facility_id>/book", methods=["GET", "POST"])
def book(facility_id):
    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        if request.method == "POST":
            db.start_transaction(isolation_level="READ COMMITTED")
            cursor.execute(
                "SELECT facility_id FROM facility WHERE facility_id = %s FOR UPDATE",
                (facility_id,),
            )
            if cursor.fetchone() is None:
                abort(404)

        cursor.execute(FACILITY_QUERY + " WHERE f.facility_id = %s", (facility_id,))
        site = cursor.fetchone()
        if site is None:
            abort(404)

        amenities = get_amenities(cursor, facility_id)
        cursor.execute("SELECT * FROM extra_item ORDER BY item_name")
        extras = cursor.fetchall()
        error = None
        status_code = 200

        if request.method == "POST":
            reservation_id, error, status_code = save_reservation(cursor, site)
            if reservation_id is not None:
                db.commit()
                return redirect(
                    url_for("confirmation", reservation_id=reservation_id),
                    code=303,
                )
            db.rollback()

    return render_template(
        "reservation.html",
        site=site,
        amenities=amenities,
        extras=extras,
        today=date.today().isoformat(),
        error=error,
    ), status_code


def save_reservation(cursor, site):
    if site["status"] != "Available":
        return None, "This site is currently unavailable.", 409

    overnight = site["billing_unit"] == "Per Night"

    try:
        start = date.fromisoformat(request.form.get("start_date", ""))
        end = date.fromisoformat(request.form.get("end_date", "")) if overnight else start
        guests = int(request.form.get("num_guests", ""))
    except ValueError:
        return None, "Enter valid dates and a whole number of guests.", 400

    if start < date.today():
        return None, "Choose a reservation date of today or later.", 400

    if overnight and end <= start:
        return None, "Checkout must be after check-in.", 400

    if not 1 <= guests <= site["max_capacity"]:
        return None, f"Enter between 1 and {site['max_capacity']} guests.", 400

    cursor.execute(
        """
        SELECT reservation_id
        FROM reservation
        WHERE facility_id = %s
          AND status <> 'Cancelled'
          AND (
              (booking_type = 'Overnight' AND start_date < %s AND end_date > %s)
              OR
              (booking_type = 'Day-Use' AND start_date < %s AND end_date >= %s)
          )
        LIMIT 1
        """ if overnight else """
        SELECT reservation_id
        FROM reservation
        WHERE facility_id = %s
          AND status <> 'Cancelled'
          AND start_date <= %s
          AND (
              (booking_type = 'Overnight' AND end_date > %s)
              OR
              (booking_type = 'Day-Use' AND end_date >= %s)
          )
        LIMIT 1
        """,
        (site["facility_id"], end, start, end, start)
        if overnight else (site["facility_id"], start, start, start),
    )
    if cursor.fetchone() is not None:
        return None, "This site is already booked for those dates.", 409

    first_name = request.form.get("first_name", "").strip()
    last_name = request.form.get("last_name", "").strip()
    email = request.form.get("email", "").strip().lower()
    phone = request.form.get("phone", "").strip()
    emergency_contact = request.form.get("emergency_contact", "").strip()

    if not all([first_name, last_name, email, phone]):
        return None, "Complete all required customer information.", 400

    if (
        len(first_name) > 80
        or len(last_name) > 80
        or len(email) > 150
        or len(phone) > 25
        or len(emergency_contact) > 150
        or "@" not in email
    ):
        return None, "Enter valid customer information.", 400

    cursor.execute(
        """
        INSERT INTO camper
            (first_name, last_name, email, phone, emergency_contact)
        VALUES (%s, %s, %s, %s, %s)
        ON DUPLICATE KEY UPDATE
            camper_id = LAST_INSERT_ID(camper_id)
        """,
        (first_name, last_name, email, phone, emergency_contact or None),
    )

    camper = {"camper_id": cursor.lastrowid}

    cursor.execute(
        """
        INSERT INTO reservation
            (camper_id, facility_id, start_date, end_date, booking_type,
             num_guests, status)
        VALUES (%s, %s, %s, %s, %s, %s, 'Pending')
        """,
        (
            camper["camper_id"],
            site["facility_id"],
            start,
            end,
            "Overnight" if overnight else "Day-Use",
            guests,
        ),
    )
    reservation_id = cursor.lastrowid

    cursor.execute("SELECT extra_item_id FROM extra_item")
    extras = cursor.fetchall()

    for extra in extras:
        extra_id = extra["extra_item_id"]

        try:
            quantity = int(request.form.get(f"extra_{extra_id}", "0"))
        except ValueError:
            return None, "Enter a valid quantity for extras.", 400

        if quantity < 0 or quantity > 100:
            return None, "Invalid extra quantity.", 400

        if quantity > 0:
            cursor.execute(
                """
                INSERT INTO reservation_extra
                    (reservation_id, extra_item_id, quantity)
                VALUES (%s, %s, %s)
                """,
                (reservation_id, extra_id, quantity),
            )

    return reservation_id, None, 201
def get_reservation_extras(cursor, reservation_id):
    cursor.execute(
        """
        SELECT e.item_name, e.unit_price, re.quantity,
               e.unit_price * re.quantity AS subtotal
        FROM reservation_extra AS re
        JOIN extra_item AS e
            ON re.extra_item_id = e.extra_item_id
        WHERE re.reservation_id = %s
        """,
        (reservation_id,),
    )

    return cursor.fetchall()
@app.get("/reservations/<int:reservation_id>")
def confirmation(reservation_id):
    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        cursor.execute(
            """
            SELECT r.reservation_id, r.start_date, r.end_date, r.booking_type,
                   r.num_guests, r.status, f.spot_code,
                   c.name AS campground_name, t.base_rate
            FROM reservation AS r
            JOIN facility AS f ON f.facility_id = r.facility_id
            JOIN campground AS c ON c.campground_id = f.campground_id
            JOIN facility_type AS t ON t.facility_type_id = f.facility_type_id
            WHERE r.reservation_id = %s
            """,
            (reservation_id,),
        )
        reservation = cursor.fetchone()
        extras = get_reservation_extras(cursor, reservation_id)

    if reservation is None:
        abort(404)

    nights = (reservation["end_date"] - reservation["start_date"]).days
    units = nights if reservation["booking_type"] == "Overnight" else 1
    base_price = reservation["base_rate"] * units
    extras_total = sum(extra["subtotal"] for extra in extras)
    total = base_price + extras_total

    return render_template(
        "confirmation.html",
        reservation=reservation,
        base_price=base_price,
        extras=extras,
        extras_total=extras_total,
        total=total
    )
@app.route("/reservations/<int:reservation_id>/checkout", methods=["GET", "POST"])
def checkout(reservation_id):
    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        cursor.execute(
            """
            SELECT r.*, f.spot_code, t.base_rate
            FROM reservation AS r
            JOIN facility AS f ON f.facility_id = r.facility_id
            JOIN facility_type AS t
                ON t.facility_type_id = f.facility_type_id
            WHERE r.reservation_id = %s
            FOR UPDATE
            """,
            (reservation_id,),
        )
        reservation = cursor.fetchone()

        if reservation is None:
            abort(404)

        if reservation["status"] != "Pending":
            return redirect(
                url_for("confirmation", reservation_id=reservation_id)
            )

        nights = (
            reservation["end_date"] - reservation["start_date"]
        ).days

        units = nights if reservation["booking_type"] == "Overnight" else 1
        base_price = reservation["base_rate"] * units
        extras = get_reservation_extras(cursor, reservation_id)
        extras_total = sum(extra["subtotal"] for extra in extras)
        total = base_price + extras_total

        if request.method == "POST":
            payment_method = request.form.get("payment_method")

            if payment_method not in ("Credit Card", "Debit Card"):
                abort(400)

            cursor.execute(
                """
                INSERT INTO payment
                    (reservation_id, amount, payment_date,
                     payment_method, payment_status)
                VALUES (%s, %s, %s, %s, 'Paid')
                """,
                (reservation_id, total, date.today(), payment_method),
            )

            cursor.execute(
                """
                UPDATE reservation
                SET status = 'Confirmed'
                WHERE reservation_id = %s
                """,
                (reservation_id,),
            )

            db.commit()

            return redirect(
                url_for("confirmation", reservation_id=reservation_id),
                code=303,
            )

    return render_template(
        "checkout.html",
        reservation=reservation,
        base_price=base_price,
        extras=extras,
        extras_total=extras_total,
        total=total,
    )
    

    return render_template(
        "checkout.html",
        reservation=reservation,
        total=total,
    )
@app.get("/dashboard")
def dashboard():
    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        cursor.execute("SELECT COUNT(*) AS total FROM facility")
        total_facilities = cursor.fetchone()["total"]

        cursor.execute("""
            SELECT COUNT(DISTINCT facility_id) AS total
            FROM reservation
            WHERE status = 'Checked-In'
        """)
        occupied_facilities = cursor.fetchone()["total"]

        cursor.execute("SELECT COUNT(*) AS total FROM reservation")
        total_reservations = cursor.fetchone()["total"]

        cursor.execute("""
            SELECT COALESCE(SUM(amount), 0) AS total
            FROM payment
            WHERE payment_status = 'Paid'
        """)
        total_revenue = cursor.fetchone()["total"]

        cursor.execute("""
            SELECT r.*, c.first_name, c.last_name, f.spot_code
            FROM reservation AS r
            JOIN camper AS c ON r.camper_id = c.camper_id
            JOIN facility AS f ON r.facility_id = f.facility_id
            WHERE r.status IN ('Pending', 'Confirmed', 'Checked-In')
            ORDER BY r.start_date
        """)
        reservations = cursor.fetchall()

    return render_template(
        "dashboard.html",
        total_facilities=total_facilities,
        occupied_facilities=occupied_facilities,
        total_reservations=total_reservations,
        total_revenue=total_revenue,
        reservations=reservations
    )
@app.get("/my_reservations")
def my_reservations():
    email = request.args.get("email", "").strip()
    reservations = []

    if email:
        with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
            cursor.execute(
                """
                SELECT r.*, f.spot_code, t.type_name
                FROM reservation AS r
                JOIN camper AS c ON r.camper_id = c.camper_id
                JOIN facility AS f ON r.facility_id = f.facility_id
                JOIN facility_type AS t ON f.facility_type_id = t.facility_type_id
                WHERE c.email = %s
                ORDER BY r.start_date DESC
                """,
                (email,),
            )
            reservations = cursor.fetchall()

    return render_template(
        "my_reservations.html",
        reservations=reservations
    )
@app.route("/manage_facilities", methods=["GET", "POST"])
def manage_facilities():
    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        if request.method == "POST":
            facility_id = request.form.get("facility_id", type=int)
            status = request.form.get("status")

            if facility_id is None:
                abort(400)

            if status not in ("Available", "Maintenance", "Closed"):
                abort(400)

            cursor.execute(
                """
                UPDATE facility
                SET status = %s
                WHERE facility_id = %s
                """,
                (status, facility_id),
            )

            db.commit()

            return redirect(url_for("manage_facilities"), code=303)

        cursor.execute(
            FACILITY_QUERY + " ORDER BY c.name, f.spot_code"
        )
        facilities = cursor.fetchall()

    return render_template(
        "manage_facilities.html",
        facilities=facilities
    )
@app.post("/reservations/<int:reservation_id>/status")
def update_reservation_status(reservation_id):
    status = request.form.get("status")

    transitions = {
        "Checked-In": "Confirmed",
        "Completed": "Checked-In"
    }

    if status not in transitions:
        abort(400)

    with closing(connect()) as db, closing(db.cursor(dictionary=True)) as cursor:
        cursor.execute(
            """
            UPDATE reservation
            SET status = %s
            WHERE reservation_id = %s
            AND status = %s
            """,
            (status, reservation_id, transitions[status]),
        )

        if cursor.rowcount == 0:
            abort(409)

        db.commit()

    return redirect(url_for("dashboard"), code=303)
if __name__ == "__main__":
    app.run(debug=True)
