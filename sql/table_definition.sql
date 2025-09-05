
CREATE TABLE employees (
	id INT AUTO_INCREMENT PRIMARY KEY,
	employee_id VARCHAR(4) NOT NULL UNIQUE, -- crear un mock en python create_employee_id --> regresa un numero 
	employee_name VARCHAR(200) NOT NULL UNIQUE -- los nombres de los tabs. 
);
-- Vas a llenarlo con los nombres de las tabs

CREATE TABLE tasks (
	id INT AUTO_INCREMENT PRIMARY KEY,
	task_id VARCHAR(10) NOT NULL UNIQUE, -- de todo el universo de mi data debo obtener los unicos
	task_type ENUM('Directa','Indirecta') -- se relaciona con el anterior
	-- nombre tarea
);

CREATE TABLE projects(
	id INT AUTO_INCREMENT PRIMARY KEY,
	project_id VARCHAR(10) NOT NULL UNIQUE -- Obtener los unicos del universo de la data
	-- nombre del cliente del pryecto
);

-- tabla para turnos
-- id
-- codigo (S1, S4)
-- descripcion 

CREATE TABLE hours_reg (
	id INT AUTO_INCREMENT PRIMARY KEY,
	employee_id VARCHAR(4),
	project_id VARCHAR(10),
	task_id VARCHAR(10),
	work_date DATE NOT NULL,
	work_hour DECIMAL(3,1) NOT NULL,
	FOREIGN KEY (employee_id) REFERENCES employees(employee_id),
	FOREIGN KEY (project_id) REFERENCES projects(project_id),
	FOREIGN KEY (task_id) REFERENCES tasks(task_id)
);