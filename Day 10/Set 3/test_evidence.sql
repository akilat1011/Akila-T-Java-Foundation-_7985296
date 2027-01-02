USE hospital_management;

SELECT * FROM wards;

INSERT INTO admissions
(admission_id, patient_name, ward_id)
VALUES
(101, 'Arun', 1),
(102, 'Priya', 1);

SELECT * FROM admissions;

SELECT * FROM wards;

SELECT * FROM admission_audit;

UPDATE admissions
SET patient_name = 'Arun Kumar'
WHERE admission_id = 101;

SELECT * FROM admission_audit;

INSERT INTO admissions
(admission_id, patient_name, ward_id)
VALUES
(103, 'Divya', 2);

DELETE FROM admissions
WHERE admission_id = 103;

SELECT * FROM admission_audit;

SELECT * FROM wards;

START TRANSACTION;

INSERT INTO admissions
(admission_id, patient_name, ward_id)
VALUES
(104, 'Ravi', 1),
(105, 'Kumar', 1);

SELECT * FROM admissions;

SELECT * FROM wards;

SELECT * FROM admission_audit;

ROLLBACK;

SELECT * FROM admissions;

SELECT * FROM wards;

SELECT
    TRIGGER_NAME,
    EVENT_MANIPULATION,
    EVENT_OBJECT_TABLE,
    ACTION_TIMING
FROM information_schema.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_management';
