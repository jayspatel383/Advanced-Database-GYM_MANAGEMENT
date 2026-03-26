-- inserting data 

-- T1

INSERT INTO membership_plans (plan_name, description, duration_months, monthly_price, total_price, includes_personal_training, includes_group_classes, access_hours) VALUES
('Basic Monthly', 'Access to gym equipment only', 1, 29.99, 29.99, FALSE, TRUE, 'Peak Hours'),
('Premium Monthly', 'Gym + all group classes', 1, 49.99, 49.99, FALSE, TRUE, '24/7'),
('Quarterly', '3 months premium access', 3, 44.99, 134.97, FALSE, TRUE, '24/7'),
('Yearly', 'Best value - full year', 12, 39.99, 479.88, TRUE, TRUE, '24/7'),
('Student Plan', 'For students - off-peak hours', 1, 24.99, 24.99, FALSE, TRUE, 'Off-Peak'); 

-- T2

INSERT INTO members (member_number, first_name, last_name, email, phone, date_of_birth, gender, address, emergency_contact_name, emergency_contact_phone, medical_conditions, join_date, membership_status) VALUES
('MEM00001', 'John', 'Smith', 'john.smith@email.com', '1234567890', '1990-05-15', 'Male', '123 Main St, Berlin', 'Jane Smith', '0987654321', NULL, '2025-01-15', 'active'),
('MEM00002', 'Emma', 'Johnson', 'emma.johnson@email.com', '1234567891', '1988-03-22', 'Female', '45 Park Ave, Berlin', 'Mike Johnson', '0987654322', 'Asthma', '2025-01-20', 'active'),
('MEM00003', 'Liam', 'Williams', 'liam.williams@email.com', '1234567892', '1995-07-10', 'Male', '78 Lake St, Berlin', 'Sarah Williams', '0987654323', NULL, '2025-02-01', 'active'),
('MEM00004', 'Sophia', 'Brown', 'sophia.brown@email.com', '1234567893', '1992-11-30', 'Female', '12 Garden Rd, Berlin', 'David Brown', '0987654324', 'Knee injury', '2025-02-10', 'active'),
('MEM00005', 'Oliver', 'Jones', 'oliver.jones@email.com', '1234567894', '1985-09-18', 'Male', '67 Forest Ave, Berlin', 'Anna Jones', '0987654325', NULL, '2025-02-15', 'active');

-- T3

INSERT INTO classes (class_name, instructor_name, class_type, day_of_week, start_time, end_time, duration_minutes, capacity, location, difficulty_level) VALUES
('Morning Yoga', 'Sarah Johnson', 'Yoga', 'Monday', '08:00:00', '09:00:00', 60, 20, 'Studio A', 'Beginner'),
('HIIT Blast', 'Mike Smith', 'HIIT', 'Monday', '18:00:00', '19:00:00', 60, 25, 'Main Floor', 'Advanced'),
('Zumba Dance', 'Lisa Wong', 'Zumba', 'Tuesday', '19:00:00', '20:00:00', 60, 30, 'Studio B', 'Intermediate');

-- T4

INSERT INTO member_plans (member_id, plan_id, start_date, end_date, auto_renew, status) VALUES
(1, 4, '2025-01-15', '2026-01-15', TRUE, 'active'),
(2, 2, '2025-01-20', '2025-04-20', FALSE, 'active'),
(3, 1, '2025-02-01', '2025-03-01', FALSE, 'active'),
(4, 3, '2025-02-10', '2025-05-10', FALSE, 'active'),
(5, 5, '2025-02-15', '2025-03-15', FALSE, 'active');

-- T5

INSERT INTO class_bookings (member_id, class_id, booking_date, status) VALUES
(1, 1, '2025-03-15', 'attended'),
(1, 2, '2025-03-18', 'attended'),
(2, 1, '2025-03-15', 'attended'),
(3, 3, '2025-03-18', 'attended'),
(4, 2, '2025-03-19', 'confirmed');

-- T6

INSERT INTO payments (member_id, member_plan_id, amount, payment_date, payment_method, payment_for, receipt_number, status) VALUES
(1, 1, 479.88, '2025-01-15', 'credit_card', 'membership', 'RCPT000001', 'completed'),
(2, 2, 49.99, '2025-01-20', 'credit_card', 'membership', 'RCPT000002', 'completed'),
(3, 3, 29.99, '2025-02-01', 'cash', 'membership', 'RCPT000003', 'completed'),
(4, 4, 134.97, '2025-02-10', 'debit_card', 'membership', 'RCPT000004', 'completed'),
(5, 5, 24.99, '2025-02-15', 'bank_transfer', 'membership', 'RCPT000005', 'completed');

-- T7

INSERT INTO workout_logs (member_id, workout_date, exercise_type, duration_minutes, calories_burned, intensity_level) VALUES
(1, '2025-03-15', 'Cardio', 45, 400, 'High'),
(1, '2025-03-16', 'Strength', 30, 200, 'Medium'),
(2, '2025-03-15', 'HIIT', 30, 350, 'High'),
(3, '2025-03-18', 'Yoga', 60, 150, 'Low'),
(4, '2025-03-19', 'Strength', 45, 250, 'Medium');