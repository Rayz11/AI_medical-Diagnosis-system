#!/usr/bin/env python
"""Test accessing add_doctor after login"""

from app import create_app

app = create_app()

with app.app_context():
    with app.test_client() as client:
        # Login first
        print("1. Logging in...")
        response = client.post('/auth/login', data={
            'email': 'admin@gmail.com',
            'password': 'admin123',
            'user_type': 'admin'
        })
        print(f"   Login status: {response.status_code}")
        
        # Now access add_doctor
        print("\n2. Accessing /admin/add_doctor...")
        response = client.get('/admin/add_doctor')
        print(f"   Response status: {response.status_code}")
        
        if response.status_code == 200:
            print(f"   SUCCESS: Page loaded with status 200")
            print(f"   This means the decorator PASSED and admin access is working!")
        elif response.status_code == 302:
            print(f"   Redirect to: {response.location}")
            # Check if it's a login redirect
            if 'login' in response.location.lower():
                print(f"   ERROR: Redirected to login - permission denied!")
            else:
                print(f"   Redirect OK")
        else:
            print(f"   Unexpected status code: {response.status_code}")
