-- 사용자 함수를 생성하기 전 권한 부여
SET GLOBAL log_bin_trust_function_creators = 1;

-- 사용자 함수 생성 (인풋 2개를 받아 더하는 함수 제작)
DROP FUNCTION IF EXISTS user_sum;
DELIMITER $$
CREATE FUNCTION user_sum(num_1 INT, num_2 INT)
	RETURNS INT
BEGIN
		RETURN num_1 + num_2;
END $$
DELIMITER ;

-- 함수 실행
SELECT user_sum (1, 5);

-- 함수 삭제
DROP FUNCTION user_sum;

-- 조회 쿼리분에서 함수 실행
-- 사용자 ID 결제 금액 합계 조회
DROP FUNCTION IF EXISTS user_payment;
DELIMITER $$
CREATE FUNCTION user_payment(user_id INT)
	RETURNS double
BEGIN
		DECLARE sum_payment double;
        SET sum_payment = (SELECT sum(amount) FROM payment WHERE customer_id = user_id);
		RETURN sum_payment;
END $$
DELIMITER ;

SELECT
	customer_id, 
	user_payment(customer_id) AS payments
FROM customer;

DROP FUNCTION user_payment;


-- 고객 등급을 조회하는 함수 생성 및 실행
DROP FUNCTION IF EXISTS fn_vip;

DELIMITER $$
CREATE FUNCTION fn_vip (p_customer_id int)
	RETURNS varchar(50)
BEGIN
	DECLARE v_amount double;
    DECLARE p_customer_level varchar(50);
	SELECT
		sum(amount) into v_amount
	FROM payment
    WHERE customer_id = p_customer_id;
    
	IF v_amount > 150 THEN
		SET p_customer_level = 'PLATINUM';
	ELSEIF (v_amount <= 150 AND v_amount >= 100) THEN
		SET p_customer_level = 'GOLD';
	ELSEIF v_amount < 100 THEN
		SET p_customer_level = 'SILVER';
	END IF;
    
    RETURN p_customer_level;

END $$
DELIMITER ;

SELECT
	customer_id, 
	user_payment(customer_id) AS payments,
    fn_vip(customer_id) as customer_level
FROM customer;



-- 커서 실습
/* payment 테이블에서 staff_id가 1인 고객의 
해당하는 결제 금액(amount)을 한 행씩 읽으면서 값을 더한다
*/
DROP PROCEDURE IF EXISTS cursor_test;

DELIMITER $$
CREATE PROCEDURE cursor_test()
BEGIN
	DECLARE endOfRow BOOLEAN DEFAULT FALSE; -- 마지막 커서 행인지를 저장하기 위한 변수 설정(기본값: FALSE)
	
    -- 커서에 사용할 변수
	DECLARE user_payment_id INT; -- payment_id를 저장할 변수
	DECLARE user_amount DECIMAL(10,2) DEFAULT 0; -- amount를 저장할 변수
	
    DECLARE idCursor CURSOR FOR -- 커서 선언

	SELECT payment_id FROM payment WHERE staff_id = 1;

	-- 반복 조건 선언
	DECLARE CONTINUE HANDLER -- 행의 끝이면 endOfRow 변수에 TRUE 대입
	FOR NOT FOUND SET endOfRow = TRUE;

	-- 커서 열기
	OPEN idCursor;

	-- 반복 구문
	sum_loop : LOOP
		FETCH idCursor INTO user_payment_id; -- 첫 번째 데이터 가져오기
		IF endOfRow THEN
			LEAVE sum_loop; -- 마지막 행이면 종료
		END IF;
		
        -- 데이터 처리
		SET user_amount = user_amount + (SELECT amount FROM payment WHERE payment_id = user_payment_id);
	END LOOP sum_loop;

	-- 데이터 결과 반환
	SELECT user_amount;

	-- 커서 닫기
	CLOSE idCursor;
END$$
DELIMITER ;

-- 프로시저 실행
CALL cursor_test();