CREATE DATABASE QLCH;
USE QLCH;

CREATE TABLE products(
	MaSP CHAR(10) PRIMARY KEY,
    TenSP VARCHAR(100),
    GiaBan FLOAT(10,2),
    LoaiSP INT
);

INSERT INTO products(MaSP, TenSP, GiaBan, LoaiSP)
VALUES 
('SP001','Giày da nam', 80000,1),
('SP002','Quần jeans nữ', 40000,2),
('SP003','Quần short nữ', 80000,2);

DELIMITER $$
CREATE PROCEDURE sp_get_products_by_category(IN category_id INT)
BEGIN 
	SELECT * 
    FROM products
    WHERE LoaiSP = category_id;
END$$
DELIMITER ;

CALL sp_get_products_by_category(2);
