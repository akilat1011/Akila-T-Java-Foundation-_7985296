CREATE DATABASE IF NOT EXISTS hospital_management;
USE hospital_management;

CREATE TABLE wards (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    occupied_beds INT DEFAULT 0 NOT NULL,
    CHECK (capacity > 0),
    CHECK (occupied_beds BETWEEN 0 AND capacity)
) ENGINE=InnoDB;

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    ward_id INT NOT NULL,
    admission_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ward_id) REFERENCES wards(ward_id)
) ENGINE=InnoDB;

CREATE TABLE admission_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    admission_id INT,
    action_type VARCHAR(10),
    old_patient_name VARCHAR(100),
    new_patient_name VARCHAR(100),
    old_ward_id INT,
    new_ward_id INT,
    old_admission_date DATETIME,
    new_admission_date DATETIME,
    changed_by VARCHAR(255),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

INSERT INTO wards VALUES
(1, 'General Ward', 3, 0),
(2, 'ICU', 2, 0),
(3, 'Emergency Ward', 4, 0);

DELIMITER $$

CREATE TRIGGER before_admission_insert
BEFORE INSERT ON admissions
FOR EACH ROW
BEGIN
    UPDATE wards
    SET occupied_beds = occupied_beds + 1
    WHERE ward_id = NEW.ward_id
    AND occupied_beds < capacity;

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT =
        'Admission denied: Ward is full or invalid';
    END IF;
END$$

CREATE TRIGGER after_admission_insert
AFTER INSERT ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit
    (admission_id, action_type, new_patient_name,
     new_ward_id, new_admission_date, changed_by)
    VALUES
    (NEW.admission_id, 'INSERT', NEW.patient_name,
     NEW.ward_id, NEW.admission_date, USER());
END$$

CREATE TRIGGER before_admission_update
BEFORE UPDATE ON admissions
FOR EACH ROW
BEGIN
    IF OLD.ward_id <> NEW.ward_id THEN

        UPDATE wards
        SET occupied_beds = occupied_beds + 1
        WHERE ward_id = NEW.ward_id
        AND occupied_beds < capacity;

        IF ROW_COUNT() = 0 THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT =
            'Transfer denied: Ward is full or invalid';
        END IF;

        UPDATE wards
        SET occupied_beds = occupied_beds - 1
        WHERE ward_id = OLD.ward_id;

    END IF;
END$$

CREATE TRIGGER after_admission_update
AFTER UPDATE ON admissions
FOR EACH ROW
BEGIN
    INSERT INTO admission_audit
    (admission_id, action_type, old_patient_name,
     new_patient_name, old_ward_id, new_ward_id,
     old_admission_date, new_admission_date,
     changed_by)
    VALUES
    (NEW.admission_id, 'UPDATE', OLD.patient_name,
     NEW.patient_name, OLD.ward_id, NEW.ward_id,
     OLD.admission_date, NEW.admission_date,
     USER());
END$$

CREATE TRIGGER after_admission_delete
AFTER DELETE ON admissions
FOR EACH ROW
BEGIN
    UPDATE wards
    SET occupied_beds = occupied_beds - 1
    WHERE ward_id = OLD.ward_id;

    INSERT INTO admission_audit
    (admission_id, action_type, old_patient_name,
     old_ward_id, old_admission_date, changed_by)
    VALUES
    (OLD.admission_id, 'DELETE', OLD.patient_name,
     OLD.ward_id, OLD.admission_date, USER());
END$$

DELIMITER ;
