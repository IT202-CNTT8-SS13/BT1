UPDATE Appointments 
SET appointment_date = '2025-01-15 08:30:00' 
WHERE appointment_id = 104;

USE RikkeiClinicDB;

DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Không được phép dời lịch khám về một thời điểm trong quá khứ!';
    END IF;
END //

DELIMITER ;