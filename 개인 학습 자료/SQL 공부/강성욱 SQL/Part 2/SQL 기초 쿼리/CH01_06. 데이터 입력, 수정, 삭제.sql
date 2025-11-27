-- 실습용 테이블 생성
CREATE TABLE tbl_dml (
col_1 INT,
col_2 VARCHAR(50),
col_3 DATETIME
);

-- 데이터 입력
INSERT INTO tbl_dml (col_1, col_2, col_3) VALUES (1, 'fastcampus', '2024-01-01');

-- 데이터 조회
SELECT * FROM tbl_dml;

-- 데이터 타입 불일치로 인한 오류
INSERT INTO tbl_dml (col_1) VALUES ('fastcampus');

-- 컬럼 이름 생략하고 데이터 입력
INSERT INTO tbl_dml VALUES (2, 'fastcampus', '2024-01-02');

-- 컬럼 개수 불일치로 인한 입력 오류
INSERT INTO tbl_dml VALUES (3, 'fastcampus');

-- 특정 컬럼에만 데이터 입력
INSERT INTO tbl_dml (col_1, col_2) VALUES (3, 'fastcampus');

-- 컬럼 순서 변경하여, 데이터 입력
INSERT INTO tbl_dml (col_2, col_3, col_1) VALUES ('fastcampus', '2024-01-04', 4);

-- 여러 데이터를 한번에 입력
INSERT INTO tbl_dml (col_1, col_2, col_3) VALUES (5, 'fastcampus', '2024-01-05');
INSERT INTO tbl_dml (col_1, col_2, col_3) VALUES (6, 'fastcampus', '2024-01-06');
INSERT INTO tbl_dml (col_1, col_2, col_3) VALUES (7, 'fastcampus', '2024-01-07');

INSERT INTO tbl_dml (col_1, col_2, col_3) VALUES 
(8, 'fastcampus', '2024-01-08'), 
(9, 'fastcampus', '2024-01-09'),
(10, 'fastcampus', '2024-01-10');

-- 데이터 수정
UPDATE tbl_dml SET col_2 = 'campus', col_3 = '2025-01-02'
WHERE col_1 = 2;

--  PK 없는 테이블로 인한 데이터 삭제 오류 발생시, 안전모드 비활성화
SET SQL_SAFE_UPDATES = 0;

-- Workbench 툴에서 안전모드 비활성화 설정

-- 조건 누락으로 전체 데이터 수정
UPDATE tbl_dml SET col_2 = 'campus', col_3 = '2025-01-02';

-- 데이터 삭제
DELETE FROM tbl_dml WHERE col_1 = 2;

-- 데이터 전체 삭제
DELETE FROM tbl_dml; 


-- AUTO INCREMENT TABLE
CREATE TABLE tbl_auto (
col_1 INT AUTO_INCREMENT PRIMARY KEY,
col_2 VARCHAR(50),
col_3 DATETIME
);

INSERT INTO tbl_auto (col_2, col_3) VALUES ('fastcampus', '2024-01-01');
INSERT INTO tbl_auto (col_1, col_2, col_3) VALUES (2, 'fastcampus2', '2024-01-02');
INSERT INTO tbl_auto (col_1, col_2, col_3) VALUES (4, 'fastcampus4', '2024-01-04');
INSERT INTO tbl_auto (col_1, col_2, col_3) VALUES (3, 'fastcampus3', '2024-01-03');

SELECT * FROM tbl_auto;

DELETE FROM tbl_auto;

INSERT INTO tbl_auto (col_2, col_3) VALUES ('fastcampus5', '2024-01-05');

TRUNCATE TABLE tbl_auto;

INSERT INTO tbl_auto (col_2, col_3) VALUES ('fastcampus6', '2024-01-06');


-- 실습용 테이블 삭제
DROP TABLE tbl_dml;
DROP TABLE tbl_auto;
