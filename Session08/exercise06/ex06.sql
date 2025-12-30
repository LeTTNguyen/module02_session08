CREATE DATABASE QLSV;
USE QLSV;

CREATE TABLE students (
	MaSV CHAR(10) PRIMARY KEY,
    Hoten VARCHAR(100),
    DiemTB FLOAT
);

INSERT INTO students (MaSV, Hoten, DiemTB)
VALUES 
('SV001','Trần Thành Công', 8),
('SV002','Trần Thị Tuyết',7),
('SV003', 'Nguyễn Công Minh', 5.5),
('SV004', 'Lương Văn Điền',4);

DELIMITER $$ 
CREATE PROCEDURE sp_classify_student(IN student_id CHAR(10), OUT classify VARCHAR(10))
BEGIN
	DECLARE avg_score FLOAT;
    
    SELECT DiemTB INTO avg_score
    FROM students 
    WHERE MaSV = student_id;
    CASE 
		WHEN avg_score >= 8.0 THEN 
			SELECT 'Gioi' AS Xeploai;
		WHEN avg_score >= 6.5 AND avg_score < 8.0 THEN 
			SELECT 'Khá' AS Xeploai;
		WHEN avg_score >= 5.0 AND avg_score < 6.5 THEN 
			SELECT 'Trung Bình' AS Xeploai;
		ELSE SELECT 'Yếu' AS Xeploai;
	END CASE;
END $$
DELIMITER ;

CALL sp_classify_student('SV001', @classify);