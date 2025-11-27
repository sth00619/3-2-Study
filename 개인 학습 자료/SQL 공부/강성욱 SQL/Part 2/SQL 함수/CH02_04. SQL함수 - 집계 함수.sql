-- 데이터 개수 세기
SELECT * FROM address;
SELECT COUNT(*), COUNT(address2) FROM address;

-- 그룹화 하여 데이터 세기
SELECT store_id, COUNT(*) AS cnt FROM customer GROUP BY store_id;

-- 중복 제거 후 데이터 세기
SELECT COUNT(*), COUNT(DISTINCT store_id) FROM customer;


-- 데이터 합계 구하기
SELECT SUM(amount) FROM payment;


-- 그룹화 하여 합계 구하기
SELECT staff_id, SUM(amount) FROM payment GROUP BY staff_id;

-- 합계 구할때 암시적 형 변환
CREATE TABLE tbl_sum_overflow (
col_1 int,
col_2 int,
col_3 int
);

INSERT INTO tbl_sum_overflow VALUES (1000000000,1000000000, 1000000000);
INSERT INTO tbl_sum_overflow VALUES (1000000000,1000000000, 1000000000);
INSERT INTO tbl_sum_overflow VALUES (1000000000,1000000000, 1000000000);

SELECT SUM(col_1) FROM tbl_sum_overflow;
SELECT SUM(col_1 + col_2 + col_3) FROM tbl_sum_overflow;

DROP TABLE tbl_sum_overflow;

-- 데이터 평균 구하기
SELECT AVG(amount) FROM payment;

-- 그룹화 하여 평균 구하기
SELECT staff_id, AVG(amount) FROM payment GROUP BY staff_id;

-- 최솟값, 최댓값
SELECT MIN(amount), MAX(amount) FROM payment;
SELECT MIN(first_name), MAX(first_name) FROM customer;

-- 그룹의 최솟값, 최댓값
SELECT staff_id,MIN(amount), MAX(amount) FROM payment GROUP BY staff_id;

-- 부분합과 총합
SELECT customer_id, staff_id, SUM(amount) 
FROM payment
GROUP BY customer_id, staff_id WITH ROLLUP;

SELECT staff_id, customer_id, SUM(amount) 
FROM payment
GROUP BY staff_id, customer_id WITH ROLLUP;

-- 표준편차
SELECT STDDEV(amount), STDDEV_SAMP(amount) FROM payment;
