-- 스토어드 프로시저 생성
DROP PROCEDURE IF EXISTS test_proc;

DELIMITER $$
CREATE PROCEDURE test_proc()
BEGIN
	DECLARE customer_cnt INT;
	DECLARE add_number INT;
	
    SET customer_cnt = 0;
	SET add_number = 100;
	SET customer_cnt = (SELECT COUNT(*) FROM customer);
	
    SELECT customer_cnt + add_number;
END $$
DELIMITER ;

-- 스토어드 프로시저 실행
CALL test_proc();

-- 스토어드 프로시저 확인
SHOW CREATE PROCEDURE test_proc;

-- 스토어드 프로시저 삭제
DROP PROCEDURE test_proc;

-- DELIMITER 기호 변경
DROP PROCEDURE IF EXISTS test_proc_delimiter;

DELIMITER !!
CREATE PROCEDURE test_proc_delimiter()
BEGIN
	DECLARE customer_cnt INT;
	DECLARE add_number INT;
	
    SET customer_cnt = 0;
	SET add_number = 100;
	SET customer_cnt = (SELECT COUNT(*) FROM customer);
	
    SELECT customer_cnt + add_number;
END !!
DELIMITER ;

-- 스토어드 프로시저 실행
CALL test_proc_delimiter();


-- IN, OUT 파라메터
DROP PROCEDURE IF EXISTS test_proc_in_out;

DELIMITER $$
CREATE PROCEDURE test_proc_in_out(
IN in_param int,
OUT out_param int 
)
BEGIN
	DECLARE customer_cnt INT;
	
    SET customer_cnt = 0;
	SET customer_cnt = (SELECT COUNT(*) FROM customer);
	
    SELECT customer_cnt + in_param;
    SET out_param = customer_cnt * in_param;
END $$
DELIMITER ;

-- 스토어드 프로시저 실행
DECLARE @out_param int;
CALL test_proc_in_out(100, @out_param);
SELECT @out_param