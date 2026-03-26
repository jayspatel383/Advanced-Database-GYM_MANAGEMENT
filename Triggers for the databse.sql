-- Triggers section 

 DELIMITER //

CREATE TRIGGER update_members_timestamp
BEFORE UPDATE ON members
FOR EACH ROW
BEGIN
    SET NEW.updated_at = CURRENT_TIMESTAMP;
END; //

DELIMITER ;