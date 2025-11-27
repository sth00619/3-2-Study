-- 절댓값
SELECT ABS(-10.0), ABS(0.0), ABS(10.0);

SELECT 
	a.amount - b.amount AS amount, ABS(a.amount - b.amount) AS abs_amount
FROM payment AS a
	INNER JOIN payment AS b ON a.payment_id = b.payment_id-1;
  
-- 양수 또는 움수 판단
SELECT SIGN(-256), SIGN(0), SIGN(256);

SELECT 
	a.amount - b.amount AS amount, SIGN(a.amount - b.amount) AS SIGN_amount
FROM payment AS a
	INNER JOIN payment AS b ON a.payment_id = b.payment_id-1;

-- 천장값
SELECT CEILING(1.4), CEILING(-1.4), CEILING(0.0);

-- 바닥값
SELECT FLOOR(1.4), FLOOR(-1.4), FLOOR(0.0);

-- 소수부 반올림
SELECT ROUND(123.9994, 3), ROUND(123.9995, 3);

-- 정수부 반올림
SELECT ROUND(123.4545, -1), ROUND(123.4545, -2);

SELECT ROUND(647.57, -1);
SELECT ROUND(647.57, -2);
SELECT ROUND(647.57, -4);

-- LOG
SELECT LOG(10);
SELECT LOG(10, 5);

-- e의 n 제곱
SELECT EXP(1.0);

SELECT EXP(LOG(10)), LOG(EXP(10));

-- 거듭제곱
SELECT POWER(2,3), POWER(2,4), POWER(2, 10);

-- 제곱근
SELECT SQRT(2.00), SQRT(100.00), SQRT(84);

-- 난수
SELECT RAND(100), RAND(), RAND();

-- 삼각함수
SELECT COS(14.75), SIN(46.1756), TAN(PI()/2), TAN(.45);

SELECT 
	ATAN(45.87) AS atanCalc1,
	ATAN(-181.01) AS atanCalc2,
	ATAN(0) AS atanCalc3,
	ATAN(0.1472738) AS atanCalc4,
	ATAN(197.1099392) AS atanCalc5;

