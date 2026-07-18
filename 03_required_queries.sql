-- Roll No: 22i-2508  Umair Farooq Assignment: 02
/*
    SUZUKI DATABASE IMPLEMENTATION
    Part 3: Required Queries
    This script contains 10 simple and 10 complex queries as specified
    in the assignment requirements.
*/

USE suzuki_db;

-- =======================================================
-- SIMPLE QUERIES
-- =======================================================

-- Q1: Total number of vehicles manufactured by Suzuki
SELECT COUNT(*) AS total_vehicles FROM VEHICLE;

-- Q2: Most expensive car manufactured by Suzuki
SELECT V.model_name, V.base_price 
FROM VEHICLE V
JOIN CAR C ON V.vehicle_id = C.vehicle_id
ORDER BY V.base_price DESC
LIMIT 1;

-- Q3: All automatic cars
SELECT V.model_name, V.variant, V.year_of_manufacture
FROM VEHICLE V
JOIN CAR C ON V.vehicle_id = C.vehicle_id
WHERE V.variant = 'automatic';

-- Q4: Number of vehicles that have 4 tyres
SELECT COUNT(*) AS vehicles_with_4_tyres 
FROM VEHICLE 
WHERE num_tyres = 4;

-- Q5: Oldest model car
SELECT V.model_name, V.year_of_manufacture
FROM VEHICLE V
JOIN CAR C ON V.vehicle_id = C.vehicle_id
ORDER BY V.year_of_manufacture ASC
LIMIT 1;

-- Q6: Add a new customer
INSERT INTO CUSTOMER (cnic, first_name, last_name, address, phone_number, email) 
VALUES ('1234', 'Alex', 'Brown', 'House 123, Street 234, Xyz Colony', '0300-1234567', 'alex@example.com');

-- Q7: List all customers
SELECT * FROM CUSTOMER;

-- Q8: Delete a specific vehicle (vehicle_id = 1)
-- Note: Must delete from sub-type table first due to FK constraints
DELETE FROM CAR WHERE vehicle_id = 1;
DELETE FROM VEHICLE_ACCESSORY WHERE vehicle_id = 1;
DELETE FROM SHOWROOM_VEHICLE WHERE vehicle_id = 1;
DELETE FROM SUPPLIER_BOOKING WHERE vehicle_id = 1;
DELETE FROM CUSTOMER_BOOKING WHERE vehicle_id = 1;
DELETE FROM VEHICLE WHERE vehicle_id = 1;

-- Q9: Update price of a specific model, increase by 10%
UPDATE VEHICLE 
SET base_price = base_price * 1.10
WHERE model_name = 'Alto';

-- Q10: Cancel a booking made by a supplier
UPDATE SUPPLIER_BOOKING
SET status = 'cancelled',
    cancellation_date = CURDATE(),
    cancellation_fee = advance_payment * 0.05
WHERE booking_id = 1;


-- =======================================================
-- COMPLEX QUERIES
-- =======================================================

-- CQ1: Sales of cars in a particular month (March)
SELECT CB.booking_id, V.model_name, CB.booking_date
FROM CUSTOMER_BOOKING CB
JOIN VEHICLE V ON CB.vehicle_id = V.vehicle_id
JOIN CAR C ON V.vehicle_id = C.vehicle_id
WHERE MONTH(CB.booking_date) = 3;

-- CQ2: All vehicles available in a specific showroom (Showroom Number 1)
SELECT V.model_name, S.showroom_name
FROM SHOWROOM_VEHICLE SV
JOIN VEHICLE V ON SV.vehicle_id = V.vehicle_id
JOIN SHOWROOM S ON SV.showroom_number = S.showroom_number
WHERE SV.availability_status = TRUE AND S.showroom_number = 1;

-- CQ3: How many models supplied by a specific supplier
SELECT S.company_name, COUNT(DISTINCT SB.vehicle_id) AS models_supplied
FROM SUPPLIER_BOOKING SB
JOIN SUPPLIER S ON SB.supplier_id = S.supplier_id
GROUP BY S.supplier_id;

-- CQ4: Supplier with highest number of sales (based on completed bookings)
SELECT S.company_name, COUNT(*) AS total_sales
FROM SUPPLIER_BOOKING SB
JOIN SUPPLIER S ON SB.supplier_id = S.supplier_id
GROUP BY S.supplier_id
ORDER BY total_sales DESC
LIMIT 1;

-- CQ5: Showroom with highest number of vehicles
SELECT S.showroom_name, COUNT(*) AS vehicle_count
FROM SHOWROOM_VEHICLE SV
JOIN SHOWROOM S ON SV.showroom_number = S.showroom_number
GROUP BY S.showroom_number
ORDER BY vehicle_count DESC
LIMIT 1;

-- CQ6: All booked cars
SELECT CB.booking_id, V.model_name, C.body_type
FROM CUSTOMER_BOOKING CB
JOIN VEHICLE V ON CB.vehicle_id = V.vehicle_id
JOIN CAR C ON V.vehicle_id = C.vehicle_id;

-- CQ7: Total booking amount of cars only
SELECT SUM(COALESCE(CB.advance_payment, 0) + COALESCE(CB.full_payment, 0)) AS total_car_booking_amount
FROM CUSTOMER_BOOKING CB
JOIN VEHICLE V ON CB.vehicle_id = V.vehicle_id
JOIN CAR C ON V.vehicle_id = C.vehicle_id;

-- CQ8: Names of customers who pick up from company showroom (e.g., Karachi showroom)
SELECT DISTINCT C.first_name, C.last_name, S.showroom_name
FROM CUSTOMER_BOOKING CB
JOIN CUSTOMER C ON CB.cnic = C.cnic
JOIN SHOWROOM S ON CB.pickup_showroom_id = S.showroom_number;

-- CQ9: Supplier who cancels the most registrations
SELECT S.company_name, COUNT(*) AS cancellation_count
FROM SUPPLIER_BOOKING SB
JOIN SUPPLIER S ON SB.supplier_id = S.supplier_id
WHERE SB.status = 'cancelled'
GROUP BY S.supplier_id
ORDER BY cancellation_count DESC
LIMIT 1;

-- CQ10: Sales of vehicles in Islamabad
SELECT CB.booking_id, V.model_name, S.city
FROM CUSTOMER_BOOKING CB
JOIN SHOWROOM S ON CB.pickup_showroom_id = S.showroom_number
JOIN VEHICLE V ON CB.vehicle_id = V.vehicle_id
WHERE S.city = 'Islamabad';
