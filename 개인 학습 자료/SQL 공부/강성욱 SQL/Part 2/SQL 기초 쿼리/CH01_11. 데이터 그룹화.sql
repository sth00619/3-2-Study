SELECT * FROM film;

SELECT special_features FROM film GROUP BY special_features;
SELECT rating FROM film GROUP BY rating;

SELECT special_features, rating FROM film GROUP BY special_features, rating ORDER BY special_features, rating ;
SELECT rating, special_features FROM film GROUP BY rating, special_features ORDER BY rating, special_features;

-- COUNT 함수로 그룹내 데이터 갯수 확인
SELECT special_features, COUNT(*) AS cnt FROM film GROUP BY special_features;

SELECT special_features, rating, COUNT(*) AS cnt 
FROM film
GROUP BY special_features, rating 
ORDER BY special_features, rating, cnt DESC;


-- GROUP BY에 사용된 컬럼이 SELECT 구문에 없어 오류 발생
SELECT special_features, rating, COUNT(*) AS cnt FROM film GROUP BY rating;

-- HAVING으로 그룹화된 데이터 필터하기
SELECT special_features, rating
FROM film
GROUP BY special_features, rating
HAVING rating = 'G';

-- special_features 열에서 데이터 개수가 50보다 큰 것만 필터링
SELECT special_features, COUNT(*) AS cnt 
FROM film
GROUP BY special_features
HAVING cnt > 50;

-- 그룹화 하지 않은 컬럼을 HAVING에 사용할 경우 오류 발생
SELECT special_features, COUNT(*) AS cnt 
FROM film
GROUP BY special_features
HAVING rating = 'G';


-- DISTINCT문으로 중복 제거
SELECT DISTINCT special_features FROM film;
SELECT DISTINCT special_features, rating FROM film;

-- DISTINCT문에 집계 함수를 사용한 오류
SELECT DISTINCT special_features, rating, COUNT(*) AS cnt FROM film;