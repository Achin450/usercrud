-- ====================================================================
-- User Management System Database Schema & Initial Data
-- Database Engine: MySQL 8.0+
-- ====================================================================

-- 1. Create Database if not exists
CREATE DATABASE IF NOT EXISTS usercrud
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE usercrud;

-- 2. Drop existing table if required
DROP TABLE IF EXISTS users;

-- 3. Create 'users' table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_email (email),
    INDEX idx_user_name (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Sample Data Insertion (Passwords hashed using BCrypt for "Password123!")
-- Hash: $2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO. (BCrypt for "Password123!")
INSERT INTO users (name, email, password, created_at) VALUES
('Alexander Pierce', 'alexander.pierce@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 10 DAY),
('Sophia Montgomery', 'sophia.montgomery@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 8 DAY),
('Marcus Vance', 'marcus.vance@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 7 DAY),
('Elena Rostova', 'elena.rostova@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 5 DAY),
('David Chen', 'david.chen@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 4 DAY),
('Sarah Jenkins', 'sarah.jenkins@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 3 DAY),
('Robert Taylor', 'robert.taylor@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 2 DAY),
('Emily Watson', 'emily.watson@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW() - INTERVAL 1 DAY),
('Michael Sterling', 'michael.sterling@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW()),
('Jessica Alba', 'jessica.alba@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW()),
('Lucas Rodriguez', 'lucas.rodriguez@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW()),
('Olivia Martinez', 'olivia.martinez@example.com', '$2a$10$e846ZlJ0OqUqj2bF14.G/.m7hZlK8K7q4yM1L6Q4zZ8sS9fJ.1vO.', NOW());

-- Verification
SELECT COUNT(*) AS total_users FROM users;
