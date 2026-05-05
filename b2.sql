CREATE DATABASE hospital_index_lab;
USE hospital_index_lab;

CREATE TABLE Patients (
    PatientID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Age INT NOT NULL,
    Address VARCHAR(255) NOT NULL
);

DELIMITER //

CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('Patient ', i),
            CONCAT('090', LPAD(i, 7, '0')),
            FLOOR(18 + RAND() * 60),
            'Ho Chi Minh City'
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

CALL SeedPatients();

SELECT COUNT(*) AS total_patients FROM Patients;

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';

SELECT *
FROM Patients
WHERE Phone = '0900001000';

CREATE INDEX idx_phone ON Patients(Phone);

EXPLAIN
SELECT *
FROM Patients
WHERE Phone = '0900001000';

SELECT *
FROM Patients
WHERE Phone = '0900001000';

DELIMITER //

CREATE PROCEDURE Insert1000Patients()
BEGIN
    DECLARE i INT DEFAULT 1;

    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (
            CONCAT('New Patient ', i),
            CONCAT('099', LPAD(i, 7, '0')),
            FLOOR(18 + RAND() * 60),
            'Ha Noi'
        );

        SET i = i + 1;
    END WHILE;
END //

DELIMITER ;

-- Trade-off (đánh đổi):
-- SELECT trên cột Phone nhanh hơn nhiều sau khi tạo index.
-- INSERT chậm hơn một chút vì mỗi dòng thêm mới phải cập nhật thêm cấu trúc index.
-- Với hệ thống bệnh viện, tra cứu bệnh nhân theo số điện thoại diễn ra thường xuyên hơn thêm bệnh nhân mới, nên đánh index cho Phone là hợp lý.