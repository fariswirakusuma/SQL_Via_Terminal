-- 1. Create structures
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    budget DECIMAL(15,2)
);

CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    name VARCHAR(100),
    department_id INT,
    salary DECIMAL(10,2),
    performance_score INT,
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE SET NULL
);

CREATE TABLE IF NOT EXISTS projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    department_id INT,
    status VARCHAR(50),
    FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE
);

-- 2. Import Data
SET FOREIGN_KEY_CHECKS = 0;

LOAD DATA INFILE '/var/lib/mysql-files/departments.csv'
INTO TABLE departments
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n' -- Gunakan '\r\n' jika CSV dibuat di Windows
IGNORE 1 ROWS;

LOAD DATA INFILE '/var/lib/mysql-files/employees.csv'
INTO TABLE employees
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA INFILE '/var/lib/mysql-files/projects.csv'
INTO TABLE projects
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Kembalikan pengecekan Foreign Key segera setelah import selesai
SET FOREIGN_KEY_CHECKS = 1;

SHOW WARNINGS;

-- 3. Operations: INSERT, DELETE, VIEW, CASE

-- INSERT (Akan gagal jika department_id 1 tidak ada di tabel departments)
INSERT INTO employees (employee_id, name, department_id, salary, performance_score)
VALUES (106, 'Andi', 1, 6500, 80);

-- DELETE
DELETE FROM projects WHERE status = 'Completed';

-- VIEW
CREATE OR REPLACE VIEW vw_employee_departments AS
SELECT e.employee_id, e.name, d.department_name, d.budget
FROM employees e
JOIN departments d ON e.department_id = d.department_id;

-- CASE
SELECT 
    name, 
    performance_score,
    CASE 
        WHEN performance_score >= 90 THEN 'Sangat Baik'
        WHEN performance_score >= 70 THEN 'Baik'
        ELSE 'Perlu Peningkatan'
    END AS evaluation_category
FROM employees;