-- ===============================================================================
-- 52주 최저가, 최고가, 가격 차이, 비율 검색(stock 테이블)
SELECT
	symbol,
	MIN(close)  AS w52_min,
	MAX(close) AS w52_max,
	MAX(close) - MIN(close) AS 'w52_diff_price($)',
	CAST((MAX(close) - MIN(close)) / MIN(close) * 100 AS DECIMAL(18,2)) AS 'w52_diff_ratio',
    (MAX(close) - MIN(close)) / MIN(close) * 100 AS 'w52_diff_ratio'
FROM stock
WHERE date >= DATE_ADD('2024-09-06', INTERVAL -52 week) 
	AND date <= '2024-09-06'
	AND symbol IN ('TSLA', 'A', 'MSFT', 'AMZN', 'NVDA')
GROUP BY symbol
ORDER BY w52_diff_ratio DESC;


-- 서브 쿼리를 재사용하여 쿼리 간결화
SELECT
	X.symbol,
	w52_min,
	w52_max,
	w52_max - w52_min AS w52_diff_price,
	(w52_max - w52_min) / w52_min * 100 AS 'w52_diff_ratio'
FROM (
	SELECT
		symbol,
		MIN(close) AS w52_min,
		MAX(close) AS w52_max
	FROM stock
	WHERE date >= DATE_ADD('2024-09-06', INTERVAL -52 week) 
		AND date <= '2024-09-06'
        AND symbol IN ('TSLA', 'A', 'MSFT', 'AMZN', 'NVDA')
	GROUP BY symbol
) AS X
ORDER BY w52_diff_ratio DESC;

-- ===============================================================================
-- 최저가 기록시 가장 늦은 날짜 구하기
CREATE TEMPORARY TABLE IF NOT EXISTS temp_min AS
SELECT
	MAX(a.date) AS date,
	a.symbol,
	a.close -- #temp_min
FROM(
	SELECT 
		date,
		symbol,
		close
	FROM stock 
	WHERE date >= DATE_ADD('2024-09-06', INTERVAL -52 week) 
		AND date <= '2024-09-06'
	) AS a
	INNER JOIN
	(
	SELECT
		symbol,
		MIN(close) AS w52_min
	FROM stock
	WHERE date >= DATE_ADD('2024-09-06', INTERVAL -52 week) 
		AND date <= '2024-09-06'
        AND symbol IN ('TSLA', 'A', 'MSFT', 'AMZN', 'NVDA')
	GROUP BY symbol
	) AS b on a.symbol = b.symbol AND a.close = b.w52_min
GROUP BY a.symbol, a.close;

-- 최고가 기록시 가장 늦은 날짜 구하기
CREATE TEMPORARY TABLE IF NOT EXISTS temp_max AS
SELECT
	MAX(a.date) AS date,
	a.symbol,
	a.close
FROM(
	SELECT 
		date,
		symbol,
		close
	FROM  stock 
	WHERE date >= DATE_ADD('2024-09-06', INTERVAL -52 week) 
		AND date <= '2024-09-06'
	) AS a
	INNER JOIN
	(
	SELECT
		symbol,
		MAX(close) AS w52_max
	FROM stock
	WHERE date >= DATE_ADD('2024-09-06', INTERVAL -52 week) 
		AND date <= '2024-09-06'
        AND symbol IN ('TSLA', 'A', 'MSFT', 'AMZN', 'NVDA')
	GROUP BY symbol
	) AS b on a.symbol = b.symbol AND a.close = b.w52_max
GROUP BY a.symbol, a.close;


-- 최근날짜가 최저가 대비 상승인지 확인
SELECT
	b.symbol,
	CASE WHEN b.date >= a.date THEN 'Y' ELSE 'N' END as increase_YN
FROM temp_min AS a
	INNER JOIN temp_max AS b on a.symbol = b.symbol;


-- 최근날짜가 최저가 대비 상승한 종목들 최종 검색
SELECT
	x.symbol,
	x.w52_max,
	x.w52_max,
	x.w52_diff_price,
	x.w52_diff_ratio,
	y.increase_YN
