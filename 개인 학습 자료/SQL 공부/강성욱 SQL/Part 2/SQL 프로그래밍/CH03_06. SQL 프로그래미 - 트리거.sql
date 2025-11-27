-- 트리거 실습을 진행할 테이블 생성
-- tbl_trigger_1 : 데이터 원본 테이블
DROP TABLE IF EXISTS tbl_trigger_1;
CREATE TABLE tbl_trigger_1 (
col_1 INT,
col_2 VARCHAR(50)
);

-- tbl_trigger_2 : 트리거가 발생되었을때 기록되는 트리거 테이블
DROP TABLE IF EXISTS tbl_trigger_2;
CREATE TABLE tbl_trigger_2 (
col_1 INT,
col_2 VARCHAR(50)
);

INSERT INTO tbl_trigger_1 VALUES (1, '데이터 1 입력');
SELECT * FROM tbl_trigger_1;
SELECT * FROM tbl_trigger_2;


-- INSERT 트리거 생성
DROP TRIGGER IF EXISTS insert_tirgger;
DELIMITER $$
CREATE TRIGGER insert_tirgger
	AFTER INSERT
		ON tbl_trigger_1
	FOR EACH ROW
BEGIN
	INSERT INTO tbl_trigger_2 VALUES (NEW.col_1, NEW.col_2);
END $$
DELIMITER ;

INSERT INTO tbl_trigger_1 VALUES (10, '데이터 10 입력');
SELECT * FROM tbl_trigger_1;
SELECT * FROM tbl_trigger_2;

-- UPDATE 트리거 생성
DROP TRIGGER IF EXISTS update_tirgger;
DELIMITER $$
CREATE TRIGGER update_tirgger
	AFTER UPDATE
		ON tbl_trigger_1
	FOR EACH ROW
BEGIN
	INSERT INTO tbl_trigger_2 VALUES (OLD.col_1, OLD.col_2);
END $$
DELIMITER ;

-- 데이터 수정 후 트리거 테이블 확인
UPDATE tbl_trigger_1 SET col_1 = 2, col_2 = '1을 2로 수정';
SELECT * FROM tbl_trigger_1;
SELECT * FROM tbl_trigger_2;

-- DELETE 트리거 생성
DROP TRIGGER IF EXISTS delete_tirgger;
DELIMITER $$
CREATE TRIGGER delete_tirgger
	AFTER DELETE
		ON tbl_trigger_1
	FOR EACH ROW
BEGIN
	INSERT INTO tbl_trigger_2 VALUES (OLD.col_1, OLD.col_2);
END $$
DELIMITER ;

DELETE FROM tbl_trigger_1;

SELECT * FROM tbl_trigger_1;
SELECT * FROM tbl_trigger_2;

-- 하나의 테이블에서 INSERT, UPDATE, DELETE 트리거 활동 구분해서 저장
DROP TABLE IF EXISTS tbl_trigger_3;
CREATE TABLE tbl_trigger_3 (
col_1 INT,
col_2 VARCHAR(50)
);

DROP TABLE IF EXISTS tbl_trigger_4;
CREATE TABLE tbl_trigger_4 (
col_1_OLD INT,
col_2_OLD VARCHAR(50),
col_1_NEW INT,
col_2_NEW VARCHAR(50),
reg_date DATETIME,
data_action varchar(10)
);


-- INSERT 트리거 생성
DROP TRIGGER IF EXISTS insert_tirgger3;
DELIMITER $$
CREATE TRIGGER insert_tirgger3
	AFTER INSERT
		ON tbl_trigger_3
	FOR EACH ROW
BEGIN
	INSERT INTO tbl_trigger_4 (col_1_NEW, col_2_NEW, reg_date, data_action)
    VALUES (NEW.col_1, NEW.col_2, NOW(), 'insert');
END $$
DELIMITER ;

-- UPDATE 트리거 생성
DROP TRIGGER IF EXISTS update_tirgger3;
DELIMITER $$
CREATE TRIGGER update_tirgger3
	AFTER UPDATE
		ON tbl_trigger_3
	FOR EACH ROW
BEGIN
	INSERT INTO tbl_trigger_4 (col_1_OLD, col_2_OLD, col_1_NEW, col_2_NEW, reg_date, data_action)
    VALUES (OLD.col_1, OLD.col_2, NEW.col_1, NEW.col_2, NOW(), 'update');
END $$
DELIMITER ;


-- DELETE 트리거 생성
DROP TRIGGER IF EXISTS delete_tirgger_3;
DELIMITER $$
CREATE TRIGGER delete_tirgger_3
	AFTER DELETE
		ON tbl_trigger_3
	FOR EACH ROW
BEGIN
	INSERT INTO tbl_trigger_4 (col_1_OLD, col_2_OLD, reg_date, data_action)
    VALUES (OLD.col_1, OLD.col_2, NOW(), 'delete');
END $$
DELIMITER ;

-- 데이터 입력, 수정, 삭제 테스트
INSERT INTO tbl_trigger_3 VALUES (1, '데이터 1 입력');
UPDATE tbl_trigger_3 SET col_1 = 2, col_2 = '1을 2로 수정';
DELETE FROM tbl_trigger_3;

SELECT * FROM tbl_trigger_3;
SELECT * FROM tbl_trigger_4;
