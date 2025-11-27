-- CONCAT 문자열 결합
SELECT CONCAT('I ', 'Love ', 'MySQL');
SELECT CONCAT(first_name, ', ', last_name) AS col FROM customer;
SELECT CONCAT(first_name, ' ', last_name, ' : ', email) as col FROM customer;

-- CONCAT NULL 문자열 결합
SELECT 
	first_name, last_name,
	CONCAT(NULL, first_name, last_name) AS col 
FROM customer;

-- CONCAT_WS (구분자 자동 적용)
SELECT 
	CONCAT_WS(', ',first_name, last_name, email) AS col
FROM customer;

SELECT 
	CONCAT_WS('# ',first_name, last_name, email) AS col
FROM customer;

-- CONCAT_WS NULL 결합
SELECT 
	CONCAT_WS(', ',first_name, NULL, last_name, email) AS col
FROM customer;

SELECT * FROM address;

SELECT 
	*, CONCAT(address, address2, district) AS col
FROM address;

SELECT 
	*, CONCAT_WS(' ',address, address2, district) AS col
FROM address;

-- CAST 형변환
SELECT NOW(), CAST(NOW() AS SIGNED);
SELECT CAST(20240501 AS DATE);
SELECT CAST(20240501 AS CHAR);

-- CONVERT 형변환
SELECT NOW(), CONVERT(now(), SIGNED);
SELECT CONVERT(20240501, DATE);
SELECT CONVERT(20240501, CHAR);

-- 형변환시 문자열 잘림 주의
SELECT CONVERT(20240501, CHAR(5));

CREATE TABLE tbl_convert(
col_1 CHAR(5)
);

INSERT INTO tbl_convert
SELECT CONVERT(20240501, CHAR(5));

INSERT INTO tbl_convert VALUES ('20240501');

DROP TABLE tbl_convert;

-- 형 변환시 오버플로우 주의 
-- MySQL 워크벤치에선 오류가 발생하지 않아 콘솔에서 진행
SELECT 9223372036854775807 + 1;

-- 오버플로우 예방을위해 UNSIGNED로 변경
SELECT CAST(9223372036854775807 AS UNSIGNED) + 1;


-- NULL 대체하기
SELECT film_id, title, original_language_id FROM film;
SELECT film_id, title, IFNULL(original_language_id, 'NULL 대체값') as original_language_id FROM film;

CREATE TABLE tbl_IFNULL(
col_1 int, 
col_2 int
);

INSERT INTO tbl_IFNULL (col_1, col_2) VALUES (1, 1);
INSERT INTO tbl_IFNULL (col_1, col_2) VALUES (2, 2);
INSERT INTO tbl_IFNULL (col_1) VALUES (3 );

SELECT col_1, IFNULL(col_2, '널 대체값') as col_2 FROM tbl_IFNULL;

drop table tbl_ifnull;

-- COALESCE 로 NULL이 아닌 값이 나올때 까지 대체하기 
CREATE TABLE tbl_COALESCE (
col_1 INT,
col_2 VARCHAR(10),
col_3 VARCHAR(10),
col_4 VARCHAR(10),
col_5 VARCHAR(10)
);

INSERT INTO tbl_COALESCE VALUES (1, NULL, 'col_3', 'col_4', 'col_5');
INSERT INTO tbl_COALESCE VALUES (2, NULL, NULL, NULL, 'col_5');
INSERT INTO tbl_COALESCE VALUES (3, NULL, NULL, NULL, NULL);

SELECT * FROM tbl_COALESCE;

SELECT *, IFNULL(col_2, col_3)
FROM tbl_COALESCE WHERE col_1 = 1;

SELECT *, COALESCE(col_2, col_3, col_4, col_5)
FROM tbl_COALESCE WHERE col_1 = 2;

-- 마지막 컬럼에도 NULL 인경우 NULL 반환
SELECT *, COALESCE(col_2, col_3, col_4, col_5)
FROM tbl_COALESCE WHERE col_1 = 3;