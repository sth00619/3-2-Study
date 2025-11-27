-- 월별 매출 
SELECT * FROM fact_payment;
SELECT * FROM dim_date;

SELECT
	a.year,
    a.month, 
    sum(b.amount) as amount
FROM dim_date AS a
	LEFT OUTER JOIN fact_payment AS b ON a.date_key = b.date_key
WHERE a.date_key >= 20050101
	AND a.date_key < 20060101
GROUP BY a.year, a.month

-- Week 별 매출
SELECT
	a.year,
    a.month,
    a.week_of_year,
    sum(b.amount) as amount
FROM dim_date AS a
	LEFT OUTER JOIN fact_payment AS b ON a.date_key = b.date_key
WHERE a.date_key >= 20050501
	AND a.date_key < 20050901
GROUP BY a.year, a.month, a.week_of_year;

-- 요일 별 매출
SELECT
	a.day,
    a.day_of_week,
    sum(b.amount) as amount
FROM dim_date AS a
	LEFT OUTER JOIN fact_payment AS b ON a.date_key = b.date_key
GROUP BY a.day, a.day_of_week
ORDER BY a.day_of_week;
-- ORDER BY sum(b.amount) DESC;

