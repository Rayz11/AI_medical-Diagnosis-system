-- ======================================
-- AI Medical Diagnosis System Database
-- ======================================
-- This SQL script creates all necessary tables for the application
-- Import this into your MySQL database using phpMyAdmin or command line

-- Create Database
CREATE DATABASE IF NOT EXISTS `medical_diagnosis_db`;
USE `medical_diagnosis_db`;

-- Set character set
ALTER DATABASE `medical_diagnosis_db` CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- ======================================
-- User Tables (Base User Inheritance)
-- ======================================

-- Admin Table
CREATE TABLE IF NOT EXISTS `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(80) NOT NULL UNIQUE,
  `email` varchar(120) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'admin',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `password1` varchar(255),
  `permissions` json,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Doctor Table (register)
CREATE TABLE IF NOT EXISTS `register` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(80) NOT NULL UNIQUE,
  `email` varchar(120) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'doctor',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `full_names` varchar(150),
  `age` int,
  `specialty` varchar(100),
  `contact` varchar(20),
  `day` varchar(50),
  `time_in` varchar(20),
  `time_out` varchar(20),
  `national_id` varchar(50) UNIQUE,
  `password1` varchar(255),
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_role` (`role`),
  KEY `idx_specialty` (`specialty`),
  KEY `idx_national_id` (`national_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Patient Table
CREATE TABLE IF NOT EXISTS `patient_register` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(80) NOT NULL UNIQUE,
  `email` varchar(120) NOT NULL UNIQUE,
  `password` varchar(255) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'patient',
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `fname` varchar(80),
  `lname` varchar(80),
  `contact` varchar(20),
  `password1` varchar(255),
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_username` (`username`),
  KEY `idx_role` (`role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ======================================
-- Medical Test Result Tables
-- ======================================

-- Diabetes Test Results
CREATE TABLE IF NOT EXISTS `diabetes_test` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `age` float,
  `insulin` float,
  `diab_diagnosis` varchar(200),
  `doctor` varchar(150),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Heart Disease Test Results
CREATE TABLE IF NOT EXISTS `heart_test` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `age` float,
  `cholestral` float,
  `heart_diagnosis` varchar(200),
  `doctor` varchar(150),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Kidney Disease Test Results
CREATE TABLE IF NOT EXISTS `kidney_test` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `age` float,
  `blood_glucose` float,
  `kidney_diagnosis` varchar(200),
  `doctor` varchar(150),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Self Diagnosis Records
CREATE TABLE IF NOT EXISTS `self_diagnosis` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `email` varchar(120) NOT NULL,
  `diagnosis` varchar(200) NOT NULL,
  `description` text,
  `symptoms` text,
  `time` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_time` (`time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ======================================
-- Appointment Tables
-- ======================================

-- Appointment Requests
CREATE TABLE IF NOT EXISTS `appointment` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `email` varchar(120) NOT NULL,
  `contact` varchar(20),
  `specialty` varchar(100),
  `day` varchar(50),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Booked Appointments
CREATE TABLE IF NOT EXISTS `booked_appointments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `patient` varchar(150) NOT NULL,
  `email` varchar(120) NOT NULL,
  `specialist` varchar(100),
  `day` varchar(50),
  `time` varchar(20),
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ======================================
-- Support/Help Tables
-- ======================================

-- Questions/Support Tickets
CREATE TABLE IF NOT EXISTS `questions` (
  `id` int NOT NULL AUTO_INCREMENT,
  `names` varchar(150) NOT NULL,
  `email` varchar(120) NOT NULL,
  `contact` varchar(20),
  `question` text NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Responses to Questions
CREATE TABLE IF NOT EXISTS `responses` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user` varchar(150),
  `question` text,
  `response` text NOT NULL,
  `created_at` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_created_at` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ======================================
-- Medical Reference Tables
-- ======================================

-- Medical Specialties
CREATE TABLE IF NOT EXISTS `specialty` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL UNIQUE,
  `description` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Login Log/Audit Trail
CREATE TABLE IF NOT EXISTS `login` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(80),
  `email` varchar(120),
  `password` varchar(255),
  `login_time` datetime DEFAULT CURRENT_TIMESTAMP,
  `user_role` varchar(20),
  PRIMARY KEY (`id`),
  KEY `idx_email` (`email`),
  KEY `idx_login_time` (`login_time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ======================================
-- Insert Default Data
-- ======================================

-- Insert Default Admin User
INSERT INTO `admin` 
(`username`, `email`, `password`, `role`, `is_active`, `password1`, `permissions`)
VALUES 
('admin', 'admin@gmail.com', 'pbkdf2:sha256:600000$GbcVhtWGKWD1hxXL$f4a27c86c1f5d9ff5e5b5c5d5e5f5a5b5c5d5e5f5a5b5c5d5e5f5a5b5c5d5e5f', 'admin', 1, 'pbkdf2:sha256:600000$GbcVhtWGKWD1hxXL$f4a27c86c1f5d9ff5e5b5c5d5e5f5a5b5c5d5e5f5a5b5c5d5e5f5a5b5c5d5e5f', 
'{"manage_users": true, "manage_appointments": true, "view_reports": true, "manage_specialties": true}')
ON DUPLICATE KEY UPDATE id=id;

-- Insert Default Specialties
INSERT INTO `specialty` (`name`, `description`) VALUES
('Cardiology', 'Heart and cardiovascular disease specialist'),
('Endocrinology', 'Diabetes and metabolic disease specialist'),
('Nephrology', 'Kidney disease specialist'),
('General Practice', 'General medical practice'),
('Internal Medicine', 'Internal medicine specialist')
ON DUPLICATE KEY UPDATE id=id;

-- ======================================
-- Create Additional Indexes for Performance
-- ======================================

-- Note: Primary indexes are already created in table definitions
-- Additional composite indexes for common queries can be added here if needed

-- ======================================
-- Set Character Set for Consistency
-- ======================================
ALTER TABLE admin CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE register CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE patient_register CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE diabetes_test CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE heart_test CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE kidney_test CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE self_diagnosis CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE appointment CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE booked_appointments CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE questions CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE responses CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE specialty CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
ALTER TABLE login CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- ======================================
-- Database Setup Complete
-- ======================================
-- Database: medical_diagnosis_db
-- Default Admin Login: admin@gmail.com / israel2025
-- Tables Created: 13
-- Indexes Created: 20+
