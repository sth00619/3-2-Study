-- 데이터베이스 생성
CREATE DATABASE fastcampus;
CREATE DATABASE fastcampus2;

-- 데이터베이스 선택
USE fastcampus;
USE fastcampus2;

-- 데이터베이스 삭제
DROP DATABASE fastcampus2; 

-- 테이블 생성
CREATE TABLE tbl_a (
col_1 INT AUTO_INCREMENT PRIMARY KEY ,
col_2 VARCHAR(50),
col_3 DATETIME
);

-- 테이블 수정 (컬럼 추가)
ALTER TABLE tbl_a
	ADD COLUMN col_4 VARCHAR(50);

-- 컬럼 추가시 특정 컬럼 뒤에 넣기
ALTER TABLE tbl_a
	ADD COLUMN col_5 INT AFTER col_2;


-- 컬럼 추가시 맨 앞 컬럼에 넣기
ALTER TABLE tbl_a
	ADD COLUMN col_6 INT FIRST;

    
-- 테이블 수정 (컬럼 사이즈 수정)
ALTER TABLE tbl_a
	MODIFY COLUMN col_4 VARCHAR(10);

-- 테이블 정보 확인
DESC tbl_a;
    
-- 테이블 수정 (컬럼 이름 변경)
ALTER TABLE tbl_a
	CHANGE COLUMN col_4 del_col varchar(10);
    
-- 컬럼 삭제
ALTER TABLE tbl_a
	DROP COLUMN  del_col;

-- 테이블 이름 변경
ALTER TABLE tbl_a
	RENAME tbl_new;

-- 테이블 삭제
DROP TABLE tbl_new;