FROM (
	SELECT
		symbol,
		MIN(close) AS w52_min,
		MAX(close) AS w52_max,
		MAX(close) - MIN(close) AS w52_diff_price,
		(MAX(close) - MIN(close)) / MIN(close) * 100 AS w52_diff_ratio
	FROM  stock
	WHERE date >= DATE_ADD('2024-09-06', INTERVAL -52 week) 
		AND date <= '2024-09-06'
        AND symbol IN ('TSLA', 'A', 'MSFT', 'AMZN', 'NVDA')
	GROUP BY symbol
	) AS x
	INNER JOIN (
		SELECT
			b.symbol,
			CASE WHEN b.date >= a.date THEN 'Y' ELSE 'N' END as increase_YN
		FROM temp_min AS a
			INNER JOIN temp_max AS b on a.symbol = b.symbol
        ) AS Y ON x.symbol = y.symbol
ORDER BY w52_diff_ratio DESC;

DROP TEMPORARY TABLE temp_min;
DROP TEMPORARY TABLE temp_max;

-- ===============================================================================
-- 1일간의 시초가와 종가를 비교한 정보 조회 (하루 동안 상승 하락 종목 분석)
SELECT
	date,
	symbol,
	open,
	close,
	open - close AS 'diff_price($)',
	(close - open) / open * 100 AS 'diff_ratio(%)',
	'' AS '---',
	low,
	high,
	high - low AS 'diff_high_price($)',
	(high - low) / low * 100 AS 'diff_high_ratio(%)'
FROM stock
WHERE date = '2024-09-06';

-- 10% 이상 가격이 오른 종목 조회
SELECT
	date,
	symbol,
	open,
	close,
	open - close AS 'diff_price($)',
	(close - open) / open * 100 AS 'diff_ratio(%)',
	'' AS '---',
	low,
	high,
	high - low AS 'diff_high_price($)',
	(high - low) / low * 100 AS 'diff_high_ratio(%)'
FROM stock
WHERE date = '2024-09-06'
	AND (close - open) / open * 100 >= 10
ORDER BY (close - open) / open * 100 DESC;


-- ===============================================================================
-- SELF JOIN으로 전일 대비 증감과 증감률 조회
SELECT
	a.symbol,
	a.date AS a_date,
	a.close AS a_close,
	'' AS '---',
	b.date AS b_date,
	b.close AS b_close,
	'' AS '---',
	b.close - a.close AS 'diff_price($)',
	(b.close - a.close) / b.close * 100 AS 'diff_ratio(%)'
FROM stock AS A
	INNER JOIN stock AS B ON a.symbol = b.symbol AND a.date = date_add(b.date, INTERVAL -1 DAY)
WHERE b.date = '2024-09-06'
	AND b.symbol IN ('TSLA', 'A', 'MSFT', 'AMZN', 'NVDA');

-- ===============================================================================
-- A ~ B 날짜 동안 주가가 n% 이상 오른 종목 중 특히 연속으로 오른 종목
-- 1.특정 기간 동안 종목별 등락을 저장하는 테이블 생성
CREATE TEMPORARY TABLE temp1
SELECT
	a.symbol,
	a.close AS a_close,
	b.close AS b_close,
	b.close - a.close AS close_diff,
	(b.close - a.close) / a.close * 100 AS ratio_diff
FROM (SELECT symbol, close FROM stock WHERE date = '2021-02-17' ) AS a
	INNER JOIN (SELECT symbol, close FROM stock WHERE date = '2021-02-24') AS b ON a.symbol = b.symbol;

SELECT * FROM temp1;

-- 2.10% 상승한 종목들의 정보를 저장하는 테이블 생성
CREATE TEMPORARY TABLE temp2
SELECT
	ROW_NUMBER() OVER (PARTITION BY a.symbol ORDER BY date ASC) AS num,
	a.symbol,
	b.date,
	b.close
FROM temp1 AS a
	INNER JOIN stock AS b ON a.symbol = b.symbol
WHERE a.ratio_diff >= 10
	AND b.date >= '2021-02-17'
	AND b.date <= '2021-02-24';

CREATE TEMPORARY TABLE temp2_1
SELECT
	ROW_NUMBER() OVER (PARTITION BY a.symbol ORDER BY date ASC) AS num,
	a.symbol,
	b.date,
	b.close
