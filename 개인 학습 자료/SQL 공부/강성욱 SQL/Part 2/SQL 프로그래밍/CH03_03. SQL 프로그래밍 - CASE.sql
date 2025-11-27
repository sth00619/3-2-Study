-- SELECT 구문에서 IF로 ELSE IF 표현하기
SELECT 
	customer_id,
    SUM(amount) as payment,
   IF(SUM(amount) < 100, 'SILVER',
   IF((SUM(amount) >= 100 && SUM(amount) <= 150), 'GOLD',
   IF((SUM(amount) > 150), 'PLATINUM', ''))) as customer_level
FROM payment
GROUP BY customer_id;

-- CASE (IF)
SELECT customer_id, SUM(amount) AS amount,
	CASE
		WHEN SUM(amount) >= 150 THEN 'VVIP'
		WHEN SUM(amount) >= 120 THEN 'VIP'
		WHEN SUM(amount) >= 100 THEN 'GOLD'
		WHEN SUM(amount) >= 80 THEN 'SILVER'
		ELSE 'BRONZE'
	END AS customer_level
FROM payment GROUP BY customer_id;

-- CASE (SWITCH)
SELECT name,
	CASE name
		WHEN 'Action' THEN '액션'
		WHEN 'Animation' THEN '애니메이션'
		WHEN 'Children' THEN '어린이'
		WHEN 'Classics' THEN '고전'
		ELSE '기타'
	END AS name_kor
FROM category GROUP BY name;


-- CASE 사용시 주의 사항 (조건이 겹칠경우, 가장 상위 조건 값 반환)
SELECT customer_id, SUM(amount) AS amount,
	CASE
		WHEN SUM(amount) >= 80 THEN 'SILVER'
		WHEN SUM(amount) >= 100 THEN 'GOLD'
		WHEN SUM(amount) >= 120 THEN 'VIP'
		WHEN SUM(amount) >= 150 THEN 'VVIP'
		ELSE 'BRONZE'
	END AS customer_level
FROM payment GROUP BY customer_id;

-- NULL 처리 주의
SELECT
	address_id, 
	address2, 
	CASE
		WHEN address2 = null THEN 'A'
		WHEN address2 is null then 'B'
		WHEN null THEN 'C'	
	END AS aa
FROM address
WHERE address_id <= 10;


-- CASE 구무은 새로운 열을 만들 때 활용 가능 (행렬치환)
SELECT
	SUM(CASE WHEN category_id = 1 THEN 1 ELSE 0 END) AS 'Action',
	SUM(CASE WHEN category_id = 2 THEN 1 ELSE 0 END) AS 'Animation',
	SUM(CASE WHEN category_id = 3 THEN 1 ELSE 0 END) AS 'Children',
	SUM(CASE WHEN category_id = 4 THEN 1 ELSE 0 END) AS 'Classics',
	SUM(CASE WHEN category_id = 5 THEN 1 ELSE 0 END) AS 'Comedy',
	SUM(CASE WHEN category_id >= 6 THEN 1 ELSE 0 END) AS 'Etc'
FROM film_category;

-- WHERE 구문에 CASE 사용
SET @a := 'Action';
SELECT
	*
FROM film_category
WHERE category_id =  (CASE WHEN @a = 'Action' THEN 1
		WHEN @a = 'Animation' THEN 2
        ELSE 3
	END);

