# Little Lemon Database Engineer Capstone

## Implementation status
Includes proposed MySQL schema, the five required stored procedures and a Python client. MySQL execution has not been verified. The Workbench `.mwb`, PNG evidence, official-source Tableau workbook and GitHub publication are still pending. Do not represent this repository as a completed submission until these are present.

## Run
On a new local test schema, execute `sql/01_schema.sql`, `sql/02_procedures.sql` and optionally `sql/03_test_data.sql` in that order using MySQL Workbench or the mysql CLI. The seed file contains synthetic data and is intended for one execution against empty tables. These scripts create a dedicated LittleLemonCapstone schema and never drop an existing database. Use a separate schema for any production data.

Install requirements, then set MYSQL_USER and MYSQL_PASSWORD in your environment. Optional MYSQL_HOST and MYSQL_PORT default to 127.0.0.1:3306. Run `python3 client.py`. Never commit credentials.

## Model
Customers have many bookings and orders. RestaurantTables have many bookings over different dates. Orders reference a customer, menu, optional booking and staff member. MenuContents resolves the many-to-many relationship between menus and items. OrderDeliveryStatus references one order.

Booking uniqueness is one table per date, matching the exercise's simplified daily reservation model. A real restaurant needs time slots and duration overlap rules. The database unique index rejects simultaneous conflicting insert/update requests. ManageBooking reports availability; it does not itself reserve a table.

## Procedure contracts
- GetMaxQuantity(): returns maximum order quantity; NULL for an empty Orders table.
- ManageBooking(date, table): returns availability of the daily table reservation.
- AddBooking(id, customer, table, date): inserts a booking, committing on success and rolling back on failure.
- UpdateBooking(id, date): changes a booking date; conflicts are rejected by the unique constraint.
- CancelBooking(id): deletes a booking, retaining historical orders via a nullable booking reference.

## Required validation before submission
1. Deploy to MySQL; record version and successful execution output.
2. Verify GetMaxQuantity returns 3 for the synthetic seed.
3. Add booking 2 for customer 2 at table 2 on 2026-12-02; verify success.
4. Attempt a second reservation for that table/date; verify rejection and no extra row.
5. Update booking 2 to 2026-12-03; verify the date changes.
6. Cancel booking 2; verify it is absent. Verify missing IDs produce errors.
7. Test two concurrent attempts on the same table/date; exactly one must succeed.
8. Export the EER diagram as PNG and save the Workbench model.
9. Use the official LittleLemon_data.xlsx in Tableau, create required worksheets/dashboard, save the packaged workbook and PNG evidence.
10. Commit and push this project to GitHub; use the actual repository URL in Coursera.
