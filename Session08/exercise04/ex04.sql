CREATE DATABASE QLCH;
USE QLCH;

CREATE TABLE orders(
	MaDH CHAR(5) PRIMARY KEY,
    Tongtien DECIMAL(10,2)
);

INSERT INTO orders (MaDH, Tongtien)
VALUES ('DH001',4000000), ('DH002',8000000);

DELIMITER $$
CREATE PROCEDURE sp_check_order_value(IN order_id CHAR(5))
BEGIN 
	DECLARE total DECIMAL(10,2);
    
    SELECT Tongtien INTO total 
    FROM orders
    WHERE MaDH = order_id;
	IF total >= 5000000 THEN
		SELECT 'Đơn hàng giá trị cao' AS thong_bao;
	ELSE 
		SELECT 'Đơn hàng bình thường' AS thong_bao;
	END IF;
END $$
DELIMITER ;

CALL sp_check_order_value('DH002');