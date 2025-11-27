-- 월별 요일 매출
SELECT
	a.month_of_year,
	a.day,
    a.day_of_week,
    sum(b.amount) as amount
FROM dim_date AS a
	LEFT OUTER JOIN fact_payment AS b ON a.date_key = b.date_key
GROUP BY a.month_of_year, a.day, a.day_of_week
ORDER BY a.day_of_week, a.month_of_year;


-- 월별 요일 매출 피벗
SELECT
	a.month_of_year,
	SUM(CASE WHEN a.day_of_week = 1 THEN amount ELSE 0 END) AS 'Sunday',
    SUM(CASE WHEN a.day_of_week = 2 THEN amount ELSE 0 END) AS 'Monday',
    SUM(CASE WHEN a.day_of_week = 3 THEN amount ELSE 0 END) AS 'Tuesday',
    SUM(CASE WHEN a.day_of_week = 4 THEN amount ELSE 0 END) AS 'Wednesday',
    SUM(CASE WHEN a.day_of_week = 5 THEN amount ELSE 0 END) AS 'Thursday',
    SUM(CASE WHEN a.day_of_week = 6 THEN amount ELSE 0 END) AS 'Friday',
    SUM(CASE WHEN a.day_of_week = 7 THEN amount ELSE 0 END) AS 'Saturday'
FROM dim_date AS a
	LEFT OUTER JOIN fact_payment AS b ON a.date_key = b.date_key
GROUP BY a.month_of_year
ORDER BY a.month_of_year;


-- WoW 비교
SELECT * FROM dim_date WHERE year = 2005 AND  week_of_year in (21,22);

SELECT
	a.day_of_week, 
	a.day,
    a.amount as amount_21,
    b.amount as amount_22,
    b.amount - a.amount as profit_wow,
    IFNULL(b.amount, 0) - IFNULL(a.amount, 0) as profit_wow
FROM (
	SELECT
		a.date_key,
		a.day_of_week,
		a.day,
		sum(b.amount) as amount
	FROM dim_date AS a
		LEFT OUTER JOIN fact_payment AS b ON a.date_key = b.date_key
	WHERE a.year = 2005 AND a.week_of_year = 21
	GROUP BY a.date_key, a.day_of_week, a.day
	) as A
INNER JOIN (
	SELECT
		a.date_key,
		a.day_of_week,
		a.day,
		sum(b.amount) as amount
	FROM dim_date AS a
		LEFT OUTER JOIN fact_payment AS b ON a.date_key = b.date_key
	WHERE a.year = 2005 AND a.week_of_year = 22
	GROUP BY a.date_key, a.day_of_week, a.day
    ) AS B ON A.day_of_week = b.day_of_week
    

-- DoD 비교
-- 기존 문제점
SELECT
	date_key,
    SUM(amount) AS amount
FROM (
	SELECT
		DATE_FORMAT(STR_TO_DATE(payment_date, '%Y-%m-%d %H:%i:%s'), '%Y-%m-%d') AS date_key, 
		amount
	FROM payment
	) AS a
GROUP BY date_key
ORDER BY date_key

-- 전일대비 매출 증감
WITH cte_payment 
AS (
SELECT
	a.date_key,
    a.date,
    a.previous_day,
    sum(b.amount) AS amount
FROM dim_date AS a
	LEFT OUTER JOIN fact_payment AS b on a.date_key = b.date_key
WHERE a.date_key >= 20050501 AND a.date_key < 20050701
GROUP BY a.date_key,  a.date, a.previous_day
)

SELECT
	b.date,
    a.amount AS priviois_amount,
    b.amount AS amount,
    b.amount - a.amount as profit_amount,
    IFNULL(b.amount, 0) - IFNULL(a.amount, 0) as profit_amount
FROM cte_payment AS a
	INNER JOIN cte_payment AS b on a.date = b.previous_day


-- 매출이 높은 영화 장르
SELECT
	a.category_name,
    sum(b.amount) as amount
FROM dim_film_category AS a
	LEFT OUTER JOIN fact_payment AS b ON a.category_id = b.film_category_id
GROUP BY a.category_name
ORDER BY sum(b.amount) DESC 


 -- 매출이 높은 영화 제목
SELECT
	b.film_title,
    sum(a.amount) as amount
FROM fact_payment AS a
	INNER JOIN dim_film AS b on a.film_id = b.film_id
 GROUP BY b.film_title
 ORDER BY sum(a.amount) DESC
 
 -- 장르 추가
 SELECT
	b.film_title,
    c.category_name,
    sum(a.amount) as amount
