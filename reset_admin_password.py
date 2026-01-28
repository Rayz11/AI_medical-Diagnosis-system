"""
Password Reset Script for Admin

This script generates the password hash for admin123
Use this to reset the admin password in the database.
"""

from werkzeug.security import generate_password_hash

# Generate hash for admin123
new_password = "admin123"
password_hash = generate_password_hash(new_password)

print("=" * 60)
print("Admin Password Reset")
print("=" * 60)
print()
print(f"New Password: {new_password}")
print()
print("Password Hash:")
print(password_hash)
print()
print("=" * 60)
print("To update the database:")
print("=" * 60)
print()
print("Option 1 - Use phpMyAdmin:")
print("1. Go to http://localhost/phpmyadmin")
print("2. Click on 'medical_diagnosis_db' database")
print("3. Click on 'admin' table")
print("4. Click 'Edit' for the admin row")
print("5. Replace the 'password' field with:")
print(f"   {password_hash}")
print("6. Click 'Go'")
print()
print("Option 2 - Use SQL Command:")
sql_command = f"""UPDATE `admin` 
SET `password` = '{password_hash}', 
    `password1` = '{password_hash}' 
WHERE `email` = 'admin@gmail.com';"""
print(sql_command)
print()
print("=" * 60)
print("After update, you can login with:")
print("=" * 60)
print("Email: admin@gmail.com")
print("Password: admin123")
print("=" * 60)
