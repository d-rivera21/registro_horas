-- 1. TABLA DE EMPLEADOS
CREATE TABLE employees (
	id INT AUTO_INCREMENT PRIMARY KEY,
	employee_id VARCHAR(4) NOT NULL UNIQUE,
	employee_name VARCHAR(200) NOT NULL UNIQUE
);

-- 2. TABLA DE TAREAS
CREATE TABLE tasks (
	id INT AUTO_INCREMENT PRIMARY KEY,
	task_id VARCHAR(10) NOT NULL UNIQUE,
	task_type ENUM('Directa','Indirecta')
);

-- 3. TABLA DE PROYETOS
CREATE TABLE projects(
	id INT AUTO_INCREMENT PRIMARY KEY,
	project_id VARCHAR(10) NOT NULL UNIQUE
);

-- 4. TABLA DE REGISTROS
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