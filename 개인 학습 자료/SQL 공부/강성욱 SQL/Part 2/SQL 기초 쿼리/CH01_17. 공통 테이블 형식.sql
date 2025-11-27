-- CTE 기초 사용
WITH cte_customer (customer_id, first_name, last_name, email)
AS
(
SELECT 
	customer_id, first_name, last_name, email 
FROM customer 
WHERE customer_id >= 50 AND customer_id < 100
)

SELECT * FROM cte_customer;


-- CTE에서 반환하는 컬럼과 CTE 내부 쿼리에서 반환하는 컬럼이 일치하지 않아 오류 발생
WITH cte_customer (customer_id, first_name, last_name)
AS
(
SELECT 
	customer_id, first_name, last_name, email
FROM customer 
WHERE customer_id >= 50 AND customer_id < 100
)

SELECT * FROM cte_customer;


-- CTE 테이블의 컬럼은 결과를 반환하는 순서이지, 컬럼 이름으로 매핑 하지는 않음.
WITH cte_customer (customer_id, email, first_name, last_name)
AS
(
SELECT 
	customer_id, first_name, last_name, email
FROM customer 
WHERE customer_id >= 50 AND customer_id < 100
)

SELECT * FROM cte_customer;

-- CTE 테이블에서 UNION 으로 결과셋 결합
WITH cte_customer (customer_id, first_name, last_name, email)
AS
(
SELECT customer_id, first_name, last_name, email
FROM customer WHERE customer_id >= 5 AND customer_id <= 8
UNION ALL
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 20 AND customer_id <= 23
)
SELECT * FROM cte_customer;

-- UNION 과 UNION ALL 차이
WITH cte_union (customer_id, first_name, last_name, email)
AS
(
SELECT customer_id, first_name, last_name, email
FROM customer WHERE customer_id >= 5 AND customer_id <= 10
UNION 
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 8 AND customer_id <= 15
)
SELECT * FROM cte_union;

WITH cte_union_all (customer_id, first_name, last_name, email)
AS
(
SELECT customer_id, first_name, last_name, email
FROM customer WHERE customer_id >= 5 AND customer_id <= 10
UNION ALL
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 8 AND customer_id <= 15
)
SELECT * FROM cte_union_all;


-- CTE에서 INTERSECT 사용 (INNER JOIN과 비슷한 결과를 반환하지만, 중복제거 후 반환)
WITH cte_intersect (customer_id, first_name, last_name, email)
AS
(
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 5 AND customer_id <= 10
INTERSECT
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 8 AND customer_id <= 15
)
SELECT * FROM cte_intersect;

-- CTE에서 EXCEPT 사용 (중복 값을 제거하고 반환, 이때, 첫번째 쿼리 기준)
WITH cte_except (customer_id, first_name, last_name, email)
AS
(
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 5 AND customer_id <= 10
EXCEPT
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 8 AND customer_id <= 15
)
SELECT * FROM cte_except;


WITH cte_except (customer_id, first_name, last_name, email)
AS
(
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 8 AND customer_id <= 15
EXCEPT
SELECT customer_id, first_name, last_name, email 
FROM customer WHERE customer_id >= 5 AND customer_id <= 10
)
SELECT * FROM cte_except;


-- 재귀 CTE (피보나치 수열 구하기)
WITH RECURSIVE cte_fibonacci (n, fibonacci_n, next_fibonacci_n)
AS(
	SELECT 1, 0, 1
	UNION ALL
	SELECT n + 1, next_fibonacci_n, fibonacci_n + next_fibonacci_n
	FROM cte_fibonacci WHERE n < 20
)
SELECT * FROM cte_fibonacci;

-- 재귀 CTE (조직도 만들기)
use fastcampus;

DROP TABLE IF EXISTS tbl_dept;
CREATE TABLE tbl_dept
(
employee_id int NOT NULL PRIMARY KEY,
employee_name varchar(50) NOT NULL,
manager_id int NULL
);

INSERT INTO tbl_dept VALUES (101, '나대표', NULL);
INSERT INTO tbl_dept VALUES (102, '강상무', 101);
INSERT INTO tbl_dept VALUES (103, '임상무', 101);
INSERT INTO tbl_dept VALUES (104, '김부장', 102);
INSERT INTO tbl_dept VALUES (105, '고부장', 102);
INSERT INTO tbl_dept VALUES (106, '장과장', 103);
INSERT INTO tbl_dept VALUES (107, '허과장', 103);
INSERT INTO tbl_dept VALUES (108, '임대리', 105);
INSERT INTO tbl_dept VALUES (109, '오대리', 105);
INSERT INTO tbl_dept VALUES (110, '심사원', 106);

SELECT * FROM tbl_dept;


WITH RECURSIVE cte_dept_manager (employee_id, employee_name, manager_id, employee_level)
AS
(
	SELECT
		employee_id, employee_name, manager_id, 1 as employee_level
	FROM tbl_dept
	WHERE manager_id IS NULL
	
	UNION ALL
	
	SELECT
		e.employee_id, e.employee_name, e.manager_id, r.employee_level+ 1
	FROM tbl_dept AS e
		INNER JOIN cte_dept_manager AS r ON e.manager_id = r.employee_id
)

SELECT
	employee_name, employee_level,
	(SELECT employee_name FROM tbl_dept WHERE employee_id = cte_dept_manager.manager_id) AS Manager
FROM cte_dept_manager
ORDER BY employee_level, manager_id;
