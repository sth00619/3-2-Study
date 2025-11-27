-- IF 구문
SELECT IF(0 < 1, 'yes', 'no');

-- 컬럼에 IF 구문 사용
SELECT 	
store_id,     
IF(store_id = 1, 'A', 'B') AS if_status 
FROM customer GROUP BY store_id;

-- WHERE 절에 IF 구문 사용
SELECT 
	* 
FROM customer
WHERE IF(store_id = 1, 'Y', 'N') = 'Y'

-- IF 구문과 합계 함수 사용
SELECT SUM(IF(staff_id = 1, amount, 0)) FROM payment;
-- 검수
SELECT SUM(amount) FROM payment WHERE staff_id = 1



-- IF DEMO
DROP PROCEDURE IF EXISTS if_demo;

DELIMITER &&
CREATE PROCEDURE if_demo( num1 INT)
BEGIN
	DECLARE if_var VARCHAR(100);
	IF num1 < 5000 THEN
		SET if_var =  'Input is less than 5000.';
	END IF;
  
	SELECT if_var;
END &&
DELIMITER ;

call if_demo(4500);
call if_demo(5000);


-- IF ELSE DEMO
DROP PROCEDURE IF EXISTS if_else_demo;

DELIMITER &&
CREATE PROCEDURE if_else_demo( num1 INT)
BEGIN
	DECLARE if_var VARCHAR(100);
	IF num1 < 5000 THEN
		SET if_var =  '입력값은 5000 보다 작습니다.';
	ELSE
		SET if_var =  '입력값은 5000 보다 크거나 같습니다.';
	END IF;
  
	SELECT if_var;
END &&
DELIMITER ;

call if_else_demo(4500);
call if_else_demo(5500);


-- IF ELSEIF DEMO

DROP PROCEDURE IF EXISTS if_elseif_demo;

DELIMITER &&
CREATE PROCEDURE if_elseif_demo( num1 INT)
BEGIN
	DECLARE if_var VARCHAR(100);
	IF num1 < 5000 THEN
		SET if_var =  '입력값은 5000 보다 작습니다.';
	ELSEIF num1 = 5000 THEN
		SET if_var =  '입력값은 5000 입니다.';
	ELSE
		SET if_var =  '입력값은 5000 보다 큽니다.';
	END IF;
  
	SELECT if_var;
END &&
DELIMITER ;

call if_elseif_demo(4500);
call if_elseif_demo(5000);
call if_elseif_demo(5500);

-- IF ~ ELSE 구문 사용 (문법 오류 발생)
SELECT
	customer_id,
	store_id,
	address_id,
	IF customer_id < 5 
		THEN customer_id + address_id
	ELSE 
		customer_id >= 5 customer_id - address_id
	END IF
FROM customer;

-- IF ~ ELSE 구문 사용 (프로시저로 생성, 문법 오류 발생)
DELIMITER &&
CREATE PROCEDURE If_state_2()
BEGIN

SELECT
	customer_id,
	store_id,
	address_id,
	IF customer_id < 5 THEN customer_id + address_id
	ELSE customer_id >= 5 customer_id - address_id
	END IF
FROM customer;

END &&
DELIMITER ;



-- IF ~ ELSE 구문 사용 (프로시저로 생성)
DELIMITER &&
CREATE PROCEDURE If_state_3 (
in p_customer_id int,
out p_customer_level varchar(10) 
)
BEGIN
	DECLARE v_amount double;
    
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

END &&
DELIMITER ;

CALL If_state_3(2, @customer_level);
select @customer_level


drop procedure If_state_3;

-- SELECT 구문에서 IF로 ELSE IF 표현하기
SELECT 
	customer_id,
    SUM(amount) as payment,
   IF(SUM(amount) < 100, 'SILVER',
   IF((SUM(amount) >= 100 && SUM(amount) <= 150), 'GOLD',
   IF((SUM(amount) > 150), 'PLATINUM', ''))) as customer_level
FROM payment
GROUP BY customer_id;


