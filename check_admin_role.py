#!/usr/bin/env python
"""Check admin account details"""

from app import create_app
from app.models import Admin, db

app = create_app()

with app.app_context():
    admin = Admin.query.filter_by(email='admin@gmail.com').first()
    
    if admin:
        print(f"✅ Admin found!")
        print(f"   Username: {admin.username}")
        print(f"   Email: {admin.email}")
        print(f"   Role: {admin.role}")
        print(f"   Is Active: {admin.is_active}")
        print(f"   Is Admin: {admin.is_admin()}")
        print(f"   Permissions: {admin.permissions}")
        
        # Test password
        if admin.check_password('israel2025'):
            print(f"   ✅ Password 'israel2025' is correct")
        elif admin.check_password('admin123'):
            print(f"   ✅ Password 'admin123' is correct")
        else:
            print(f"   ❌ Neither password works")
            
    else:
        print("❌ No admin found!")
