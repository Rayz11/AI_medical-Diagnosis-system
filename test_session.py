#!/usr/bin/env python
"""Test admin login with session"""

from flask import session
from app import create_app
from app.models import Admin, db

app = create_app()

with app.app_context():
    with app.test_client() as client:
        # Test login
        print("Testing login process...")
        
        with client.session_transaction() as sess:
            print(f"Initial session: {dict(sess)}")
        
        # Do the login
        response = client.post('/auth/login', data={
            'email': 'admin@gmail.com',
            'password': 'admin123',
            'user_type': 'admin'
        })
        
        print(f"\nLogin response status: {response.status_code}")
        print(f"Login response location: {response.location}")
        
        # Check session after login
        with client.session_transaction() as sess:
            print(f"\nSession after login:")
            print(f"  user_id: {sess.get('user_id')}")
            print(f"  user_role: {sess.get('user_role')}")
            print(f"  username: {sess.get('username')}")
            print(f"  email: {sess.get('email')}")
            
            if sess.get('user_role') == 'admin':
                print(f"\n✅ Admin role is correctly set!")
            else:
                print(f"\n❌ Admin role is NOT set. Got: {sess.get('user_role')}")
