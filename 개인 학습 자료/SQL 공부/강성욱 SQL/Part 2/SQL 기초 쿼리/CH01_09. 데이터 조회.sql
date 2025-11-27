-- 데이터 조회
USE sakila;

SELECT * FROM customer;
SELECT customer_id, first_name, last_name FROM customer;

-- 데이터베이스명.테이블명을 사용하여, 데이터 조회
SELECT * FROM world.city;

SELECT * FROM customer WHERE first_name = 'mary';
SELECT * FROM customer WHERE first_name >= 'mary';
SELECT * FROM customer WHERE first_name <= 'mary';
-- 테이블의 collation 확인
SHOW CREATE TABLE customer;

SELECT * FROM customer WHERE address_id < 50;
SELECT * FROM customer WHERE address_id > 50;


SELECT * FROM customer WHERE customer_id BETWEEN 3 AND 6;
SELECT * FROM customer WHERE customer_id >= 3 AND customer_id <= 6;

SELECT * FROM customer WHERE first_name BETWEEN 'L' AND 'N';


SELECT * FROM customer WHERE customer_id = 3 OR customer_id = 4 OR customer_id = 5;
SELECT * FROM customer WHERE customer_id IN (3, 4, 5);
SELECT * FROM customer WHERE first_name IN ('MARY', 'KSW');

/* Quiz
city 테이블에서 country_id 열이 103 또는 country_id 열이 86이면서 
city 열이 ‘Cheju’, ‘Sunnyvale’, ‘Dallas’인 데이터를 조회
*/
-- 오류 쿼리 
SELECT * FROM city
WHERE country_id = 103 OR country_id = 86
	AND city IN ('Cheju', 'Sunnyvale', 'Dallas');
    
-- 풀이
SELECT * FROM city WHERE country_id = 103;

SELECT * FROM city
WHERE country_id = 86
AND city IN ('Cheju', 'Sunnyvale', 'Dallas');

-- 괄호를 사용하여 우선순위 조정
SELECT * FROM city
WHERE (country_id = 103 OR country_id = 86)
AND city IN ('Cheju', 'Sunnyvale', 'Dallas');

SELECT * FROM city
WHERE country_id IN(103, 86)
AND city IN ('Cheju', 'Sunnyvale', 'Dallas');


-- NULL 검색
SELECT * FROM address;
SELECT * FROM address WHERE address2 = NULL;

-- NULL 검색은  IS NULL을 사용.
SELECT * FROM address WHERE address2 IS NULL;
SELECT * FROM address WHERE address2 IS NOT NULL;


