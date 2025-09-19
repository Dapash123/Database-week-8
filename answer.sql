-- ==========================
-- Clinic Management System
-- ==========================

-- Create Database
CREATE DATABASE IF NOT EXISTS ClinicDB;
USE ClinicDB;

-- --------------------------
-- Departments Table
-- --------------------------
CREATE TABLE Departments (
    department_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    location VARCHAR(50)
);

-- Sample Data
INSERT INTO Departments (name, location) VALUES
('Cardiology', 'Floor 2'),
('Neurology', 'Floor 3'),
('Pediatrics', 'Floor 1'),
('General Medicine', 'Floor 1'),
('Orthopedics', 'Floor 4');

-- --------------------------
-- Doctors Table
-- --------------------------
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialization VARCHAR(50),
    department_id INT,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

-- Sample Data
INSERT INTO Doctors (first_name, last_name, specialization, department_id, email, phone) VALUES
('John', 'Doe', 'Cardiologist', 1, 'johndoe@clinic.com', '0711001111'),
('Alice', 'Smith', 'Neurologist', 2, 'alicesmith@clinic.com', '0722002222'),
('Robert', 'Brown', 'Pediatrician', 3, 'robertbrown@clinic.com', '0733003333'),
('Emma', 'Wilson', 'General Practitioner', 4, 'emmawilson@clinic.com', '0744004444'),
('Michael', 'Taylor', 'Orthopedic Surgeon', 5, 'michaeltaylor@clinic.com', '0755005555');

-- --------------------------
-- Patients Table
-- --------------------------
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('Male','Female','Other'),
    birth_date DATE,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address VARCHAR(100)
);

-- Sample Data
INSERT INTO Patients (first_name, last_name, gender, birth_date, email, phone, address) VALUES
('Liam', 'Johnson', 'Male', '1990-05-12', 'liam.johnson@example.com', '0711111111', '123 Main St'),
('Olivia', 'Davis', 'Female', '1985-08-23', 'olivia.davis@example.com', '0722222222', '456 Oak Rd'),
('Noah', 'Miller', 'Male', '2000-01-10', 'noah.miller@example.com', '0733333333', '789 Pine Ave'),
('Emma', 'Anderson', 'Female', '1995-03-15', 'emma.anderson@example.com', '0744444444', '321 Maple Ln'),
('Sophia', 'Thomas', 'Female', '1988-12-30', 'sophia.thomas@example.com', '0755555555', '654 Elm St');

-- --------------------------
-- Appointments Table
-- --------------------------
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    reason VARCHAR(255),
    status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Sample Data
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, reason, status) VALUES
(1, 1, '2025-09-20 09:00:00', 'Chest pain', 'Scheduled'),
(2, 2, '2025-09-21 10:30:00', 'Headache', 'Scheduled'),
(3, 3, '2025-09-22 14:00:00', 'Routine checkup', 'Scheduled'),
(4, 4, '2025-09-23 11:00:00', 'Fever', 'Scheduled'),
(5, 5, '2025-09-24 15:30:00', 'Knee pain', 'Scheduled');

-- --------------------------
-- Prescriptions Table
-- --------------------------
CREATE TABLE Prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    medicine_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50),
    duration VARCHAR(50),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- Sample Data
INSERT INTO Prescriptions (appointment_id, medicine_name, dosage, duration) VALUES
(1, 'Aspirin', '100mg', '7 days'),
(2, 'Paracetamol', '500mg', '5 days'),
(3, 'Vitamin D', '1000 IU', '30 days'),
(4, 'Ibuprofen', '200mg', '5 days'),
(5, 'Calcium', '500mg', '30 days');

-- --------------------------
-- Staff Table
-- --------------------------
CREATE TABLE Staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- Sample Data
INSERT INTO Staff (first_name, last_name, position, email, phone) VALUES
('Nancy', 'Lee', 'Receptionist', 'nancy.lee@clinic.com', '0716666666'),
('Tom', 'Harris', 'Nurse', 'tom.harris@clinic.com', '0727777777'),
('Karen', 'White', 'Administrator', 'karen.white@clinic.com', '0738888888');
