-- Proceedures section 

-- P1

 DELIMITER //

CREATE PROCEDURE record_workout(
    IN p_member_id INT,
    IN p_exercise_type VARCHAR(50),
    IN p_duration_minutes INT,
    IN p_intensity_level VARCHAR(20),
    IN p_calories_burned INT
)
BEGIN
    INSERT INTO workout_logs (member_id, workout_date, exercise_type, duration_minutes, intensity_level, calories_burned)
    VALUES (p_member_id, CURDATE(), p_exercise_type, p_duration_minutes, p_intensity_level, p_calories_burned);
END //

DELIMITER ;


-- P2

DELIMITER //

CREATE PROCEDURE cancel_booking(
    IN p_booking_id INT
)
BEGIN
    UPDATE class_bookings 
    SET status = 'cancelled' 
    WHERE booking_id = p_booking_id;
END //

DELIMITER ;
