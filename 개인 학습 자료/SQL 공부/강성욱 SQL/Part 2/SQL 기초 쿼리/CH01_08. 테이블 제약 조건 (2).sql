-- CHECK 제약 조건 (MySQL 8.0.16부터 지원)
CREATE TABLE tbl_check (
	id INT PRIMARY KEY,
    name VARCHAR(10),
    dob INT CHECK (dob >= 1900 AND dob <=2024),
    status INT CHECK(status in (1,2,3))
);

CREATE TABLE tbl_check2 (
	id INT PRIMARY KEY,
    name VARCHAR(10),
    dob INT,
    CONSTRAINT tbl_check_1 CHECK (dob >= 1900 AND dob <=2024)
);

CREATE TABLE tbl_check3 (
	id INT PRIMARY KEY,
    name VARCHAR(10),
    dob INT
);

ALTER TABLE tbl_check3
	ADD CONSTRAINT CHECK (dob >= 1900 AND dob <=2024);


SELECT * FROM tbl_check;

INSERT INTO tbl_check (id, name, dob) VALUES (1, '강성욱', 1900);    
INSERT INTO tbl_check (id, name, dob) VALUES (2, '강성욱2', 2024);   
INSERT INTO tbl_check (id, name, dob) VALUES (3, '강성욱3', 1899);   
INSERT INTO tbl_check (id, name, dob) VALUES (4, '강성욱4', 2025);   

INSERT INTO tbl_check (id, status) VALUES (5, 0);
INSERT INTO tbl_check (id, status) VALUES (6, 1);
INSERT INTO tbl_check (id, status) VALUES (7, 2);
INSERT INTO tbl_check (id, status) VALUES (8, 3);

    
-- CHECK 제약 조건 확을 위해 테이블 DDL 확인
SHOW CREATE TABLE tbl_check;


-- DEFAULT
CREATE TABLE tbl_default(
	id INT PRIMARY KEY,
    age INT DEFAULT 10,
    name varchar(10) DEFAULT 'unknow'
);

INSERT INTO tbl_default (id, age, name) VALUES (1, 5, 'five');

SELECT * FROM tbl_default;

INSERT INTO tbl_default (id) VALUES (2);

-- Column match error
INSERT INTO tbl_default VALUES (3);


-- FOREGIN KEY
CREATE TABLE tbl_parent (col_1 INT PRIMARY KEY);

CREATE TABLE tbl_child (col_1 INT);

ALTER TABLE tbl_child
	ADD FOREIGN KEY (col_1) REFERENCES tbl_parent(col_1);


-- case 1. 자식 테이블에만 데이터 입력 (오류 발생)
INSERT INTO tbl_child (col_1) VALUES (1);

-- case 2. 부모 테이블 입력 후 자식 테이블 입력 (정상)
INSERT INTO tbl_parent (col_1) VALUES (1);
INSERT INTO tbl_child (col_1) VALUES (1);

-- case 3. 부모테이블과 자식 테이블 다른 데이터 입력 (오류)
INSERT INTO tbl_parent (col_1) VALUES (2); -- 성공
INSERT INTO tbl_child (col_1) VALUES (3); -- 오류

SELECT * FROM tbl_parent;
SELECT * FROM tbl_child;
-- case 4. 자식이 있는데 부모에서 데이터 삭제 (오류)
DELETE FROM tbl_parent WHERE col_1 = 1;

-- case 5. 부모 데이터 삭제 후 자식 데이터 삭제 (정상)
DELETE FROM tbl_child WHERE col_1 = 1;
DELETE FROM tbl_parent WHERE col_1 = 1;

-- CASCADE 제약 조건 (ON DELETE)
CREATE TABLE tbl_parent_cascade (col_1 INT PRIMARY KEY);
CREATE TABLE tbl_child_cascade (col_1 INT);

ALTER TABLE tbl_child_cascade
	ADD FOREIGN KEY (col_1) REFERENCES tbl_parent_cascade(col_1) ON DELETE CASCADE;
    

SELECT * FROM tbl_parent_cascade;
SELECT * FROM tbl_child_cascade;
INSERT INTO tbl_parent_cascade (col_1) VALUES (1);
INSERT INTO tbl_child_cascade (col_1) VALUES (1);


DELETE FROM tbl_parent_cascade WHERE col_1 = 1;

-- CASCADE 제약 조건 (ON UPDATE)
CREATE TABLE tbl_parent_update (col_1 INT PRIMARY KEY);
CREATE TABLE tbl_child_update (col_1 INT);

ALTER TABLE tbl_child_update
	ADD FOREIGN KEY (col_1) REFERENCES tbl_parent_update(col_1) ON UPDATE CASCADE;
    
SELECT * FROM tbl_parent_update;
SELECT * FROM tbl_child_update;
INSERT INTO tbl_parent_update (col_1) VALUES (1);
INSERT INTO tbl_child_update (col_1) VALUES (1);


UPDATE tbl_parent_update SET col_1 = 2 WHERE col_1 = 1;
