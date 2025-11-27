SELECT * FROM customer;
-- % 사용으로 특정 문자를 포함한 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'J%';
SELECT * FROM customer WHERE first_name LIKE 'JE%';
SELECT * FROM customer WHERE first_name LIKE 'JU%';

SELECT * FROM customer WHERE first_name LIKE '%R';
SELECT * FROM customer WHERE first_name LIKE '%ER';

SELECT * FROM customer WHERE first_name LIKE '%R%';
SELECT * FROM customer WHERE first_name LIKE '%RA%';

-- 특수 문자를 포함한 데이터 조회
WITH CTE (col_1) AS (
SELECT 'A%BC' UNION ALL
SELECT 'A_BC' UNION ALL
SELECT 'ABC'
)

 SELECT * FROM CTE;
-- SELECT * FROM CTE WHERE col_1 LIKE '%';
-- SELECT * FROM CTE WHERE col_1 LIKE '%#%%' ESCAPE '#';
-- SELECT * FROM CTE WHERE col_1 LIKE '%!%%' ESCAPE '!';


-- _로 길이가 정해진 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'K_';
SELECT * FROM customer WHERE first_name LIKE 'K__';
SELECT * FROM customer WHERE first_name LIKE '__A';
SELECT * FROM customer WHERE first_name LIKE 'A__A';
SELECT * FROM customer WHERE first_name LIKE 'M__IA';
SELECT * FROM customer WHERE first_name LIKE '___';
SELECT * FROM customer WHERE first_name LIKE '_____';


-- %와 _를 조합하여 데이터 조회
SELECT * FROM customer WHERE first_name LIKE 'K_R%';
SELECT * FROM customer WHERE first_name LIKE '__Z%';
SELECT * FROM customer WHERE first_name LIKE 'A%R_';