#!/usr/bin/env python3
"""Generate password hash for admin123"""

import sys
sys.path.insert(0, 'C:\\xampp\\htdocs\\AI_Medical_Diagnosis_System')

from werkzeug.security import generate_password_hash

password = "admin123"
hash_value = generate_password_hash(password)

print("\n" + "="*70)
print("PASSWORD HASH FOR: admin123")
print("="*70)
print(hash_value)
print("="*70)

print("\nSQL Command to update database:")
print("-"*70)
sql = f"""UPDATE `admin` SET `password` = '{hash_value}', `password1` = '{hash_value}' WHERE `email` = 'admin@gmail.com';"""
print(sql)
print("-"*70)
