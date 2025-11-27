-- 테이블 생성
DROP TABLE IF EXISTS dim_country;
create table dim_country (
country_id int,
country_name varchar(50)
);

INSERT dim_country
SELECT
 country_id,
 country as country_name
FROM country;


DROP TABLE IF EXISTS dim_city;
create table dim_city(
city_id int,
city_name varchar(50)
);

INSERT dim_city
SELECT
 city_id,
 city as city_name
FROM city;


DROP TABLE IF EXISTS dim_store;
create table dim_store (
store_id int,
store_name varchar(50)
);

INSERT dim_store
SELECT
	store_id,
   CONCAT(CONVERT(store_id, CHAR), ' store name') AS store_name 
FROM store;


DROP TABLE IF EXISTS dim_film;
create table dim_film (
film_id int,
film_title varchar(128),
release_year int
);

INSERT dim_film
SELECT
	film_id,
    title as film_title,
    release_year
FROM film;

DROP TABLE IF EXISTS dim_film_category;
create table dim_film_category(
category_id int,
category_name varchar(25)
);

INSERT dim_film_category
SELECT
 category_id,
 name as category_name
FROM category;


DROP TABLE IF EXISTS dim_language;
create table dim_language(
language_id int,
language_name varchar(20)
);

INSERT dim_language
SELECT
	language_id,
    name as language_name
FROM language;


DROP TABLE IF EXISTS fact_payment;
create table fact_payment (
date_key int,
customer_id int,
address_id int,
city_id int,
country_id int,
payment_id int,
amount decimal(5,2),
store_id int,
rental_id int,
film_id int,
film_category_id int,
film_language_id int
);

-- fact_customer 테이블 적재
INSERT fact_payment
SELECT 
	DATE_FORMAT(STR_TO_DATE(e.payment_date, '%Y-%m-%d %H:%i:%s'), '%Y%m%d') AS date_key, 
    a.customer_id,
    a.address_id,
    c.city_id,
    d.country_id,
    e.payment_id,
    e.amount,
    g.store_id,
    f.rental_id,
    g.film_id,
    i.category_id,
    h.language_id
    
FROM customer AS a
	INNER JOIN address AS b ON a.address_id = b.address_id
    INNER JOIN city AS c ON b.city_id = c.city_id
    INNER JOIN country AS d ON c.country_id = d.country_id
	INNER JOIN payment AS e ON a.customer_id = e.customer_id
    INNER JOIN rental AS f ON e.rental_id = f.rental_id
    INNER JOIN inventory AS g ON f.inventory_id = g.inventory_id
    INNER JOIN film AS h ON g.film_id = h.film_id 
    INNER JOIN film_category AS i ON g.film_id = i.film_id
;


SELECT * FROM fact_payment;

