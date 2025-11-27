 -- 테이블 생성시 not null 컬럼 설정 
CREATE TABLE tbl_not_null(
id INT NOT NULL,
name VARCHAR(30)
);

-- null 입력으로 인한 오류
INSERT INTO tbl_not_null (name) values ('null 입력');
INSERT INTO tbl_not_null (id, name) values (null, 'null 입력');

-- null이 발생하지 않도록 데이터 입력
INSERT INTO tbl_not_null (id) values (1);
 
SELECT * FROM tbl_not_null;
 
-- 새로운 컬럼 추가시 not null 지정한 필드 추가
ALTER TABLE tbl_not_null
	ADD col_not_null VARCHAR(30) NOT NULL; 
    
-- 기존 컬럼을 not null로 수정 (기존 데이터에 NULL 존재 경우 오류 발생)
ALTER TABLE tbl_not_null
	MODIFY COLUMN name VARCHAR(30) NOT NULL; 

UPDATE tbl_not_null SET name = 'fastcampus'


-- 테이블 생성시 primary key 컬럼 설정 
CREATE TABLE tbl_pk(
id INT PRIMARY KEY,
name VARCHAR(30)
);

CREATE TABLE tbl_pk2(
id INT,
name VARCHAR(30),
PRIMARY KEY (ID)
);

CREATE TABLE tbl_pk3(
id INT,
name VARCHAR(30),
CONSTRAINT pk_id PRIMARY KEY (ID)
);

CREATE TABLE tbl_pk4(
id INT,
name VARCHAR(30)
);

ALTER TABLE tbl_pk4
	ADD CONSTRAINT pk_id PRIMARY KEY (ID);


INSERT INTO tbl_pk (id, name) VALUES (1, 'name1');

SELECT * FROM tbl_pk;

INSERT INTO tbl_pk (name) VALUES ('name2');
INSERT INTO tbl_pk (id, name) VALUES (1, 'name2');

-- 테이블 생성시 unique 컬럼 설정 
CREATE TABLE tbl_unique(
id INT,
name VARCHAR(30) UNIQUE
);

INSERT INTO tbl_unique VALUES (1, 'name1');

SELECT * FROM tbl_unique;

INSERT INTO tbl_unique VALUES (2, null);
INSERT INTO tbl_unique VALUES (3, null);
INSERT INTO tbl_unique VALUES (4, 'name1');
INSERT INTO tbl_unique (id) VALUES (5);


-- 실습 테이블 삭제
DROP TABLE tbl_not_null;
DROP TABLE tbl_pk;
DROP TABLE tbl_pk2;
DROP TABLE tbl_pk3;
DROP TABLE tbl_pk4;
DROP TABLE tbl_unique;