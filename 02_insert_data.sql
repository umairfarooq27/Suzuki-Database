-- Roll No: 22i-2508  Umair Farooq Assignment: 02
/*
    SUZUKI DATABASE IMPLEMENTATION
    Part 2: Data Insertion
    This script populates all tables with at least 10 rows of logically
    consistent data using a Pakistani context.
*/

USE suzuki_db;

START TRANSACTION;

-- 1. Populating COLOR
INSERT INTO COLOR (color_name, price_pct_increase) VALUES
('White', 6.00),
('Black', 4.00),
('Silver', 2.00),
('Red', 3.00),
('Blue', 2.00),
('Grey', 1.50),
('Graphite Grey', 2.50),
('Pearl White', 7.00),
('Cerulean Blue', 3.50),
('Phoenix Red', 4.50);

-- 2. Populating ACCESSORY
INSERT INTO ACCESSORY (accessory_name, price_increase_pct) VALUES
('Floor Mats', 1.50),
('Fog Lamps', 2.50),
('Alloy Rims', 5.00),
('Audio System Upgrade', 3.00),
('Reverse Camera', 2.00),
('Seat Covers', 2.00),
('Door Visors', 1.00),
('Mud Flaps', 0.50),
('Navigation System', 4.00),
('Security Alarm', 2.00);

-- 3. Populating VEHICLE
-- Note: base_price in PKR
INSERT INTO VEHICLE (model_name, variant, year_of_manufacture, launch_date, base_price, num_seats, num_doors, num_tyres, color_id) VALUES
('Alto', 'manual', 2023, '2023-01-15', 2251000.00, 4, 4, 4, 1),
('Alto', 'automatic', 2023, '2023-01-15', 2935000.00, 4, 4, 4, 2),
('Cultus', 'manual', 2022, '2022-03-10', 3714000.00, 5, 4, 4, 3),
('Cultus', 'automatic', 2023, '2023-05-20', 4366000.00, 5, 4, 4, 4),
('Swift', 'automatic', 2024, '2024-02-12', 5125000.00, 5, 4, 4, 5),
('Wagon R', 'manual', 2021, '2021-06-05', 3214000.00, 5, 4, 4, 6),
('Ravi', 'manual', 2022, '2022-08-22', 1781000.00, 2, 2, 4, 1),
('Bolan', 'manual', 2023, '2023-04-18', 1940000.00, 7, 4, 4, 1),
('GD 110S', 'manual', 2024, '2024-01-01', 352000.00, 2, 0, 2, 2),
('GS 150', 'manual', 2023, '2023-09-12', 382000.00, 2, 0, 2, 4),
('GR 150', 'manual', 2022, '2022-11-05', 547000.00, 2, 0, 2, 5),
('Mega Truck', 'manual', 2024, '2024-03-01', 4500000.00, 3, 2, 6, 3);

-- 4. Populating CAR (Sub-types of VEHICLE)
-- IDs 1, 2, 3, 4, 5, 6, 8 are Cars (Bolan is technically a van/hatchback type)
INSERT INTO CAR (vehicle_id, body_type) VALUES
(1, 'hatchback'),
(2, 'hatchback'),
(3, 'hatchback'),
(4, 'hatchback'),
(5, 'hatchback'),
(6, 'hatchback'),
(8, 'hatchback');

-- 5. Populating TRUCK (Sub-types of VEHICLE)
-- IDs 7, 12 are Trucks
INSERT INTO TRUCK (vehicle_id, has_chassis, loading_capacity) VALUES
(7, TRUE, 800.00),
(12, TRUE, 2500.00);

-- 6. Populating MOTORCYCLE (Sub-types of VEHICLE)
-- IDs 9, 10, 11 are Motorcycles
INSERT INTO MOTORCYCLE (vehicle_id, stability_control) VALUES
(9, FALSE),
(10, FALSE),
(11, TRUE);

-- 7. Populating VEHICLE_ACCESSORY
INSERT INTO VEHICLE_ACCESSORY (vehicle_id, accessory_id) VALUES
(1, 1), (1, 2),
(2, 3), (2, 4), (2, 5),
(3, 1), (3, 6),
(4, 3), (4, 9),
(5, 3), (5, 4), (5, 9),
(6, 1), (6, 7),
(7, 8), (7, 1),
(8, 6), (8, 2),
(9, 10),
(10, 10),
(11, 10), (11, 5);

