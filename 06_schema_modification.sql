-- Roll No: 22i-2508  Umair Farooq Assignment: 02
/*
    SUZUKI DATABASE IMPLEMENTATION
    Part 6: Schema Modification
    Implementing ALTER TABLE and DROP TABLE operations for database maintenance.
*/

USE suzuki_db;

-- Task 1 — ALTER TABLE to add a new column: date_of_birth
-- Rationale: Adding DOB is necessary for customer age verification and personalized marketing.
ALTER TABLE CUSTOMER ADD COLUMN date_of_birth DATE NULL;

-- Task 2 — ALTER TABLE to modify an existing column: model_name
-- Rationale: Increasing length for longer model names (e.g., special editions or hybrid designations).
ALTER TABLE VEHICLE MODIFY COLUMN model_name VARCHAR(150) NOT NULL;

-- Task 3 — DROP TABLE with no dependencies: CUSTOMER_SHOWROOM
-- Rationale: Removing the registration table as part of a system migration or streamlining.
DROP TABLE IF EXISTS CUSTOMER_SHOWROOM;

-- Task 4 — DROP TABLE with dependencies (demonstrating why it will fail)
-- Attempting to DROP the VEHICLE table will fail because it is referenced by:
-- CAR, TRUCK, MOTORCYCLE, VEHICLE_ACCESSORY, SHOWROOM_VEHICLE, 
-- SUPPLIER_BOOKING, CUSTOMER_BOOKING, and now ELECTRIC_VEHICLE.
/*
    -- ATTEMPTED QUERY:
    DROP TABLE VEHICLE;

    -- EXPECTED ERROR OUTPUT (approximate):
    -- Error Code: 3730. Cannot drop table 'VEHICLE' referenced by a foreign key constraint 'CAR_ibfk_1' on table 'CAR'.
    -- (The exact message depends on the database engine's constraint name auto-generation).
*/
