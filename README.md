
> **Aluno:** Luiz Eduardo Machado · **Turma:** Visualização de Dados e Business Intelligence T4
> Projeto Avaliativo — Módulo 1 — Visualização de Dados e Business Intelligence T4

##  Objetivo

Estudar os dados de Recursos Humanos da empresa (esquema **HR** do [FreeSQL](https://freesql.com/)) para entender:

- como os salários se distribuem;
- como o salário muda entre **departamentos** e **cargos**;
- como os funcionários e os salários se distribuem por **região, país e cidade**.


## Tabelas usadas

| Tabela | O que guarda | Liga com | Fato ou dimensão
| -- | -- | -- | -- |
| `HR.EMPLOYEES` | Funcionários: nome, data de contratação, salário, comissão | `HR.DEPARTMENTS` (department_id), `HR.JOBS` (job_id) | Fato |
| `HR.DEPARTMENTS` | Departamentos e onde ficam | `HR.LOCATIONS` (location_id) | DImensão |
| `HR.JOBS` | Cargos, com o salário mínimo e máximo previsto | Referenciada por `HR.EMPLOYEES` (job_id) | DImensão |
| `HR.LOCATIONS` | Endereço, cidade e estado de cada escritório | `HR.COUNTRIES` (country_id) | DImensão |
| `HR.COUNTRIES` | Países | `HR.REGIONS` (region_id) | DImensão |
| `HR.REGIONS` | Regiões do mundo (Europe, Americas, Asia...) | — | DImensão |

## Desafios

A equipe de análise foi chamada para estudar os dados de RH da empresa, com foco em funcionários, cargos, departamentos, salários e distribuição geográfica. O objetivo é entender melhor a distribuição dos salários, a relação entre cargos e departamentos e os padrões de remuneração por região.

A equipe de RH precisa das seguintes informações:

**Query 1 — Salário por Departamento e Cargo:**
Objetivo: analisar a distribuição de salários por departamento e cargo. 
Relacionamento sugerido: EMPLOYEES com LEFT JOIN em DEPARTMENTS e JOBS.

**Query 2 — Funcionários por Região (com localização):**
Objetivo: analisar salários e distribuição geográfica (Cidade, Estado ou País).
Relacionamento sugerido: EMPLOYEES com LEFT JOIN em DEPARTMENTS, LOCATIONS, COUNTRIES e REGIONS.
