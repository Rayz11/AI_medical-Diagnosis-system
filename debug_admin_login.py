"""
Admin Login Debugger & Reset Script
Use this to verify the admin account and reset password
Run: python debug_admin_login.py
"""

print("Starting debug script...")

import os
import sys

# Add project to path
sys.path.insert(0, 'C:\\xampp\\htdocs\\AI_Medical_Diagnosis_System')

# Set Flask environment
os.environ['FLASK_ENV'] = 'development'

print("Importing modules...")

from app import create_app
from app.models import db
from app.models import Admin
from werkzeug.security import generate_password_hash, check_password_hash

print("\n" + "="*70)
print("ADMIN LOGIN DEBUGGER & RESET TOOL")
print("="*70 + "\n")

try:
    # Create app context
    app = create_app('development')
    
    with app.app_context():
        print("✓ Database connection established\n")
        
        # Check if admin exists
        admin = Admin.query.filter_by(email='admin@gmail.com').first()
        
        if admin:
            print("✓ Admin user found in database!")
            print(f"  - Username: {admin.username}")
            print(f"  - Email: {admin.email}")
            print(f"  - Is Active: {admin.is_active}")
            print(f"  - Role: {admin.role}\n")
            
            # Reset password to admin123
            print("Resetting password to: admin123")
            admin.set_password('admin123')
            admin.password1 = generate_password_hash('admin123')
            admin.is_active = True
            db.session.commit()
            print("✓ Password reset successfully!\n")
            
            # Verify it works
            admin_fresh = Admin.query.filter_by(email='admin@gmail.com').first()
            if admin_fresh.check_password('admin123'):
                print("✓ Password verification: SUCCESS\n")
            else:
                print("✗ Password verification: FAILED\n")
            
            print("="*70)
            print("LOGIN CREDENTIALS")
            print("="*70)
            print("Email:    admin@gmail.com")
            print("Password: admin123")
            print("User Type: admin (select from dropdown)")
            print("="*70 + "\n")
            
        else:
            print("✗ Admin user NOT found in database!")
            print("\nCreating new admin user...")
            
            admin = Admin(
                username='admin',
                email='admin@gmail.com',
                role='admin',
                is_active=True,
                permissions={
                    'manage_users': True,
                    'manage_appointments': True,
                    'view_reports': True,
                    'manage_specialties': True
                }
            )
            admin.set_password('admin123')
            admin.password1 = generate_password_hash('admin123')
            db.session.add(admin)
            db.session.commit()
            
            print("✓ Admin user created successfully!\n")
            print("="*70)
            print("LOGIN CREDENTIALS")
            print("="*70)
            print("Email:    admin@gmail.com")
            print("Password: admin123")
            print("User Type: admin (select from dropdown)")
            print("="*70 + "\n")
            
except Exception as e:
    print(f"✗ ERROR: {str(e)}")
    import traceback
    traceback.print_exc()

print()