FROM fact_payment AS a
	INNER JOIN dim_film AS b on a.film_id = b.film_id
    INNER JOIN dim_film_category AS c ON a.film_category_id = c.category_id
 GROUP BY b.film_title, c.category_name
 ORDER BY sum(a.amount) DESC
 
 
-- 주차별 영화 장르 매출 
SELECT
	b.month_of_year,
    b.week_of_year,
    c.category_name,
	sum(a.amount) as amount
FROM fact_payment AS a
	RIGHT OUTER JOIN dim_date AS b on a.date_key = b.date_key
    RIGHT OUTER JOIN dim_film_category AS c ON a.film_category_id = c.category_id
WHERE b.year =2005 AND b.month_of_year = '06'
GROUP BY b.month_of_year, b.week_of_year, c.category_name
ORDER BY b.week_of_year ASC, sum(a.amount) DESC


-- 주차별 영화 장르 매출 (순위 매겨보기)
with cte_payment_category 
AS (
SELECT
	ROW_NUMBER() OVER(PARTITION BY b.week_of_year ORDER BY sum(a.amount) DESC) as num,
	b.month_of_year,
    b.week_of_year,
    c.category_name,
	sum(a.amount) as amount
FROM fact_payment AS a
	RIGHT OUTER JOIN dim_date AS b on a.date_key = b.date_key
    RIGHT OUTER JOIN dim_film_category AS c ON a.film_category_id = c.category_id

WHERE b.year =2005 AND b.month_of_year = '06'
GROUP BY b.month_of_year,
    b.week_of_year,
    c.category_name
)

SELECT
	a.num,
    a.category_name AS category_name_24, 
    a.amount AS amount_24,
    b.category_name AS category_name_25, 
    b.amount AS amount_25
FROM (SELECT * FROM cte_payment_category WHERE week_of_year = 24) AS a
	INNER JOIN (SELECT * FROM cte_payment_category WHERE week_of_year = 25) AS b on a.num = b.num
ORDER BY a.num

-- 국가 매출
SELECT
	b.country_name,
	sum(a.amount) as amount
FROM fact_payment AS a
	LEFT OUTER JOIN dim_country AS b ON a.country_id = b.country_id
GROUP BY b.country_name
ORDER BY sum(a.amount) DESC

-- 국가별 장르 매출
with cte_payment_country_category 
AS (
SELECT
	ROW_NUMBER() OVER(PARTITION BY b.country_name ORDER BY sum(a.amount) DESC) as num,
	b.country_name,
    c.category_name,
    sum(a.amount) as amount
FROM fact_payment AS a
	RIGHT OUTER JOIN dim_country AS b ON a.country_id = b.country_id
    RIGHT OUTER JOIN dim_film_category AS c ON a.film_category_id=  c.category_id
GROUP BY b.country_name, c.category_name
ORDER BY b.country_name, sum(a.amount) DESC
)

-- 국가별 매출 1위 장르
-- SELECT * FROM cte_payment_country_category WHERE num = 1 ORDER BY amount DESC;


-- 3개의 국가 장르 순위 비교 (위의 cte_payment_country_category와 같이 실행)
SELECT
	a.num,
    a.category_name AS 'India', 
    b.category_name AS 'China', 
    c.category_name AS 'United States'    
FROM (SELECT * FROM cte_payment_country_category WHERE country_name = 'India') AS a
	INNER JOIN (SELECT * FROM cte_payment_country_category WHERE country_name = 'China') AS b on a.num = b.num
    INNER JOIN (SELECT * FROM cte_payment_country_category WHERE country_name = 'United States') AS c on a.num = c.num
ORDER BY a.num




-- 미국에서 요일별 매출
SELECT
		x.num, 
		SUM(CASE WHEN day_of_week = 1 THEN amount ELSE 0 END) AS 'Sunday',
		SUM(CASE WHEN day_of_week = 2 THEN amount ELSE 0 END) AS 'Monday',
		SUM(CASE WHEN day_of_week = 3 THEN amount ELSE 0 END) AS 'Tuesday',
		SUM(CASE WHEN day_of_week = 4 THEN amount ELSE 0 END) AS 'Wednesday',
		SUM(CASE WHEN day_of_week = 5 THEN amount ELSE 0 END) AS 'Thursday',
		SUM(CASE WHEN day_of_week = 6 THEN amount ELSE 0 END) AS 'Friday',
		SUM(CASE WHEN day_of_week = 7 THEN amount ELSE 0 END) AS 'Saturday'
