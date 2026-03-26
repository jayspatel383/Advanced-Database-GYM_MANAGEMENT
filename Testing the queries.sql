-- testing 
-- T1 - triggers

SELECT member_id, first_name, last_name, phone, updated_at FROM members WHERE member_id = 1;

UPDATE members SET phone = '9999999999' WHERE member_id = 1;

SELECT member_id, first_name, last_name, phone, updated_at FROM members WHERE member_id = 1;

--  T2 -- Proceedures 

SELECT * FROM workout_logs WHERE member_id = 2;

CALL record_workout(2, 'Cardio', 45, 'High', 400);

SELECT * FROM workout_logs WHERE member_id = 2;

-- T3 -- Proceedure 2

SELECT booking_id, member_id, class_id, status FROM class_bookings WHERE member_id = 3;

CALL cancel_booking(4);

SELECT booking_id, member_id, class_id, status FROM class_bookings WHERE member_id = 3;

-- T4 -- CRUD QUERIES 

INSERT INTO members (member_number, first_name, last_name, email, phone, date_of_birth, gender, join_date, membership_status) 
VALUES ('MEM00006', 'Test', 'User', 'test.user@email.com', '1111111111', '1990-01-01', 'Male', CURDATE(), 'active');

SELECT * FROM members WHERE email = 'test.user@email.com';

UPDATE members SET phone = '2222222222' WHERE email = 'test.user@email.com';

DELETE FROM members WHERE email = 'test.user@email.com';
SELECT * FROM members WHERE email = 'test.user@email.com';

-- T5 
-- inner join
SELECT m.first_name, m.last_name, p.plan_name, mp.start_date, mp.end_date
FROM members m
INNER JOIN member_plans mp ON m.member_id = mp.member_id
INNER JOIN membership_plans p ON mp.plan_id = p.plan_id
WHERE mp.status = 'active';

-- Left Join 
SELECT m.first_name, m.last_name, c.class_name, cb.status, cb.booking_date
FROM members m
LEFT JOIN class_bookings cb ON m.member_id = cb.member_id
LEFT JOIN classes c ON cb.class_id = c.class_id;

-- Group by 

SELECT m.first_name, m.last_name, COUNT(p.payment_id) AS total_payments, SUM(p.amount) AS total_amount
FROM members m
LEFT JOIN payments p ON m.member_id = p.member_id
GROUP BY m.member_id, m.first_name, m.last_name;


-- Aggregation 

SELECT exercise_type, COUNT(*) AS total_workouts, AVG(duration_minutes) AS avg_duration
FROM workout_logs
GROUP BY exercise_type;

-- Multiple join

SELECT m.first_name, m.last_name, c.class_name, c.instructor_name, cb.booking_date, cb.status
FROM class_bookings cb
JOIN members m ON cb.member_id = m.member_id
JOIN classes c ON cb.class_id = c.class_id
WHERE cb.status = 'attended';