FROM temp1 AS a
	INNER JOIN stock AS b ON a.symbol = b.symbol
WHERE a.ratio_diff >= 10
	AND b.date >= '2021-02-17'
	AND b.date <= '2021-02-24';

SELECT * FROM temp2;

-- 3.symbol 열을 기준으로 전일 데이터 전일 대비 상승한 종목 데이터를 저장하는 테이블 생성
CREATE TEMPORARY TABLE temp3
SELECT
	b.symbol,
	a.date AS a_date,
	a.close AS a_close,
	b.date AS b_date,
	b.close AS b_close,
	b.close - a.close AS close_diff,
	((b.close - a.close) / a.close) * 100 AS ratio_diff
FROM temp2 AS a
	INNER JOIN temp2_1 AS b ON a.symbol = b.symbol AND a.num = b.num - 1
ORDER BY b.symbol, b.date;

SELECT * FROM temp3;

-- 4.주가가 한 번도 하락하지 않은 데이터를 저장하는 테이블 생성
CREATE TEMPORARY TABLE temp3_1
SELECT symbol FROM temp3 WHERE ratio_diff < 0 GROUP BY symbol;

CREATE TEMPORARY TABLE temp4
SELECT
	symbol,
	a_date,
	round(a_close, 2) AS a_close,
	b_date,
	round(b_close, 2) AS b_close,
	round(close_diff,2) AS close_diff,
	round(ratio_diff, 2) AS ratio_diff
FROM temp3
WHERE symbol NOT IN (SELECT symbol FROM temp3_1);

SELECT * FROM temp4;

-- nasdaq_company 테이블과 임시 테이블을 조인해 최종 정보 출력
SELECT
	a.symbol,
	d.company_name,
	d.industry,
	ROUND(a.a_close, 2) AS a_close,
	ROUND(a.b_close, 2) AS b_close,
	ROUND(a.close_diff, 2) AS diff_price,
	ROUND(a.ratio_diff,2) AS diff_ratio
FROM temp1 AS a
	INNER JOIN (SELECT symbol FROM temp2 GROUP BY symbol) AS b ON a.symbol = b.symbol
	INNER JOIN (SELECT symbol FROM temp4 GROUP BY symbol) AS c ON a.symbol = c.symbol
	INNER JOIN nasdaq_company AS d ON a.symbol = d.symbol
ORDER BY ratio_diff DESC;

-- 임시 테이블 삭제
DROP TEMPORARY TABLE temp1;
DROP TEMPORARY TABLE temp2;
DROP TEMPORARY TABLE temp2_1;
DROP TEMPORARY TABLE temp3;
DROP TEMPORARY TABLE temp3_1;
DROP TEMPORARY TABLE temp4;


-- ===============================================================================
-- 하락 후 회복한 종목 분석
-- 1.기준 날짜 생성
CREATE TEMPORARY TABLE temp1
SELECT
	symbol,
	AVG(close) AS close	
FROM  stock
WHERE date >= '2021-05-31' AND date <'2021-06-04'
GROUP BY symbol;

SELECT * FROM temp1;

-- 2. 1번과 비교할 첫 번째 구간 데이터 저장
CREATE TEMPORARY TABLE temp2
SELECT
	symbol,
	avg(close) AS close
FROM  stock
WHERE date >= '2021-06-28' AND date <'2021-07-02'
GROUP BY symbol;

SELECT * FROM temp2;


-- 3. 1번과 비교할 두 번째 구간 데이터 저장
CREATE TEMPORARY TABLE temp3
SELECT
	symbol,
	avg(close) AS close
FROM  stock
WHERE date >= '2021-07-05' AND date <'2021-07-09'
GROUP BY symbol;

SELECT * FROM temp3;


-- 4.임시 테이블을 결합한 기초 데이터 생성
CREATE TEMPORARY TABLE result1
SELECT
	a.symbol,
	a.close AS a_close,
	b.close AS b_close,
	(b.close - a.close) / a.close * 100 AS b_a_ratio,
	c.close AS c_close,
	(c.close - a.close) / a.close * 100 AS c_a_ratio,
	(c.close - b.close) / b.close * 100 AS c_b_ratio