FROM (
	SELECT
		ROW_NUMBER() OVER(PARTITION BY d.day ORDER BY sum(a.amount) DESC) as num,
		d.day,
		d.day_of_week,
		c.category_name,
		sum(a.amount) as amount
	FROM fact_payment AS a
		RIGHT OUTER JOIN dim_country AS b ON a.country_id = b.country_id
		RIGHT OUTER JOIN dim_film_category AS c ON a.film_category_id=  c.category_id
		RIGHT OUTER JOIN dim_date AS d on a.date_key = d.date_key
	WHERE b.country_name = 'United States'
	GROUP BY d.day, d.day_of_week, c.category_name
	) as X
GROUP BY x.num
ORDER BY num


-- 미국에서 요일별 매출이 높은 영화 장르
WITH cte_us_day_catetory 
AS (
SELECT
	ROW_NUMBER() OVER(PARTITION BY d.day ORDER BY sum(a.amount) DESC) as num,
	d.day,
    d.day_of_week,
    c.category_name,
    sum(a.amount) as amount
FROM fact_payment AS a
	RIGHT OUTER JOIN dim_country AS b ON a.country_id = b.country_id
    RIGHT OUTER JOIN dim_film_category AS c ON a.film_category_id=  c.category_id
    RIGHT OUTER JOIN dim_date AS d on a.date_key = d.date_key
WHERE b.country_name = 'United States'
GROUP BY d.day, d.day_of_week, c.category_name
-- ORDER BY d.day, sum(a.amount) DESC
)

SELECT
	a.num,
    a.category_name AS 'Sunday',
    b.category_name AS 'Monday',
    c.category_name AS 'Tuesday',
    d.category_name AS 'Wednesday',
    e.category_name AS 'Thursday',
    f.category_name AS 'Friday',
    g.category_name AS 'Saturday'
FROM (SELECT * FROM cte_us_day_catetory WHERE day = 'Sunday') AS a
	INNER JOIN (SELECT * FROM cte_us_day_catetory WHERE day = 'Monday') AS b ON a.num = b.num
    INNER JOIN (SELECT * FROM cte_us_day_catetory WHERE day = 'Tuesday') AS c ON a.num = c.num
    INNER JOIN (SELECT * FROM cte_us_day_catetory WHERE day = 'Wednesday') AS d ON a.num = d.num
    INNER JOIN (SELECT * FROM cte_us_day_catetory WHERE day = 'Thursday') AS e ON a.num = e.num
    INNER JOIN (SELECT * FROM cte_us_day_catetory WHERE day = 'Friday') AS f ON a.num = f.num
    INNER JOIN (SELECT * FROM cte_us_day_catetory WHERE day = 'Saturday') AS g ON a.num = g.num
    
SELECT
		x.num, 
		SUM(CASE WHEN day_of_week = 1 THEN amount ELSE 0 END) AS 'Sunday',
		SUM(CASE WHEN day_of_week = 2 THEN amount ELSE 0 END) AS 'Monday',
		SUM(CASE WHEN day_of_week = 3 THEN amount ELSE 0 END) AS 'Tuesday',
		SUM(CASE WHEN day_of_week = 4 THEN amount ELSE 0 END) AS 'Wednesday',
		SUM(CASE WHEN day_of_week = 5 THEN amount ELSE 0 END) AS 'Thursday',
		SUM(CASE WHEN day_of_week = 6 THEN amount ELSE 0 END) AS 'Friday',
		SUM(CASE WHEN day_of_week = 7 THEN amount ELSE 0 END) AS 'Saturday'
FROM (
	SELECT
		ROW_NUMBER() OVER(PARTITION BY d.day ORDER BY sum(a.amount) DESC) as num,
		d.day,
		d.day_of_week,
		c.category_name,
		sum(a.amount) as amount
	FROM fact_payment AS a
		RIGHT OUTER JOIN dim_country AS b ON a.country_id = b.country_id
		RIGHT OUTER JOIN dim_film_category AS c ON a.film_category_id=  c.category_id
		RIGHT OUTER JOIN dim_date AS d on a.date_key = d.date_key
	WHERE b.country_name = 'United States'
	GROUP BY d.day, d.day_of_week, c.category_name
	) as X
GROUP BY x.num
ORDER BY num


-- 미국 도시별로 매출 확인
SELECT
	c.city_name,
	sum(a.amount) as amount
FROM fact_payment AS a
	INNER JOIN dim_country AS b ON a.country_id = b.country_id
	INNER JOIN dim_city AS c ON a.city_id = c.city_id 
