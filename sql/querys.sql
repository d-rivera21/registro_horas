INSERT INTO employees (employee_id, employee_name)
VALUES ('2010','Azucrema');

INSERT INTO employees (employee_id, employee_name)
VALUES 
	('2020','Fer Mora'),
	('2030','Issac Newton');

UPDATE employees e
SET employee_name = 'Fer Lima'
WHERE employee_id = '2020';

SELECT * FROM employees e
WHERE id = 6

SELECT employee_name FROM employees e 
WHERE id=6

SELECT employee_name FROM employees e 
WHERE employee_name LIKE '%Al%'

SELECT employee_name as name FROM employees e 
WHERE employee_name LIKE '%Al%'

DELETE FROM hours_reg;
DELETE FROM employees;
DELETE FROM projects;
DELETE FROM tasks;