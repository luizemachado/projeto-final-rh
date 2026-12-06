-- Conhecendo a base de dados
-- Funcionários
SELECT *
FROM HR.EMPLOYEES
WHERE ROWNUM <= 10;
-- Departamentos
SELECT *
FROM HR.DEPARTMENTS
WHERE ROWNUM <= 10;
-- Cargos
SELECT *
FROM HR.JOBS
WHERE ROWNUM <= 10;
-- Locais, países e regiões
SELECT *
FROM HR.LOCATIONS
WHERE ROWNUM <= 10;
SELECT *
FROM HR.COUNTRIES
WHERE ROWNUM <= 10;
SELECT *
FROM HR.REGIONS
WHERE ROWNUM <= 10;
-- Faixa salarial prevista vs. salários reais por cargo
SELECT j.JOB_ID,
    j.JOB_TITLE,
    j.MIN_SALARY,
    j.MAX_SALARY,
    COUNT(e.EMPLOYEE_ID) AS QTD_FUNCIONARIOS,
    ROUND(AVG(e.SALARY), 2) AS MEDIA_SALARIAL,
    MIN(e.SALARY) AS MENOR_SALARIO_PAGO,
    MAX(e.SALARY) AS MAIOR_SALARIO_PAGO
FROM HR.JOBS j
    LEFT JOIN HR.EMPLOYEES e ON j.JOB_ID = e.JOB_ID
WHERE j.MAX_SALARY > 0
GROUP BY j.JOB_ID,
    j.JOB_TITLE,
    j.MIN_SALARY,
    j.MAX_SALARY
ORDER BY MEDIA_SALARIAL DESC NULLS LAST;
-- ---------------------------------------------------------------------
-- QUERY 1 — Salário por departamento e cargo   ->  dados/query_01.csv
-- ---------------------------------------------------------------------
-- Objetivo: analisar a distribuição de salários por departamento e cargo.
-- Relacionamento sugerido: EMPLOYEES com LEFT JOIN em DEPARTMENTS e JOBS.
SELECT e.employee_id,
    e.first_name,
    e.last_name,
    e.hire_date,
    e.salary,
    e.commission_pct,
    d.department_id,
    d.department_name,
    j.job_id,
    j.job_title,
    j.min_salary,
    j.max_salary
FROM hr.employees e
    LEFT JOIN hr.departments d ON e.department_id = d.department_id
    LEFT JOIN hr.jobs j ON e.job_id = j.job_id
WHERE e.salary > 0
ORDER BY d.department_name,
    e.salary DESC;
-- ---------------------------------------------------------------------
-- QUERY 2 — Funcionários por região, com localização  ->  dados/query_02.csv
-- ---------------------------------------------------------------------
-- Objetivo: analisar salários e distribuição geográfica (Cidade, Estado ou País).
-- Relacionamento sugerido: EMPLOYEES com LEFT JOIN em DEPARTMENTS, LOCATIONS, COUNTRIES e REGIONS.
SELECT e.employee_id,
    e.first_name,
    e.last_name,
    e.salary,
    d.department_name,
    l.city,
    l.state_province,
    c.country_id,
    c.country_name,
    r.region_name
FROM hr.employees e
    LEFT JOIN hr.departments d ON e.department_id = d.department_id
    LEFT JOIN hr.locations l ON d.location_id = l.location_id
    LEFT JOIN hr.countries c ON l.country_id = c.country_id
    LEFT JOIN hr.regions r ON c.region_id = r.region_id
WHERE e.salary > 0
ORDER BY r.region_name,
    c.country_name,
    l.city,
    e.salary DESC;
-- ---------------------------------------------------------------------
-- Consultas de conferência (opcionais, ajudam a explicar no vídeo)
-- ---------------------------------------------------------------------
-- Quantos funcionários existem no total? (compare com as linhas dos CSVs)
-- SELECT COUNT(*) FROM hr.employees;
-- Quem está sem departamento? (é por isso que usamos LEFT JOIN)
-- SELECT employee_id, first_name, last_name, salary
-- FROM hr.employees
-- WHERE department_id IS NULL;