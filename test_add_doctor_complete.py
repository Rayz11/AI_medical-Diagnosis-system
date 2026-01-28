#!/usr/bin/env python
"""Test adding a doctor end-to-end"""

from app import create_app
from app.models import Doctor, db

app = create_app()

with app.app_context():
    # Clean up test doctor if exists
    test_doctor = Doctor.query.filter_by(email='testdoctor@test.com').first()
    if test_doctor:
        db.session.delete(test_doctor)
        db.session.commit()
        print("Cleaned up old test doctor")
    
    with app.test_client() as client:
        # Step 1: Login as admin
        print("\n1. Logging in as admin...")
        response = client.post('/auth/login', data={
            'email': 'admin@gmail.com',
            'password': 'admin123',
            'user_type': 'admin'
        })
        print(f"   ✓ Login status: {response.status_code}")
        
        # Step 2: Access add_doctor form
        print("\n2. Accessing add_doctor form...")
        response = client.get('/admin/add_doctor')
        if response.status_code == 200:
            print(f"   ✓ Form accessible (status 200)")
        else:
            print(f"   ✗ Error accessing form (status {response.status_code})")
            exit(1)
        
        # Step 3: Submit form to add a new doctor
        print("\n3. Adding a test doctor...")
        response = client.post('/admin/add_doctor', data={
            'username': 'testdoctor',
            'email': 'testdoctor@test.com',
            'full_names': 'Dr. Test Doctor',
            'specialty': 'Cardiology',
            'password': 'TestPass123!',
            'password_confirm': 'TestPass123!',
            'age': '35',
            'contact': '0712345678',
            'national_id': 'ID123456',
            'day': 'Monday',
            'time_in': '09:00 AM',
            'time_out': '05:00 PM'
        }, follow_redirects=True)
        
        print(f"   Response status: {response.status_code}")
        
        # Check if doctor was created
        doctor = Doctor.query.filter_by(email='testdoctor@test.com').first()
        if doctor:
            print(f"   ✓ Doctor successfully added!")
            print(f"     - ID: {doctor.id}")
            print(f"     - Name: {doctor.full_names}")
            print(f"     - Email: {doctor.email}")
            print(f"     - Specialty: {doctor.specialty}")
            print(f"\n✅ COMPLETE SUCCESS: Admin can add doctors!")
            
            # Clean up
            db.session.delete(doctor)
            db.session.commit()
        else:
            print(f"   ✗ Doctor not created in database")
            exit(1)
