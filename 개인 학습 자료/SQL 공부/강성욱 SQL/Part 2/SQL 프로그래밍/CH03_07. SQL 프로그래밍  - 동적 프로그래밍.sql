-- 동적 SQL 조회
PREPARE dynamic_query FROM 'SELECT * FROM customer WHERE customer_id = ?';
SET @a = 1;
EXECUTE dynamic_query USING @a;
DEALLOCATE PREPARE dynamic_query;

-- 여러 파라메터를 사용할 경우
SET @tbl_name = 'customer';
SET @col_name = 'first_name';
SET @name_value = 'MARY';
SET @sql = (SELECT CONCAT('SELECT * FROM ', @tbl_name, ' WHERE ', @col_name, ' = ''', @name_value,'''') );
PREPARE dynamic_query FROM @sql;
EXECUTE dynamic_query;
DEALLOCATE PREPARE dynamic_query;


-- 스토어드 프로시저에서 동적 SQL 실행
DROP PROCEDURE IF EXISTS test_dynamic;
DELIMITER $$
CREATE PROCEDURE test_dynamic (t_name VARCHAR(50), c_name VARCHAR(50), customer_id INT)
BEGIN
SET @t_name = t_name;
SET @c_name = c_name;
SET @customer_id = customer_id;
SET @sql = CONCAT('SELECT ', @c_name, ' FROM ', @t_name, ' WHERE customer_id =', @customer_id);
SELECT @sql;
PREPARE dynamic_query FROM @sql;
EXECUTE dynamic_query;
DEALLOCATE PREPARE dynamic_query;
END $$
DELIMITER ;

CALL test_dynamic('payment', '*', 1);


-- 동적 SQL 사용시 주의 (Injection 공격에 주의)
CREATE TABLE tbl_injection (num INT);
INSERT INTO tbl_injection VALUES (1);
SELECT * FROM tbl_injection;

SET @a = 'DROP TABLE tbl_injection';
PREPARE dynamic_query FROM @a;
EXECUTE dynamic_query;
DEALLOCATE PREPARE dynamic_query;

SELECT * FROM tbl_injection;


-- 동적 SQL 사용시 주의 (런타임 컴파일 오류 주의)
DROP PROCEDURE IF EXISTS test_dynamic;
DELIMITER $$
CREATE PROCEDURE doit_dynamic (t_name VARCHAR(50), c_name VARCHAR(50), customer_id INT)
BEGIN
SET @t_name = t_name;
SET @c_name = c_name;
SET @customer_id = customer_id;
SET @sql = CONCAT('SELECTTTTTTT ', @c_name, ' FROM ', @t_name, ' WHERE customer_id =', @customer_id);
SELECT @sql;
PREPARE dynamic_query FROM @sql;
EXECUTE dynamic_query;
DEALLOCATE PREPARE dynamic_query;
END $$
DELIMITER ;

CALL test_dynamic('payment', '*', 1);
