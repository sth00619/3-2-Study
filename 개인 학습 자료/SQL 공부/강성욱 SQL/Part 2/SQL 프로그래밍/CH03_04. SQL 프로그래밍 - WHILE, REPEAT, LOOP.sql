-- while 실습 (param_2 값을 param_1 만큼 반복)
DROP PROCEDURE IF EXISTS while_test;

DELIMITER $$
CREATE PROCEDURE while_test (param_1 INT, param_2 INT)
BEGIN
	DECLARE i INT;
	DECLARE while_sum INT;
	
    SET i = 1;
	SET while_sum = 0;
	
    WHILE (i <= param_1) DO
		SET while_sum = while_sum + param_2;
		SET i = i + 1;
	END WHILE;
	
    SELECT while_sum;
END $$
DELIMITER ;

CALL while_test(10, 5);


-- while leave 
/*
첫 번째 매개변수는 반복할 횟수이며, 두 번째 매개변수를 반복할 때마다 더 한다. 
반복문이 실행되다가 100보다 크면 LEAVE를 통해 반복문을 빠져 나온다.
*/
DROP PROCEDURE IF EXISTS while_leave;

DELIMITER $$
CREATE PROCEDURE while_leave (param_1 INT, param_2 INT)
BEGIN
	DECLARE i INT;
	DECLARE while_sum INT;
	
    SET i = 1;
	SET while_sum = 0;
	
    myWhile:
	WHILE (i <= param_1) DO
		SET while_sum = while_sum + param_2;
		SET i = i + 1;
		
        IF (while_sum > 100) THEN LEAVE myWhile;
		END IF;
	END WHILE;
	
    SELECT while_sum;
END $$
DELIMITER ;

CALL while_leave(1000, 3);

-- WHILE 로 구구단 만들기
create table tbl_miltiple (col_1 varchar(100));

DROP PROCEDURE IF EXISTS while_multiple;

DELIMITER $$
CREATE PROCEDURE while_multiple()
BEGIN
	DECLARE str VARCHAR(100);
    DECLARE a INT;
    DECLARE b INT;
    
    SET a = 1;
    
    WHILE (a < 10) DO
		SET str = '';
        SET b = 1;
        
        WHILE(b < 10) DO
			SET str = CONCAT(str, ' ', a, 'X', b, '=', a * b);
            set b = b+1;
		END WHILE;
        
        SET a = a + 1;
        
        INSERT INTO tbl_miltiple VALUES(str);
	END WHILE;
END $$
DELIMITER ;

CALL while_multiple();
SELECT * FROM tbl_miltiple;


-- REPEAT
DROP PROCEDURE IF EXISTS repeat_test;

DELIMITER $$
CREATE PROCEDURE repeat_test()
BEGIN
	DECLARE x INT;
    DECLARE str VARCHAR(100);
    
    SET x = 0;
    SET str = '';
    
    aa:REPEAT 
		SET x = x + 1;
		SET str := CONCAT(str, x, ',');
        
        IF (x >= 5) THEN
            LEAVE aa; -- 반복문 탈출
        END IF; 

		UNTIL X >= 3
    END REPEAT;
    
    SELECT STR;
END$$
DELIMITER ;

CALL repeat_test();

-- LOOP (입력 값 까지 더하는 반복문)
DROP PROCEDURE IF EXISTS loop_test;


DELIMITER $$
CREATE PROCEDURE loop_test(IN var INT)
BEGIN
	DECLARE str varchar(100);
    DECLARE a INT DEFAULT 0;
	DECLARE b INT DEFAULT 0; 
	
    SET a = 0;
    SET b = 0;

	loop_xxxx:LOOP 
		IF (var <= a) THEN
			LEAVE loop_xxxx; -- loop 탈출 조건 (탈출 조건을 사용하기 위해서는 루프의 이름 지정 필요) 
		END IF;  
		
        SET a = a + 1;
		SET b = b + a; 
	END LOOP;

	SELECT b; -- 결과 값 출력

END $$﻿
DELIMITER ;

CALL loop_test(10);


-- 프로시저 삭제
DROP PROCEDURE while_test;
DROP PROCEDURE while_leave;
DROP PROCEDURE while_multiple;
DROP TABLE tbl_miltiple;
DROP PROCEDURE repeat_test;
DROP PROCEDURE loop_test;