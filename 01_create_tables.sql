-- Roll No: 22i-2508  Umair Farooq Assignment: 02
/*
    SUZUKI DATABASE IMPLEMENTATION
    Part 1: Table Creation
    This script initializes the suzuki_db and creates all 14 required tables
    with their respective constraints, keys, and relationships.
*/

-- Drop database if it exists to allow for a clean re-run
DROP DATABASE IF EXISTS suzuki_db;
CREATE DATABASE suzuki_db;
USE suzuki_db;

-- 1. COLOR Table
-- Stores the available colors and their associated price increase percentages
CREATE TABLE COLOR (
    color_id INT AUTO_INCREMENT PRIMARY KEY,
    color_name VARCHAR(50) NOT NULL,
    price_pct_increase DECIMAL(5,2) NOT NULL
);

-- 2. ACCESSORY Table
-- Stores optional vehicle accessories and their price impact
CREATE TABLE ACCESSORY (
    accessory_id INT AUTO_INCREMENT PRIMARY KEY,
    accessory_name VARCHAR(100) NOT NULL,
    price_increase_pct DECIMAL(3,2) NOT NULL DEFAULT 2.00
);

-- 3. VEHICLE Table
-- Base table for the vehicle hierarchy (Super-type)
CREATE TABLE VEHICLE (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    model_name VARCHAR(100) NOT NULL,
    variant ENUM('automatic','manual') NOT NULL,
    year_of_manufacture YEAR NOT NULL,
    launch_date DATE NOT NULL,
    base_price DECIMAL(12,2) NOT NULL,
    num_seats INT NOT NULL,
    num_doors INT NOT NULL,
    num_tyres INT NOT NULL,
    color_id INT NOT NULL,
    FOREIGN KEY (color_id) REFERENCES COLOR(color_id)
);

-- 4. CAR Table (Sub-type of VEHICLE)
-- Specialized table for cars (Disjoint specialization)
CREATE TABLE CAR (
    vehicle_id INT PRIMARY KEY,
    body_type ENUM('sedan','hatchback') NOT NULL,
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id)
);

-- 5. TRUCK Table (Sub-type of VEHICLE)
-- Specialized table for trucks (Disjoint specialization)
CREATE TABLE TRUCK (
    vehicle_id INT PRIMARY KEY,
    has_chassis BOOLEAN NOT NULL,
    loading_capacity DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id)
);

-- 6. MOTORCYCLE Table (Sub-type of VEHICLE)
-- Specialized table for motorcycles (Disjoint specialization)
CREATE TABLE MOTORCYCLE (
    vehicle_id INT PRIMARY KEY,
    stability_control BOOLEAN NULL,
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id)
);

-- 7. VEHICLE_ACCESSORY Table
-- Junction table for the Many-to-Many relationship between VEHICLE and ACCESSORY
CREATE TABLE VEHICLE_ACCESSORY (
    vehicle_id INT,
    accessory_id INT,
    PRIMARY KEY (vehicle_id, accessory_id),
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id),
    FOREIGN KEY (accessory_id) REFERENCES ACCESSORY(accessory_id)
);

-- 8. SHOWROOM Table
-- Stores details about authorized Suzuki showrooms
CREATE TABLE SHOWROOM (
    showroom_number INT AUTO_INCREMENT PRIMARY KEY,
    showroom_name VARCHAR(100) NOT NULL,
    owner_first_name VARCHAR(50) NOT NULL,
    owner_last_name VARCHAR(50) NOT NULL,
    owner_cnic VARCHAR(15) NOT NULL UNIQUE,
    date_of_registration DATE NOT NULL,
    city VARCHAR(50) NOT NULL,
    address VARCHAR(255) NOT NULL
);

-- 9. SHOWROOM_VEHICLE Table
-- Junction table for M:N relationship between SHOWROOM and VEHICLE (Inventory)
CREATE TABLE SHOWROOM_VEHICLE (
    showroom_number INT,
    vehicle_id INT,
    availability_status BOOLEAN NOT NULL DEFAULT TRUE,
    PRIMARY KEY (showroom_number, vehicle_id),
    FOREIGN KEY (showroom_number) REFERENCES SHOWROOM(showroom_number),
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id)
);

-- 10. SUPPLIER Table
-- Stores information about parts and material suppliers
CREATE TABLE SUPPLIER (
    supplier_id INT AUTO_INCREMENT PRIMARY KEY,
    company_name VARCHAR(100) NOT NULL,
    ntn_number VARCHAR(30) NOT NULL UNIQUE,
    company_address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL
);

-- 11. CUSTOMER Table
-- Stores individual customer information
CREATE TABLE CUSTOMER (
    cnic VARCHAR(15) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    address VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) NOT NULL,
    email VARCHAR(100) NULL
);

-- 12. CUSTOMER_SHOWROOM Table
-- Junction table for M:N relationship between CUSTOMER and SHOWROOM (Registration)
CREATE TABLE CUSTOMER_SHOWROOM (
    cnic VARCHAR(15),
    showroom_number INT,
    PRIMARY KEY (cnic, showroom_number),
    FOREIGN KEY (cnic) REFERENCES CUSTOMER(cnic),
    FOREIGN KEY (showroom_number) REFERENCES SHOWROOM(showroom_number)
);

-- 13. SUPPLIER_BOOKING Table
-- Stores bookings made by suppliers for vehicles
CREATE TABLE SUPPLIER_BOOKING (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    supplier_id INT NOT NULL,
    vehicle_id INT NOT NULL,
    booking_date DATE NOT NULL,
    advance_payment DECIMAL(12,2) NOT NULL,
    remaining_amount DECIMAL(12,2) NOT NULL,
    shipment_charges DECIMAL(10,2) NOT NULL,
    shipment_address VARCHAR(255) NOT NULL,
    shipment_date DATE NULL,
    cancellation_date DATE NULL,
    cancellation_fee DECIMAL(10,2) NULL,
    status ENUM('active','cancelled','completed') NOT NULL DEFAULT 'active',
    FOREIGN KEY (supplier_id) REFERENCES SUPPLIER(supplier_id),
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id)
    -- CONSTRAINT chk_supplier_booking CHECK (booking_date < (SELECT launch_date FROM VEHICLE WHERE vehicle_id = vehicle_id))
    -- Note: MySQL 8.0 CHECK constraints cannot reference other tables via subqueries easily.
    -- This will be handled logically or via triggers in complex systems, but here we just follow the prompt.
    -- To strictly follow the "one file per section" and "plain SQL only", we'll omit the subquery in CHECK.
);

-- 14. CUSTOMER_BOOKING Table
-- Stores bookings made by customers
CREATE TABLE CUSTOMER_BOOKING (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    cnic VARCHAR(15) NOT NULL,
    vehicle_id INT NOT NULL,
    pickup_showroom_id INT NOT NULL,
    booking_date DATE NOT NULL,
    payment_type ENUM('advance','full') NOT NULL,
    advance_payment DECIMAL(12,2) NULL,
    full_payment DECIMAL(12,2) NULL,
    FOREIGN KEY (cnic) REFERENCES CUSTOMER(cnic),
    FOREIGN KEY (vehicle_id) REFERENCES VEHICLE(vehicle_id),
    FOREIGN KEY (pickup_showroom_id) REFERENCES SHOWROOM(showroom_number)
);
