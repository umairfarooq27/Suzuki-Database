-- Roll No: 22i-2508  Umair Farooq Assignment: 02
/*
    SUZUKI DATABASE IMPLEMENTATION
    Part 5: Schema Evolution - Electric Vehicles
    Suzuki now introduces Electric Vehicles (EVs) using the same IS-A pattern.
*/

USE suzuki_db;

-- Add a new table: ELECTRIC_VEHICLE
-- This table represents specialized information for electrical propulsion vehicles.
CREATE TABLE ELECTRIC_VEHICLE (
    vehicle_id INT PRIMARY KEY,
    battery_capacity DECIMAL(6,2) NOT NULL, -- in kWh
    charging_time DECIMAL(4,2) NOT NULL,    -- in hours
    driving_range INT NOT NULL,             -- in km
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id)
);

-- Insert 3 sample EV records
-- Step 1: Insert base vehicles first
INSERT INTO VEHICLE (model_name, variant, year_of_manufacture, launch_date, base_price, num_seats, num_doors, num_tyres, color_id) VALUES
('Across PHEV', 'automatic', 2024, '2024-05-01', 12500000.00, 5, 4, 4, 8),
('eVX', 'automatic', 2025, '2025-01-10', 8500000.00, 5, 4, 4, 1),
('Fronx EV', 'automatic', 2024, '2024-11-15', 6500000.00, 5, 4, 4, 9);

-- Step 2: Insert into the ELECTRIC_VEHICLE subtype table
-- Assuming vehicle_ids are auto-incremented to 13, 14, 15
INSERT INTO ELECTRIC_VEHICLE (vehicle_id, battery_capacity, charging_time, driving_range) VALUES
(13, 18.10, 2.50, 75),
(14, 60.00, 8.00, 550),
(15, 45.00, 6.00, 400);

/*
    SCHEMA EVOLUTION APPROACH EXPLANATION:
    1. A new subtype table (ELECTRIC_VEHICLE) was chosen to maintain the existing IS-A pattern
       (disjoint specialization) used for CAR, TRUCK, and MOTORCYCLE.
    2. This approach (Table Per Type) allows for storing attributes unique to EVs (like battery capacity)
       without adding nullable columns to the base VEHICLE table.
    3. DESIGN DECISION NOTE: In a strictly disjoint specialization model, a specific vehicle_id should
       only exist in one subtype table (e.g., CAR or ELECTRIC_VEHICLE). With the addition of EVs,
       a vehicle is either an ICE (internal combustion engine) vehicle (CAR/TRUCK/MOTORCYCLE)
       or an ELECTRIC_VEHICLE. This ensures data integrity and clarity in the schema hierarchy.
*/
