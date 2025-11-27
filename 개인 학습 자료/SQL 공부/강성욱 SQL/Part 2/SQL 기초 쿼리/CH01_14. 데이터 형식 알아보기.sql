USE fastcampus;
-- 실수형 데이터 입력 및 조회 
CREATE TABLE tbl_float (
col_1 FLOAT,
col_2 DOUBLE,
col_3 DECIMAL(18,2),
col_4 NUMERIC(18,2)
);

INSERT INTO tbl_float VALUES (0.7, 0.7, 1234567891234567.1234, 1234567891234567.1234);
INSERT INTO tbl_float VALUES (0.8, 0.8, 12345678912345678.1234, 12345678912345678.1234);


-- 실수형은 근사값으로 인해 = 조건으로 검색이 안됨
SELECT * FROM tbl_float WHERE col_1 = 0.7;
SELECT * FROM tbl_float WHERE col_1 >= 0.69;

SELECT * FROM tbl_float WHERE col_2 = 0.7;

-- 암시적 형 변환
SELECT 10/2;
SELECT 10/3;

-- 문자열 데이터 길이와 크기 확인
CREATE TABLE tbl_char_varchar (
col_1 CHAR(50),
col_2 VARCHAR(50)
);

INSERT INTO tbl_char_varchar VALUES ('12345', '12345');
INSERT INTO tbl_char_varchar VALUES ('ABCDE', 'ABCDE');
INSERT INTO tbl_char_varchar VALUES ('가나다라마', '가나다라마');
INSERT INTO tbl_char_varchar VALUES ('hello', '안녕하세요');
INSERT INTO tbl_char_varchar VALUES ('安寧安寧安', '安寧安寧安');

SELECT 
	col_1, CHAR_LENGTH(col_1) as char_length, LENGTH(col_1) AS char_byte,
	col_2, CHAR_LENGTH(col_2) as varchar_length, LENGTH(col_2) AS varchar_byte
FROM tbl_char_varchar;

-- 컬럼 전체 크기가 64K를 초과해서 발생하는 오류
CREATE TABLE tbl_64k (
col_1 VARCHAR(16383)
);

-- 생성 실패
CREATE TABLE tbl_64k_over (
col_1 VARCHAR(16383),
col_2 VARCHAR(10)
);

-- MySQL 문자셋 확인
SHOW CHARACTER SET;

-- Collation에 따른 정렬 순서 확인
CREATE TABLE tbl_collation (
col_latin1_general_ci VARCHAR(10) COLLATE latin1_general_ci,
col_latin1_general_cs VARCHAR(10) COLLATE latin1_general_cs,
col_latin1_bin VARCHAR(10) COLLATE latin1_bin,
col_latin7_general_ci VARCHAR(10) COLLATE latin7_general_ci
);
INSERT INTO tbl_collation VALUES ('a', 'a', 'a', 'a');
INSERT INTO tbl_collation VALUES ('b', 'b', 'b', 'b');
INSERT INTO tbl_collation VALUES ('A', 'A', 'A', 'A');
INSERT INTO tbl_collation VALUES ('B', 'B', 'B', 'B');
INSERT INTO tbl_collation VALUES ('*', '*', '*', '*');
INSERT INTO tbl_collation VALUES ('_', '_', '_', '_');
INSERT INTO tbl_collation VALUES ('!', '!', '!', '!');
INSERT INTO tbl_collation VALUES ('1', '1', '1', '1');
INSERT INTO tbl_collation VALUES ('2', '2', '2', '2');


SELECT col_latin1_general_ci FROM tbl_collation ORDER BY col_latin1_general_ci;
SELECT col_latin1_general_cs FROM tbl_collation ORDER BY col_latin1_general_cs;
SELECT col_latin1_bin FROM tbl_collation ORDER BY col_latin1_bin;
SELECT col_latin7_general_ci FROM tbl_collation ORDER BY col_latin7_general_ci;

-- 날짜 데이터 유형
CREATE TABLE tbl_date(
justdate DATE,
justtime TIME,
justdatetime DATETIME,
justtimestamp TIMESTAMP);

INSERT INTO tbl_date VALUES (now(), now(), now(), now());

SELECT * FROM tbl_date;


DROP TABLE tbl_float;
DROP TABLE tbl_char_varchar;
DROP TABLE tbl_64k;