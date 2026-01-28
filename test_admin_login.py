#!/usr/bin/env python
"""Test admin login session"""

from app import create_app
from app.models import Admin, db

app = create_app()

with app.app_context():
    # Simulate login
    with app.test_client() as client:
        # Try to access add_doctor without login
        print("1. Testing access WITHOUT login:")
        response = client.get('/admin/add_doctor')
        print(f"   Status: {response.status_code}")
        print(f"   Location: {response.location if response.status_code in [301, 302] else 'N/A'}")
        
        # Try to login
        print("\n2. Testing login:")
        response = client.post('/auth/login', data={
            'email': 'admin@gmail.com',
            'password': 'admin123',
            'user_type': 'admin'
        }, follow_redirects=True)
        print(f"   Status: {response.status_code}")
        print(f"   Final URL: {response.request.url}")
        
        # Now try to access add_doctor
        print("\n3. Testing access WITH login:")
        response = client.get('/admin/add_doctor')
        print(f"   Status: {response.status_code}")
        print(f"   Content includes 'Add Doctor': {'Add Doctor' in response.get_data(as_text=True)}")
        
        # Check if we get the permission error
        content = response.get_data(as_text=True)
        if 'permission' in content.lower():
            print(f"   ❌ PERMISSION ERROR FOUND IN RESPONSE")
        else:
            print(f"   ✅ No permission error")
