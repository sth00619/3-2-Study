SELECT * FROM customer ORDER BY first_name;

SELECT * FROM customer ORDER BY last_name;

-- 정렬 순서에 따라 정렬 결과가 바뀜
SELECT * FROM customer ORDER BY store_id, first_name;

SELECT * FROM customer ORDER BY first_name, store_id;

-- 오름차순
SELECT * FROM customer ORDER BY first_name ASC;
SELECT * FROM customer ORDER BY first_name DESC;

-- 내림차순, 오름차순 복합 사용
SELECT * FROM customer ORDER BY store_id DESC, first_name ASC;


-- LIMIT로 상위 데이터 조회
SELECT * FROM customer ORDER BY store_id DESC, first_name ASC LIMIT 10;

-- LIMIT N, N으로 범위 지정하여 상위 N개 데이터 조회
SELECT * FROM customer ORDER BY customer_id ASC LIMIT 10, 10;

-- OFFSET 로 특정 구간 데이터 조회
SELECT * FROM customer ORDER BY customer_id ASC LIMIT 10 OFFSET 10;