-- K를 포함하고 있는 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP 'K';
-- 글자수가 1개 이상인 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP '.';

-- 5글자 이상 데이터 조회  
SELECT * FROM customer WHERE first_name REGEXP '.....'; 
SELECT * FROM customer WHERE first_name REGEXP '..RI.'; 

-- 5글자 이상이면서, 마지막 글자가 I로 끝나는 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP '...RI$'; 

-- 해당 문자열이 포함된 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP '[XYZ]';
SELECT * FROM customer WHERE first_name REGEXP 'X|Y|Z';

SELECT * FROM customer WHERE first_name REGEXP '[ALM]D';

-- 해당 문자열이 포함되지 않은 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP '[^MARY]';
SELECT * FROM customer WHERE first_name REGEXP '^[^A-U]';

-- 0회 이상 등장하는 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP 'A*';

-- 1회 이상 등장하는 문자열 검색
SELECT * FROM customer WHERE first_name LIKE '%N%';
SELECT * FROM customer WHERE first_name REGEXP 'N+';

SELECT * FROM customer WHERE first_name LIKE '%S%' OR first_name LIKE '%T%' OR first_name LIKE '%U%';

-- S부터 U까지 글자가 1회 이상 반복된 문자 열 검색
SELECT * FROM customer WHERE first_name REGEXP '[S-U]+';


-- 알파벳이 포함된 데이터 검색
SELECT * FROM film WHERE rating REGEXP '[A-z]+';

-- 숫자가 포함된 문자 검색
SELECT * FROM film WHERE rating REGEXP '[0-9]+';

-- N번 반복하는 문자열 검색
SELECT * FROM customer WHERE first_name LIKE '%LL%';
SELECT * FROM customer WHERE first_name REGEXP 'L{2}';

-- M이상, N 이하 반복하는 문자열 검색
SELECT * FROM customer WHERE first_name LIKE '%LL%' OR first_name LIKE '%LLL%';
SELECT * FROM customer WHERE first_name REGEXP 'N{2,3}';
SELECT * FROM customer WHERE first_name REGEXP 'A{2,3}';
SELECT * FROM customer WHERE first_name REGEXP 'A{1,2}';

-- 해당 글자로 시작하는 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP '^MA';
SELECT * FROM customer WHERE first_name REGEXP '^KE';
SELECT * FROM customer WHERE first_name REGEXP '^[O-R]';

-- 첫 글자가 A 또는 M으로 시작하는 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP '^[AM]';

-- 해당 글자로 끝나는 문자열 검색
SELECT * FROM customer WHERE first_name REGEXP 'KE$';
SELECT * FROM customer WHERE first_name REGEXP 'NE$';

-- 해당 글자로 끝나는 문자열 검색 (OR 기능)
SELECT * FROM customer WHERE first_name REGEXP 'KE$|ME$';


-- K로 시작하거나 N으로 끝나는 데이터를 조회
SELECT * FROM customer WHERE first_name REGEXP 'X|Y|Z';
SELECT * FROM customer WHERE first_name REGEXP '^K|N$';

-- K와 함께 L과 N 사이의 글자를 포함한 데이터를 조회
SELECT * FROM customer WHERE first_name REGEXP 'K[L-N]';

-- K와 함께 L과 N 사이의 글자를 포함하지 않는 데이터를 조회
SELECT * FROM customer WHERE first_name REGEXP 'K[^L-N]';

-- S로 시작하는 문자열 데이터 중에 A 뒤에 L과 N 사이의 글자가 있는 데이터를 조회
SELECT * FROM customer WHERE first_name LIKE 'S%' AND first_name REGEXP 'A[L-N]';