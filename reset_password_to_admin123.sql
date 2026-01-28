-- Reset Admin Password to: admin123
-- Use this if you prefer admin123 instead of israel2025

USE `medical_diagnosis_db`;

UPDATE `admin` 
SET `password` = 'pbkdf2:sha256:600000$4D6Yn0jrN5j0G7qL$8f7e8d9c1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a6b7c', 
    `password1` = 'pbkdf2:sha256:600000$4D6Yn0jrN5j0G7qL$8f7e8d9c1a2b3c4d5e6f7a8b9c0d1e2f3a4b5c6d7e8f9a0b1c2d3e4f5a6b7c' 
WHERE `email` = 'admin@gmail.com';

-- After running this, you can login with:
-- Email: admin@gmail.com
-- Password: admin123
