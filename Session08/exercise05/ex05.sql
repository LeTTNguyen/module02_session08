CREATE DATABASE QLNV;
USE QLNV;

CREATE TABLE employees(
	MaNV CHAR(10) PRIMARY KEY,
    Hoten VARCHAR(100),
    Luong FLOAT,
    PhongBan VARCHAR(20)
);

INSERT INTO employees(MaNV, Hoten, Luong,PhongBan)
VALUES 
('NV001','Nguyễn Văn An', 15000000,'HR'),
('NV002', 'Trần Bình An',14000000, 'IT'),
('NV003', 'Lương Gia Bảo',5000000, 'Sale');


DELIMITER $$
CREATE PROCEDURE sp_check_employees_income(IN in_name VARCHAR(100), IN in_salary FLOAT)
BEGIN 
	DECLARE salary FLOAT;
    
    SELECT Luong INTO salary 
    FROM employees
    WHERE Hoten LIKE in_name;
	IF salary  >= 15000000 THEN
		SELECT 'Thu nhập cao' AS phan_loai;
	ELSEIF salary BETWEEN 8000000 AND 15000000 THEN   
		SELECT 'Thu nhập trung bình' AS phan_loai;
	ELSEIF salary  < 8000000 THEN
		SELECT 'Thu nhập thấp' AS phan_loai;
	END IF;
END $$
DELIMITER ;

CALL sp_check_employees_income('Nguyễn Văn An',@salary);
CALL sp_check_employees_income('Trần Bình An',@salary);