FROM temp1 AS a
	INNER JOIN temp2 AS b ON a.symbol = b.symbol
	INNER JOIN temp3 AS c ON b.symbol = c.symbol;

SELECT * FROM result1;

-- 5. 조건에 맞는 데이터 검색
-- 20% 이상 하락한 종목 중에 temp1의 평균가 대비 temp3의 회복 가격이 -20% ~ -10%인 종목을 검색
SELECT
	b.symbol,
	b.company_name,
	b.sector,
	b.industry,
	round(a.a_close, 2) AS a_close,
	round(a.b_close, 2) AS b_close,
	round(a.c_close,2) AS c_close,
	round(a.b_a_ratio, 2) AS b_a_ratio,
	round(a.c_a_ratio, 2) AS c_a_ratio,
	round(a.c_b_ratio, 2) AS c_b_ratio
FROM result1 AS a
	INNER JOIN nasdaq_company AS b ON a.symbol = b.symbol
WHERE a.b_a_ratio <= -20
	AND a.c_a_ratio >= -20
	AND a.c_a_ratio <= -10
	AND b.is_delete is null
ORDER BY b_a_ratio, c_a_ratio;

-- 6. 임시로 만든 테이블 삭제
DROP TEMPORARY TABLE temp1;
DROP TEMPORARY TABLE temp2;
DROP TEMPORARY TABLE temp3;
DROP TEMPORARY TABLE result1;


-- ===============================================================================
-- 이동 평균선 구하기
/*
현재 날짜로부터 5일 이동 평균값과 20일 이동 평균값 검색 한다.
데이터 조회는 되지만 데이터에 오류가 있다.
5일간의 평균과 20일간의 평균을 계산하는데 단순하게 기준일로부터 5일 전, 20일 전을 계산하면 
거래되지 않는 날짜가 계산에 포함되어 데이터 오차가 발생할 수 있다.
*/

SELECT
	a.date,
	a.symbol,
	a.close,
	'' AS '---',
	MIN(b.date) AS day5_start,
	MAX(b.date) AS day5_end,
	AVG(b.close) AS day5_close,
	'' AS '---',
	MIN(c.date) AS day20_start,
	MAX(c.date) AS day20_end,
	AVG(c.close) AS day20_close
FROM stock AS a
	LEFT OUTER JOIN stock AS b ON a.symbol = b.symbol AND a.date <= date_add(b.date, INTERVAL 5 DAY) AND a.date >= b.date
	LEFT OUTER JOIN stock AS c ON a.symbol = c.symbol AND a.date <= date_add(c.date, INTERVAL 20 DAY ) AND a.date >= c.date
WHERE a.symbol = 'MSFT'
	AND a.date >= '2023-06-28' 
GROUP BY a.date, a.symbol, a.close
ORDER BY a.date;


-- 일별 순위를 부여한 다음 평균 검색
-- CTE 테이블 내에서 심볼을 다른걸로 넣어서도 한번 해볼것.
-- CTE 사용시 CTE 내부만 수정하고 외부는 그대로 사용할 수 있다.
WITH cte_avg AS (
	SELECT
		ROW_NUMBER() OVER(PARTITION BY symbol ORDER BY date ASC) AS num,
		DATE_FORMAT(Date, '%Y-%m-%d')  AS date,
		symbol,
		close
	FROM  stock
	WHERE symbol = 'MSFT'
		AND date >= '2023-06-28' 
	GROUP BY date, symbol, close
)
SELECT
	a.date,
	a.symbol,
	a.close,
	'' AS '---',
	MIN(b.date) AS day5_start,
	MAX(b.date) AS day5_end,
	AVG(b.close) AS day5_close,
	'' AS '---',
	MIN(c.date) AS day20_start,
	MAX(c.date) AS day20_end,
	AVG(c.close) AS day20_close
FROM cte_avg AS a
	LEFT OUTER JOIN cte_avg AS b ON a.symbol = b.symbol AND a.num <= (b.num + 5) AND a.num >= b.num
	LEFT OUTER JOIN cte_avg AS c ON a.symbol = c.symbol AND a.num <= (c.num + 20) AND a.num >= c.num
GROUP BY a.date, a.symbol, a.close
ORDER BY a.date;