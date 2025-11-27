--  대소문자 변경
select 'FastCampus MySQL', LOWER('FastCampus MySQL'), UPPER('FastCampus MySQL ');
SELECT name, LOWER(name), UPPER(name) FROM category;

-- 왼쪽 공백 제거
SELECT '     I Love FastCampus', LTRIM('     I Love FastCampus');
-- 오른쪽 공백 제거
SELECT 'I Love FastCampus     ', RTRIM('I Love FastCampus     ');
-- 양쪽 공백 제거
SELECT '     I Love FastCampus     ', TRIM('     I Love FastCampus     ');


-- 끝에 있는 특정 문자 삭제
SELECT TRIM(LEADING '#' FROM '# I Love FastCampus #');
SELECT TRIM(TRAILING '#' FROM '# I Love FastCampus #');
SELECT TRIM(BOTH '#' FROM '# I Love FastCampus #');

-- 문자열 크기 반환 (한글 3바이트)
SELECT LENGTH('FastCampus MySQL'), LENGTH('패스트캠퍼스 마이에스큐엘');

SELECT LENGTH('A'), LENGTH('강'), LENGTH('漢'), LENGTH('◁'), LENGTH(' ');

-- 문자열 개수 반환
SELECT CHAR_LENGTH('FastCampus MySQL'), CHAR_LENGTH('패스트캠퍼스 마이에스큐엘');

-- 특정 문자까지의 길이 반환
SELECT 'I Love!! FastCampus', POSITION('!' IN 'I Love! FastCampus'); 
SELECT 'I Love!! FastCampus', POSITION('#' IN 'I Love! FastCampus'); 

SELECT email, POSITION('@' IN email) FROM customer;

-- 왼쪽, 오른쪽 지정 길이만큼 문자열 반환
SELECT 'I Love! FastCampus', LEFT('I Love! FastCampus', 3), RIGHT('I Love! FastCampus', 3);
SELECT email, LEFT(email, 3), RIGHT(email, 3) FROM customer;

-- 지정 범위 만큼 문자열 반환
SELECT 'I Love! FastCampus', SUBSTRING('I Love! FastCampus', 9, 4);
SELECT email, SUBSTRING(email, 9, 4) FROM customer;

SELECT email, SUBSTRING(email, 1, POSITION('@' IN email) -1) FROM customer;

-- 특정 문자를 다른 문자로 변경
SELECT 'I Love! FastCampus', REPLACE('I Love! FastCampus', 'Love', 'Like');
SELECT email, REPLACE(email, '@', '#') FROM customer;

-- 특정 문자 반복
SELECT REPEAT('A', 100);

-- REPLACE, REPEAT 조합
SELECT 
	first_name, REPLACE(first_name, 'K', REPEAT('#', 10))
FROM customer WHERE first_name LIKE '%K%';


-- 공백 문자 생성
SELECT CONCAT('I Love', SPACE(30), 'FastCampus');
SELECT CONCAT(first_name, SPACE(30), last_name) FROM customer;

-- 문자열 역순 변환
SELECT 'I Love! FastCampus', REVERSE('I Love! FastCampus');


-- REVERSE 와 다른 함수 조합으로, 이메일 도메인 구하기
SELECT 
	email, SUBSTRING(email, POSITION('@' IN (email)) + 1, POSITION('@' IN REVERSE(email)))
FROM customer;


-- REVERSE 와 다른 함수 조합으로, IP 대역 구하기
WITH ip_list (ip)
AS (
SELECT '192.168.0.1' UNION ALL
SELECT '10.6.100.99' UNION ALL
SELECT '8.8.8.8' UNION ALL
SELECT '192.200.212.113'
)
SELECT ip, SUBSTRING(ip, 1, CHAR_LENGTH(ip) - POSITION('.' IN REVERSE(ip)))
FROM ip_list;

-- 문자열을 비교
SELECT STRCMP('I Love! FastCampus', 'I Love! FastCampus');
SELECT STRCMP('I Love! FastCampus', 'I Like! FastCampus');