WHERE b.country_name = 'United States'
GROUP BY c.city_name
ORDER BY sum(a.amount) DESC

-- dim_city_state_country
DROP TABLE IF EXISTS dim_city_state_country;
create table dim_city_state_country(
country_id int,
city_id int,
country_name varchar(255),
city_name varchar(255),
state_name varchar(255)
);

INSERT dim_city_state_country
SELECT 
a.country_id,
b.city_id,
a.country AS country_name,
b.city AS city_name,
c.district AS state_name
FROM country AS a
	LEFT OUTER JOIN city AS b ON a.country_id = b.country_id
    LEFT OUTER JOIN address AS c ON b.city_id = c.city_id;

-- 미국의 state별 매출
SELECT
	b.state_name,
	sum(a.amount) as amount
FROM fact_payment AS a
	INNER JOIN dim_city_state_country AS b ON a.city_id = b.city_id 
WHERE b.country_name = 'United States'
GROUP BY b.state_name
ORDER BY sum(a.amount) DESC


-- 미국의 state별, 좋아하는 장르 매출
SELECT
	ROW_NUMBER() OVER(PARTITION BY b.state_name ORDER BY sum(a.amount) DESC) as num,
	b.state_name,
    c.category_name,
    sum(a.amount) as amount
FROM fact_payment AS a
	INNER JOIN dim_city_state_country AS b ON a.city_id = b.city_id 
    INNER JOIN dim_film_category AS c ON a.film_category_id = c.category_id   
WHERE b.country_name = 'United States'
GROUP BY b.state_name, c.category_name
ORDER BY b.state_name, sum(a.amount) DESC

-- 미국에서매출 높은 상위 3개 영화에 출연한 배우
SELECT
	ROW_NUMBER() OVER( ORDER BY sum(a.amount) DESC) as num,
	a.film_id,
	c.film_title,
	sum(a.amount) as amount
FROM fact_payment AS a	
	INNER JOIN dim_city_state_country AS b ON a.city_id = b.city_id 
	INNER JOIN dim_film AS c ON a.film_id = c.film_id
WHERE b.country_name = 'United States'
GROUP BY a.film_id, c.film_title



SELECT
	c.first_name,
    c.last_name,
    count(*) as cnt
FROM (
	SELECT
		ROW_NUMBER() OVER( ORDER BY sum(a.amount) DESC) as num,
		a.film_id,
        c.film_title,
		sum(a.amount) as amount
	FROM fact_payment AS a	
		INNER JOIN dim_city_state_country AS b ON a.city_id = b.city_id 
        INNER JOIN dim_film AS c ON a.film_id = c.film_id
	WHERE b.country_name = 'United States'
	GROUP BY a.film_id, c.film_title
	) AS a
	INNER JOIN film_actor AS b ON a.film_id = b.film_id
    INNER JOIN actor AS c ON b.actor_id = c.actor_id
WHERE a.num <= 3
GROUP BY c.first_name, c.last_name


-- 가장 많은 대여를 한 고객은 누구일까?
SELECT
	customer_id, 
    count(*) AS rental_cnt,
    sum(amount) as amount
FROM fact_payment
GROUP BY customer_id
ORDER BY sum(amount) DESC


SELECT
	a.customer_id,
    c.first_name, 
    c.last_name,
    count(*) as cnt
FROM fact_payment AS a
	INNER JOIN film_actor AS b ON a.film_id = b.film_id
    INNER JOIN actor AS c ON b.actor_id = c.actor_id
WHERE a.customer_id IN (526, 148, 144)
GROUP BY a.customer_id,
    c.first_name, 
    c.last_name
    
    
-- 평균 대여 기간 
select * from rental

SELECT 
	avg(datediff(return_date, rental_date)) AS rental_day
FROM rental

SELECT
	MIN(rental_day), MAX(rental_day)
FROM (
	SELECT 
		datediff(return_date, rental_date) AS rental_day
	FROM rental
    ) AS a


-- 미국에서 지역별로 좋아하는 배우 
SELECT
	b.state_name,
    d.first_name,
    d.last_name,
    count(*) as cnt
FROM fact_payment AS a
	INNER JOIN dim_city_state_country AS b ON a.city_id = b.city_id
    INNER JOIN film_actor AS c ON a.film_id = c.film_id
    INNER JOIN actor AS d ON c.actor_id = d.actor_id
WHERE b.country_name = 'United States'
GROUP BY b.state_name,
    d.first_name,
    d.last_name