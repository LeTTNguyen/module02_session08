CREATE DATABASE QLNV;
USE QLNV;

CREATE TABLE employees(
	MaNV CHAR(10) PRIMARY KEY,
    Hoten VARCHAR(100),
    Luong FLOAT(10,2)
);

INSERT INTO employees(MaNV, Hoten, Luong)
VALUES 
('NV001','Nguyênx Văn An', 15000000),
('NV002', 'Trần Bình An',20000000);

DELIMITER $$
CREATE PROCEDURE sp_get_avg_salary(OUT avg_salary FLOAT)
BEGIN 
	SELECT AVG(Luong) INTO avg_salary
    FROM employees;
END$$
DELIMITER ;

CALL sp_get_avg_salary(@avg_salary);
SELECT @avg_salary;