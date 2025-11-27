-- WHERE 절에 서브 쿼리 사용
SELECT * 
FROM customer
WHERE customer_id = (
	SELECT customer_id FROM customer WHERE first_name = 'MIKE'
    );
    
-- 단일행 서브 쿼리에 2건의 결과 반환되었을때 오류
SELECT * FROM customer
WHERE customer_id = (
	SELECT customer_id FROM customer WHERE first_name IN('MIKE', 'ANA')
    );

-- IN을 활용한 다중행 서브쿼리
SELECT * FROM customer
WHERE customer_id IN (
	SELECT customer_id FROM customer WHERE first_name IN('MIKE', 'ANA')
    );
    

-- JOIN을 서브쿼리로 변경
SELECT
	a.film_id, a.title
FROM film AS a
	INNER JOIN film_category AS b ON a.film_id = b.film_id
	INNER JOIN category AS c ON b.category_id = c.category_id
WHERE c.name = 'Action';

SELECT
	film_id, title
FROM film
WHERE film_id IN (
	SELECT a.film_id
	FROM film_category AS a
		INNER JOIN category AS b ON a.category_id = b.category_id
	WHERE b.name = 'Action');

-- ANY를 활용한 서브 쿼리 (서브 쿼리 결과에서 값이 하나라도 만족하는 조건으로 데이터를 조회)
SELECT * 
FROM customer
WHERE customer_id = ANY (
	SELECT customer_id 
    FROM customer 
    WHERE first_name IN('MIKE', 'ANA')
    );

-- 서브 쿼리의 결과값보다 작은 값을 조건으로 데이터 조회
SELECT * 
FROM customer
WHERE customer_id < ANY (
	SELECT customer_id 
    FROM customer 
    WHERE first_name IN('MIKE', 'ANA')
    );

-- 서브 쿼리의 결과값보다 큰 값을 조건으로 데이터 조회
SELECT * 
FROM customer
WHERE customer_id > ANY (
	SELECT customer_id 
    FROM customer 
    WHERE first_name IN('MIKE', 'ANA')
    );
    
-- 서브쿼리에 EXISTS 사용
SELECT * 
FROM customer
WHERE EXISTS(
	SELECT customer_id 
    FROM customer 
    WHERE first_name IN ('MIKE', 'ANA')
    );
    
SELECT * 
FROM customer
WHERE EXISTS(
	SELECT customer_id 
    FROM customer 
    WHERE first_name IN ('KANG')
    );
    
-- 서브쿼리에 ALL 사용 (서브 쿼리 결괏값에 있는 모든 값을 만족하는 조건을 주 쿼리에서 검색하여 결과를 반환)
SELECT * 
FROM customer
WHERE customer_id = ALL (
	SELECT customer_id 
	FROM customer 
	WHERE first_name IN('MIKE', 'ANA')
	);
    
    
-- FROM 절에 서브 쿼리 사용
SELECT
	a.customer_id, a.first_name, a.last_name, a.email,
    b.address_id, b.address, b.district, b.city_id, b.postal_code,
    c.city, c.country_id,
    d.country
FROM customer as a
	INNER JOIN address as b on a.address_id = b.address_id
    INNER JOIN city as c on b.city_id = c.city_id
    INNER JOIN country as d on c.country_id = d.country_id;


SELECT
	a.customer_id, a.first_name, a.last_name, a.email,
    b.address_id, b.address, b.district, b.city_id, b.postal_code,
    c.city, c.country
FROM customer as a
	INNER JOIN address as b on a.address_id = b.address_id
    INNER JOIN (
		SELECT x.city_id, x.city, y.country 
        FROM city as x
			INNER JOIN country as y on x.country_id = y.country_id
            ) as c on b.city_id = c.city_id;



-- SELECT 절에 서브쿼리 사용
SELECT
	a.customer_id, a.first_name, a.last_name, a.email,
    b.address_id, b.address, b.district, b.city_id, b.postal_code,
    (SELECT city FROM city WHERE city_id = b.city_id) as city    
FROM customer as a
	INNER JOIN address as b on a.address_id = b.address_id
   