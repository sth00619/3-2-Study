-- ROW_NUMBER
SELECT 	
	ROW_NUMBER() OVER (ORDER BY amount DESC) as num,    
	payment_id,    
	amount
FROM payment;

SELECT 	
	ROW_NUMBER() OVER (ORDER BY amount DESC, payment_id desc) as num,    
	payment_id,    
	amount
FROM payment;

-- ROW_NUMBER with PARTITION
SELECT 	
	ROW_NUMBER() OVER (PARTITION BY staff_id ORDER BY amount DESC) as num,    
	staff_id,
    payment_id,    
	amount
FROM payment;

SELECT 
	staff_id,
	ROW_NUMBER() OVER(PARTITION BY staff_id ORDER BY amount DESC, customer_id ASC) AS num, 
    customer_id, 
    amount
FROM (
	SELECT 
		customer_id, staff_id, SUM(amount) AS amount
	FROM payment GROUP BY customer_id, staff_id
) AS x;

-- RANK
SELECT 	
	RANK() OVER (ORDER BY amount DESC),    
	payment_id,    
	amount
FROM payment;

SELECT 	
	RANK() OVER (PARTITION BY staff_id ORDER BY amount DESC) as num,    
	staff_id,
    payment_id,    
	amount
FROM payment;

-- DENSE_RANK
SELECT 	
	DENSE_RANK() OVER (ORDER BY amount DESC),    
	payment_id,    
	amount
FROM payment;

SELECT 	
	DENSE_RANK() OVER (PARTITION BY staff_id ORDER BY amount DESC) as num,    
	staff_id,
    payment_id,    
	amount
FROM payment;

-- NTILE
SELECT 	
	NTILE(5000) OVER (ORDER BY amount DESC),    
	payment_id,    
	amount
FROM payment;