-- 8. Populating SHOWROOM
INSERT INTO SHOWROOM (showroom_name, owner_first_name, owner_last_name, owner_cnic, date_of_registration, city, address) VALUES
('Suzuki Central Karachi', 'Ahmed', 'Khan', '42101-1234567-1', '2010-05-15', 'Karachi', 'Main Shahrah-e-Faisal'),
('Suzuki Lahore Motors', 'Bilal', 'Sheikh', '35202-2345678-2', '2012-08-20', 'Lahore', 'Ferozepur Road'),
('Suzuki Islamabad Avenue', 'Omar', 'Farooq', '37405-3456789-3', '2015-01-10', 'Islamabad', 'Blue Area'),
('Suzuki Rawalpindi City', 'Zubair', 'Ali', '37406-4567890-4', '2018-03-25', 'Rawalpindi', 'Murree Road'),
('Suzuki Peshawar Frontier', 'Ibrahim', 'Shah', '17301-5678901-5', '2014-11-12', 'Peshawar', 'University Road'),
('Suzuki Multan Fort', 'Usman', 'Ghani', '36302-6789012-6', '2016-06-30', 'Multan', 'Boson Road'),
('Suzuki Faisalabad Textiles', 'Kamran', 'Akmal', '33101-7890123-7', '2019-09-05', 'Faisalabad', 'Sargodha Road'),
('Suzuki Quetta Peaks', 'Wali', 'Khan', '54401-8901234-8', '2017-02-14', 'Quetta', 'Zarghun Road'),
('Suzuki Gujranwala Pride', 'Hamza', 'Arshad', '34101-9012345-9', '2021-12-01', 'Gujranwala', 'GT Road'),
('Suzuki Sialkot Victory', 'Sajid', 'Mehmood', '34601-0123456-0', '2020-04-22', 'Sialkot', 'Kashmir Road');

-- 9. Populating SHOWROOM_VEHICLE
INSERT INTO SHOWROOM_VEHICLE (showroom_number, vehicle_id, availability_status) VALUES
(1, 1, TRUE), (1, 2, TRUE), (1, 7, TRUE),
(2, 3, TRUE), (2, 4, TRUE), (2, 8, TRUE),
(3, 5, TRUE), (3, 9, TRUE), (3, 11, TRUE),
(4, 6, TRUE), (4, 10, TRUE), (4, 12, TRUE),
(5, 1, TRUE), (5, 9, TRUE),
(6, 2, TRUE), (6, 10, TRUE),
(7, 3, TRUE), (7, 11, TRUE),
(8, 4, TRUE), (8, 12, TRUE),
(9, 5, TRUE), (9, 7, TRUE),
(10, 6, TRUE), (10, 8, TRUE);

-- 10. Populating SUPPLIER
INSERT INTO SUPPLIER (company_name, ntn_number, company_address, phone_number, email) VALUES
('Pakistan Auto Parts Ltd', '1234567-1', 'Site Area, Karachi', '021-34567890', 'info@papl.com.pk'),
('Lahore Engineering Works', '2345678-2', 'Industrial Estate, Lahore', '042-35678901', 'sales@lew.com.pk'),
('Islamabad Components', '3456789-3', 'I-9 Sector, Islamabad', '051-45678902', 'contact@isicom.com.pk'),
('Peshawar Steel', '4567890-4', 'Hayatabad, Peshawar', '091-56789012', 'admin@ps.com.pk'),
('Multan Rubber', '5678901-5', 'Vehari Road, Multan', '061-67890123', 'info@mr.com.pk'),
('Faisalabad Wiring', '6789012-6', 'Small Industrial Estate, Faisalabad', '041-89012345', 'wiring@fw.com.pk'),
('Sialkot Glass', '7890123-7', 'Samba Road, Sialkot', '052-34567890', 'glass@sg.com.pk'),
('Gujranwala Chrome', '8901234-8', 'GT Road, Gujranwala', '055-45678901', 'chrome@gc.com.pk'),
('Karachi Plastics', '9012345-9', 'Korangi, Karachi', '021-39012345', 'kp@kplastics.com.pk'),
('Hub Leather', '0123456-0', 'Hub Industrial Estate, Hub', '0853-345678', 'hub@hleather.com.pk');

