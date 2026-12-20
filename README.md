# EventHive – Event Management System

## Project Overview

EventHive is a PostgreSQL database project designed for an event management system.

It stores user information, event details, and booking records. It helps manage event organizers, attendees, event bookings, available seats, and ticket sales.

This project demonstrates relational database design using Primary Keys, Foreign Keys, constraints, and SQL queries.

---

## Design Considerations

- The database consists of three tables: `users`, `events`, and `bookings`.
- One user can organize multiple events.
- One user can make multiple bookings.
- One event can have multiple bookings.
- The `bookings` table connects users and events.
- User roles are `attendee` and `organizer`.
- Booking statuses are `confirmed` and `cancelled`.
- Email addresses must be unique.
- Event prices and booking prices use `NUMERIC(10,2)`.
- Total seats must be greater than zero.
- Available seats must be between zero and total seats.
- Booking status defaults to `confirmed`.
- Cancelled bookings remain in booking history but are excluded from ticket sales and revenue calculations.

---

## Database Tables

### 1. Users Table

Stores information about users, including attendees and organizers.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `name` – User's name.
- `email` – Unique email address.
- `password_hash` – Hashed password.
- `role` – User role (`attendee` or `organizer`).
- `created_at` – Record creation timestamp.
- `updated_at` – Record update timestamp.

### 2. Events Table

Stores information about events organized by users.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `title` – Event title.
- `description` – Event description.
- `category` – Event category.
- `date` – Event date and time.
- `location` – Event location.
- `total_seats` – Total number of seats.
- `available_seats` – Number of available seats.
- `price` – Ticket price.
- `organizer_id` – Foreign Key referencing `users(id)`.
- `created_at` – Record creation timestamp.
- `updated_at` – Record update timestamp.

### 3. Bookings Table

Stores booking information and connects users with events.

**Attributes:**

- `id` – Primary Key, auto-generated.
- `event_id` – Foreign Key referencing `events(id)`.
- `attendee_id` – Foreign Key referencing `users(id)`.
- `tickets_booked` – Number of tickets booked.
- `total_price` – Total booking price.
- `status` – Booking status (`confirmed` or `cancelled`).
- `created_at` – Record creation timestamp.
- `updated_at` – Record update timestamp.

---

## Table Relationships

| Relationship | Type | Description |
|---|---|---|
| Users → Events | 1:N | One user can organize multiple events. |
| Users → Bookings | 1:N | One user can make multiple bookings. |
| Events → Bookings | 1:N | One event can have multiple bookings. |
| Users ↔ Events | M:N | Users can book multiple events, and events can have multiple users through the bookings table. |

The `bookings` table works as a junction table between users and events.

---

## Entity Relationship Diagram (ERD)

The database structure and relationships are shown in the following ERD:

[View EventHive ERD](https://drawsql.app/teams/yeasmin-julie/diagrams/eventhive)

---

## SQL Queries Explanation

All four SQL queries are included in the `queries.sql` file.

### Query 1: Booking History (INNER JOIN)

**Requirement:**

Show booking history with attendee names, event details, ticket quantities, total prices, and booking statuses.

**Explanation:**

This query uses INNER JOIN to connect the `bookings`, `users`, and `events` tables.

It retrieves booking information along with the attendee's name and event title.

Both confirmed and cancelled bookings are included.

The results are sorted by booking ID in ascending order.

### Query 2: Events with No Booking History (NOT EXISTS)

**Requirement:**

Find events that have never been booked.

**Explanation:**

This query uses NOT EXISTS to check whether an event has any matching booking records.

It returns only events that have no booking history.

Cancelled bookings are also considered booking history because the query does not filter by booking status.

The results are sorted by event ID in ascending order.

### Query 3: Available Tech Events (WHERE)

**Requirement:**

Find available tech events with at least one available seat and an event date on or after February 1, 2027, at 9:00 AM (+06).

**Explanation:**

This query uses WHERE to filter events based on three conditions:

- The category must be `tech`.
- Available seats must be at least 1.
- The event date must be on or after the specified date and time.

The results are sorted by event date first and event ID second, both in ascending order.

### Query 4: Ticket Sales and Revenue (GROUP BY and HAVING)

**Requirement:**

Calculate confirmed bookings, total tickets sold, and revenue for events with more than two confirmed bookings.

**Explanation:**

This query uses INNER JOIN to connect the `events` and `bookings` tables.

WHERE filters only confirmed bookings and excludes cancelled bookings.

GROUP BY groups booking records by event ID and event title.

COUNT calculates the number of confirmed bookings.

SUM calculates the total tickets sold and total revenue.

HAVING filters the grouped results and keeps only events with more than two confirmed bookings.

Finally, the results are sorted by revenue in descending order and event ID in ascending order.

---

## Key Features

- Three related PostgreSQL database tables.
- Primary Keys and Foreign Keys.
- Unique and CHECK constraints.
- User roles and booking status validation.
- One-to-Many and Many-to-Many relationships.
- INNER JOIN for booking history.
- NOT EXISTS for finding events without bookings.
- WHERE for filtering available tech events.
- GROUP BY and HAVING for grouped results.
- COUNT and SUM for booking and revenue calculations.

---

## Technologies Used

- PostgreSQL
- SQL
- Beekeeper Studio
- DrawSQL

---

## Viva Video

1- https://drive.google.com/file/d/1Onwq_LJtmm9NzqJAcyRdoq4P3zFp-ud2/view?usp=sharing
2- https://drive.google.com/file/d/1iS0ouKM95nvhvMNsm6B78KlEX-N4cPRp/view?usp=sharing
3- https://drive.google.com/file/d/1qJsHwYRZLePbcF9vRCCmKlqGB0RQS86Z/view?usp=sharing
4- https://drive.google.com/file/d/1vXxZbFaZniVD4vnk5m4FLOSAN1pwepZP/view?usp=sharing

---

## Conclusion

EventHive demonstrates relational database design and SQL query techniques using PostgreSQL.

It provides a structured way to manage users, events, and bookings while maintaining data relationships and generating useful booking and revenue reports.