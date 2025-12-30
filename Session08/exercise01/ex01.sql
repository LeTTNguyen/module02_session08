CREATE DATABASE QLSV;
USE QLSV;

CREATE TABLE students (
	MaSV CHAR(10) PRIMARY KEY,
    Hoten VARCHAR(100),
    Lop VARCHAR(20)
);

DELIMITER $$ 
CREATE PROCEDURE sp_get_all_students()
BEGIN
	SELECT * FROM students;
END $$
DELIMITER ;

CALL sp_get_all_students();
