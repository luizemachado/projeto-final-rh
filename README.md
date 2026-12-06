
> **Aluno:** Luiz Eduardo Machado · **Turma:** Visualização de Dados e Business Intelligence T4
> Projeto Avaliativo — Módulo 1 — Visualização de Dados e Business Intelligence T4

##  Objetivo

Estudar os dados de Recursos Humanos da empresa (esquema **HR** do [FreeSQL](https://freesql.com/)) para entender:

- como os salários se distribuem;
- como o salário muda entre **departamentos** e **cargos**;
- como os funcionários e os salários se distribuem por **região, país e cidade**.


## 🧱 Tabelas usadas

| Tabela | O que guarda | Liga com | Fato ou dimensão
| -- | -- | -- | -- |
| `HR.EMPLOYEES` | Funcionários: nome, data de contratação, salário, comissão | `HR.DEPARTMENTS` (department_id), `HR.JOBS` (job_id) | Fato |
| `HR.DEPARTMENTS` | Departamentos e onde ficam | `HR.LOCATIONS` (location_id) | DImensão |
| `HR.JOBS` | Cargos, com o salário mínimo e máximo previsto | Referenciada por `HR.EMPLOYEES` (job_id) | DImensão |
| `HR.LOCATIONS` | Endereço, cidade e estado de cada escritório | `HR.COUNTRIES` (country_id) | DImensão |
| `HR.COUNTRIES` | Países | `HR.REGIONS` (region_id) | DImensão |
| `HR.REGIONS` | Regiões do mundo (Europe, Americas, Asia...) | — | DImensão |

