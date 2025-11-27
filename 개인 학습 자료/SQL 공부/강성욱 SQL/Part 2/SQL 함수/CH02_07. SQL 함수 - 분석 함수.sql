-- 앞,뒤 행 참조 (LAG, LEAD)
SELECT 
	x.payment_date,
	LAG(x.amount) OVER(ORDER BY x.payment_date ASC) AS lag_amount, 
    amount,
	LEAD(x.amount) OVER(ORDER BY x.payment_date ASC) AS lead_amount
FROM (
	SELECT 
		date_format(payment_date, '%y-%m-%d') AS payment_date,
		SUM(amount) AS amount
	FROM payment 
    GROUP BY date_format(payment_date, '%y-%m-%d')
) AS x
ORDER BY x.payment_date;

-- LAG, LEAD를 3행 간격으로 참조
SELECT 
	x.payment_date,
	LAG(x.amount, 3) OVER(ORDER BY x.payment_date ASC) AS lag_amount, 
    amount,
	LEAD(x.amount, 3) OVER(ORDER BY x.payment_date ASC) AS lead_amount
FROM (
	SELECT 
		date_format(payment_date, '%y-%m-%d') AS payment_date,
		SUM(amount) AS amount
	FROM payment 
    GROUP BY date_format(payment_date, '%y-%m-%d')
) AS x
ORDER BY x.payment_date;

-- 누적 분포 CUME_DIST
SELECT 
	x.customer_id, x.amount, 
    CUME_DIST() OVER(ORDER BY x.amount DESC),
    CONCAT(CONVERT(CUME_DIST() OVER(ORDER BY x.amount DESC) * 100, CHAR(5)) , '%') AS ratio 
FROM (
	SELECT customer_id, sum(amount) AS amount
	FROM payment GROUP BY customer_id
) AS X
ORDER BY x.amount DESC;

-- 상대 순위 분포 PERCENT_RANK
SELECT 
	x.customer_id, x.amount, 
    PERCENT_RANK() OVER (ORDER BY x.amount DESC),
    CONCAT(CONVERT(PERCENT_RANK() OVER(ORDER BY x.amount DESC) * 100, CHAR(5)) , '%') AS ratio 
FROM (
	SELECT customer_id, sum(amount) AS amount
	FROM payment GROUP BY customer_id
) AS X
ORDER BY x.amount DESC;

-- 첫행, 마지막 행 FIRST_VALUE, LAST_VALUE
SELECT 
	x.payment_date, x.amount,
	FIRST_VALUE(x.amount) OVER(ORDER BY x.payment_date) AS f_value,
	LAST_VALUE(x.amount) OVER(ORDER BY x.payment_date RANGE BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS l_value,
	x.amount - FIRST_VALUE(x.amount) OVER(ORDER BY x.payment_date) AS increase_amount
FROM (
	SELECT 
		date_format(payment_date, '%y-%m-%d') AS payment_date,
		SUM(amount) AS amount
	FROM payment 
    GROUP BY date_format(payment_date, '%y-%m-%d')
) AS x
ORDER BY x.payment_date;