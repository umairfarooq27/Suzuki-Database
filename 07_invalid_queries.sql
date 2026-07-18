-- Roll No: 22i-2508  Umair Farooq Assignment: 02
/*
    SUZUKI DATABASE IMPLEMENTATION
    Part 7: Invalid Queries (Constraint Violations)
    This script contains queries that intentionally produce errors to
    demonstrate database constraints and business rules.
    DO NOT RUN IN SEQUENCE.
*/

USE suzuki_db;

-- 1. Violation of Business Rule (Booking date after vehicle launch date)
-- Constraint: booking_date < (SELECT launch_date FROM VEHICLE WHERE vehicle_id = vehicle_id)
-- VIOLATION: The launch date for vehicle 1 (Alto manual 2023) is 2023-01-15.
-- ATTEMPT: Booking date 2023-10-10.
-- NOTE: In MySQL 8.0, subqueries in CHECK constraints are not supported.
-- This script demonstrates the logical violation which we would usually handle with triggers.
/*
    -- ATTEMPTED QUERY:
    INSERT INTO SUPPLIER_BOOKING (supplier_id, vehicle_id, booking_date, advance_payment, remaining_amount, shipment_charges, shipment_address, status) 
    VALUES (1, 1, '2023-10-10', 450000.00, 1800000.00, 15000.00, 'Port Qasim', 'active');
    
    -- REASON FOR FAILURE: Booking must occur before launch date.
*/


-- 2. Violation of Foreign Key Constraint (Referencing non-existent vehicle)
-- ATTEMPT: Insert a car with vehicle_id 999 (which does not exist in VEHICLE).
-- EXPECTED ERROR: Error Code 1452 (Cannot add or update a child row: a foreign key constraint fails).
/*
    INSERT INTO CAR (vehicle_id, body_type) VALUES (999, 'sedan');
*/


-- 3. Attempt to Insert Duplicate Primary Key into COLOR
-- ATTEMPT: Insert another color with ID 1 (already taken by 'White').
-- EXPECTED ERROR: Error Code 1062 (Duplicate entry '1' for key 'PRIMARY').
/*
    INSERT INTO COLOR (color_id, color_name, price_pct_increase) VALUES (1, 'Purple', 10.00);
*/


-- 4. Attempt to DROP Table with Dependencies
-- ATTEMPT: Drop VEHICLE table while CAR, TRUCK, and MOTORCYCLE still reference it.
-- EXPECTED ERROR: Error Code 3730 (Cannot drop table referenced by a foreign key constraint).
/*
    DROP TABLE VEHICLE;
*/


-- 5. Violation of NOT NULL Constraint
-- ATTEMPT: Insert into VEHICLE with a NULL base_price.
-- EXPECTED ERROR: Error Code 1048 (Column 'base_price' cannot be null).
/*
    INSERT INTO VEHICLE (model_name, variant, year_of_manufacture, launch_date, base_price, num_seats, num_doors, num_tyres, color_id) 
    VALUES ('Liana', 'manual', 2024, '2024-06-01', NULL, 5, 4, 4, 1);
*/
