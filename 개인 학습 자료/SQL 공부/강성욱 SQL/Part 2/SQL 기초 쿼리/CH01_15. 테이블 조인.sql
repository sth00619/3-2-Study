--  INNER JOIN 
SELECT * FROM customer;
SELECT * FROM address;

SELECT
	a.*, b.*
FROM customer as a
	INNER JOIN address as b on a.address_id = b.address_id;
    

SELECT
	a.customer_id, a.first_name, a.last_name, a.email,
    b.address_id, b.address, b.district, b.city_id, b.postal_code
FROM customer as a
	INNER JOIN address as b on a.address_id = b.address_id;
    
-- 3개의 테이블 조인
SELECT
	a.customer_id, a.first_name, a.last_name, a.email,
    b.address_id, b.address, b.district, b.city_id, b.postal_code,
    c.city, c.country_id
FROM customer as a
	INNER JOIN address as b on a.address_id = b.address_id
    INNER JOIN city as c on b.city_id = c.city_id;
    
-- 4개의 테이블 조인
SELECT
	a.customer_id, a.first_name, a.last_name, a.email,
    b.address_id, b.address, b.district, b.city_id, b.postal_code,
    c.city, c.country_id,
    d.country
FROM customer as a
	INNER JOIN address as b on a.address_id = b.address_id
    INNER JOIN city as c on b.city_id = c.city_id
    INNER JOIN country as d on c.country_id = d.country_id;


-- JOIN시 컬럼 이름이 유일하지 않을 경우 오류 발생
SELECT
	address_id
FROM customer AS a
INNER JOIN address AS b ON a.address_id = b.address_id
WHERE a.first_name = 'ROSA';

-- LEFT OUTER JOIN
SELECT
	a.address, a.address_id AS a_address_id,
	b.address_id AS b_address_id, b.store_id
FROM address AS a
	LEFT OUTER JOIN store AS b ON a.address_id = b.address_id;

-- LEFT OUTER JOIN (NULL)
SELECT
	a.address, a.address_id AS a_address_id,
	b.address_id AS b_address_id, b.store_id
FROM address AS a
	LEFT OUTER JOIN store AS b ON a.address_id = b.address_id
WHERE b.address_id IS NULL;

-- RIGHT OUTER JOIN
SELECT
	a.address, a.address_id AS a_address_id,
	b.address_id AS b_address_id, b.store_id
FROM address AS a
	RIGHT OUTER JOIN store AS b ON a.address_id = b.address_id;
    
-- FULL OUTER JOIN
SELECT
	a.address_id AS a_address_id, a.store_id,
	b.address, b.address_id AS b_address_id
FROM store AS a
	LEFT OUTER JOIN address AS b ON a.address_id = b.address_id
UNION
SELECT
	a.address_id AS a_address_id, a.store_id,
	b.address, b.address_id AS b_address_id
FROM store AS a
	RIGHT OUTER JOIN address AS b ON a.address_id = b.address_id;
    
-- FULL OUTER JOIN (NULL) : 양쪽 테이블에 존재하는 데이터만 조회 (교집합 제외)
SELECT
	a.address_id AS a_address_id, a.store_id,
	b.address, b.address_id AS b_address_id
FROM store AS a
	LEFT OUTER JOIN address AS b ON a.address_id = b.address_id
WHERE b.address_id IS NULL
UNION
SELECT
	a.address_id AS a_address_id, a.store_id,
	b.address, b.address_id AS b_address_id
FROM store AS a
	RIGHT OUTER JOIN address AS b ON a.address_id = b.address_id
WHERE a.address_id IS NULL;

-- CROSS JOIN
USE fastcampus;

CREATE TABLE tbl_cross1(num INT);
CREATE TABLE tbl_cross2(name VARCHAR(10));
INSERT INTO tbl_cross1 VALUES (1), (2), (3);
INSERT INTO tbl_cross2 VALUES ('fastcampus'), ('SQL'), ('Study');

SELECT
	a.num, b.name
FROM tbl_cross1 AS a
	CROSS JOIN tbl_cross2 AS b
ORDER BY a.num;

SELECT
	a.num, b.name
FROM tbl_cross1 AS a
	CROSS JOIN tbl_cross2 AS b
WHERE a.num = 1;


-- SELF JOIN
use sakila;

SELECT 
	a.customer_id AS a_customer_id, a.first_name,
    b.customer_id AS b_customer_id, b.first_name
FROM customer AS a
	INNER JOIN customer AS b ON a.customer_id = b.customer_id;
    
-- SELF JOIN을 활용한 결제 금액 증감 확인
SELECT
	a.payment_id, a.amount, b.payment_id, b.amount, b.amount - a.amount AS profit_amount
FROM payment AS a
	LEFT OUTER JOIN payment AS b ON a.payment_id = b.payment_id -1;
    