-- 11. Populating CUSTOMER
INSERT INTO CUSTOMER (cnic, first_name, last_name, address, phone_number, email) VALUES
('42201-1111111-1', 'Zaid', 'Ali', 'Gulshan-e-Iqbal, Karachi', '0300-1111111', 'zaid@gmail.com'),
('35202-2222222-2', 'Sara', 'Khan', 'DHA Phase 5, Lahore', '0321-2222222', 'sara@yahoo.com'),
('37405-3333333-3', 'Fahad', 'Ahmed', 'F-7, Islamabad', '0333-3333333', 'fahad@hotmail.com'),
('17301-4444444-4', 'Maria', 'Bibi', 'Hayatabad, Peshawar', '0345-4444444', NULL),
('36302-5555555-5', 'Hassan', 'Raza', 'Cantt, Multan', '0312-5555555', 'hassan@raza.com'),
('33101-6666666-6', 'Ayesha', 'Siddiqa', 'Canal Road, Faisalabad', '0301-6666666', 'ayesha@fsd.com'),
('54401-7777777-7', 'Imran', 'Ullah', 'Satellite Town, Quetta', '0322-7777777', 'imran@quetta.com'),
('34101-8888888-8', 'Fatima', 'Noor', 'Model Town, Gujranwala', '0331-8888888', 'fatima@noor.com'),
('34601-9999999-9', 'Ali', 'Haider', 'Sialkot City', '0344-9999999', 'ali@haider.com'),
('42101-0000000-0', 'Noman', 'Ejaz', 'Nazimabad, Karachi', '0302-0000000', 'noman@ejaz.com');

-- 12. Populating CUSTOMER_SHOWROOM
INSERT INTO CUSTOMER_SHOWROOM (cnic, showroom_number) VALUES
('42201-1111111-1', 1), ('42201-1111111-1', 9),
('35202-2222222-2', 2), ('35202-2222222-2', 3),
('37405-3333333-3', 3), ('37405-3333333-3', 4),
('17301-4444444-4', 5),
('36302-5555555-5', 6),
('33101-6666666-6', 7),
('54401-7777777-7', 8),
('34101-8888888-8', 9),
('34601-9999999-9', 10),
('42101-0000000-0', 1);

-- 13. Populating SUPPLIER_BOOKING
-- Constraint: booking_date < vehicle launch_date
-- Advance = 20% of base_price
INSERT INTO SUPPLIER_BOOKING (supplier_id, vehicle_id, booking_date, advance_payment, remaining_amount, shipment_charges, shipment_address, shipment_date, status) VALUES
(1, 1, '2022-12-10', 450200.00, 1800800.00, 15000.00, 'Port Qasim, Karachi', '2023-01-10', 'completed'),
(2, 3, '2022-02-05', 742800.00, 2971200.00, 20000.00, 'Sundar Estate, Lahore', '2022-03-01', 'completed'),
(3, 5, '2024-01-15', 1025000.00, 4100000.00, 25000.00, 'I-9 Sector, Islamabad', '2024-02-05', 'completed'),
(4, 9, '2023-12-05', 70400.00, 281600.00, 5000.00, 'Hayatabad, Peshawar', '2023-12-28', 'completed'),
(5, 7, '2022-07-20', 356200.00, 1424800.00, 12000.00, 'Vehari Road, Multan', '2022-08-15', 'completed'),
(6, 2, '2022-12-20', 587000.00, 2348000.00, 15000.00, 'SIE, Faisalabad', NULL, 'active'),
(1, 4, '2023-04-10', 873200.00, 3492800.00, 20000.00, 'Site Area, Karachi', NULL, 'active'),
(2, 6, '2021-05-01', 642800.00, 2571200.00, 18000.00, 'Ferozepur Road, Lahore', NULL, 'cancelled'),
(3, 8, '2023-03-15', 388000.00, 1552000.00, 12000.00, 'Blue Area, Islamabad', '2023-04-10', 'completed'),
(4, 10, '2023-08-01', 76400.00, 305600.00, 5000.00, 'Peshawar City', '2023-09-01', 'completed');

-- 14. Populating CUSTOMER_BOOKING
INSERT INTO CUSTOMER_BOOKING (cnic, vehicle_id, pickup_showroom_id, booking_date, payment_type, advance_payment, full_payment) VALUES
('42201-1111111-1', 1, 1, '2023-03-15', 'advance', 500000.00, NULL),
('35202-2222222-2', 3, 2, '2022-04-10', 'full', NULL, 3714000.00),
('37405-3333333-3', 5, 3, '2024-03-01', 'advance', 1000000.00, NULL),
('17301-4444444-4', 9, 5, '2024-02-15', 'full', NULL, 352000.00),
('36302-5555555-5', 7, 6, '2022-09-20', 'advance', 400000.00, NULL),
('33101-6666666-6', 2, 7, '2023-05-10', 'full', NULL, 2935000.00),
('54401-7777777-7', 4, 8, '2023-06-05', 'advance', 800000.00, NULL),
('34101-8888888-8', 6, 9, '2021-08-15', 'full', NULL, 3214000.00),
('34601-9999999-9', 8, 10, '2023-05-25', 'advance', 500000.00, NULL),
('42101-0000000-0', 1, 1, '2023-05-20', 'full', NULL, 2251000.00);

COMMIT;
