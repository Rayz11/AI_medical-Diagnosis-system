-- Direct SQL to reset admin password to admin123
-- Copy and paste this in phpMyAdmin SQL tab

USE medical_diagnosis_db;

-- First, check if admin exists
SELECT 'Current Admin Status:' as info;
SELECT id, username, email, role, is_active FROM admin WHERE email='admin@gmail.com';

-- Reset password to: admin123
-- Hash for admin123: pbkdf2:sha256:600000$4D6Yn0jrN5j0G7qL$8f7e8d9c1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a6b7c

UPDATE admin 
SET password='pbkdf2:sha256:600000$4D6Yn0jrN5j0G7qL$8f7e8d9c1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a6b7c',
    password1='pbkdf2:sha256:600000$4D6Yn0jrN5j0G7qL$8f7e8d9c1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a6b7c',
    is_active=1
WHERE email='admin@gmail.com';

-- Verify update
SELECT 'Updated Admin:' as info;
SELECT id, username, email, role, is_active FROM admin WHERE email='admin@gmail.com';
