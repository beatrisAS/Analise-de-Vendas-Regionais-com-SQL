# Análise de Vendas Regionais com SQL

Projeto de análise de dados em **MySQL** que responde perguntas de negócio sobre vendas por região e por produto, partindo da criação do banco de dados até a geração de insights.

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Analytics-blue)
![Status](https://img.shields.io/badge/status-conclu%C3%ADdo-brightgreen)

---

## Sumário

- [Visão geral](#visão-geral)
- [Objetivos](#objetivos)
- [Estrutura do projeto](#estrutura-do-projeto)
- [Modelo de dados](#modelo-de-dados)
- [Como executar](#como-executar)
- [Análises realizadas](#análises-realizadas)
- [Principais insights](#principais-insights)
- [Tecnologias e conceitos aplicados](#tecnologias-e-conceitos-aplicados)
- [Sobre o projeto](#sobre-o-projeto)

---

## Visão geral

O projeto simula o cenário de uma empresa que registra suas vendas por região, produto e data. A partir dessa base, são escritas consultas SQL para responder perguntas de negócio, validar os resultados e extrair conclusões que apoiem a tomada de decisão.

## Objetivos

- Criar o banco de dados `db_sales` e a tabela `RegionalSales`.
- Escrever consultas de agregação para medir o desempenho por região e por produto.
- Refinar as consultas com filtros sobre valores agregados e ordenação.
- Analisar tendências mensais de vendas de um produto.
- Transformar os resultados em insights de negócio.

## Estrutura do projeto

```
.
├── db_sales.sql                      # Criação do banco, da tabela e carga dos dados
├── Desafio_IA_SQL_preenchido.docx    # Documento com as etapas da atividade resolvidas
└── README.md                         # Documentação do projeto
```

## Modelo de dados

**Banco de dados:** `db_sales`
**Tabela:** `RegionalSales`

| Coluna     | Tipo         | Descrição                       |
|------------|--------------|---------------------------------|
| `Region`   | VARCHAR(50)  | Região da venda                 |
| `Product`  | VARCHAR(50)  | Produto vendido                 |
| `Sales`    | INT          | Valor da venda                  |
| `SaleDate` | DATE         | Data da venda                   |

A base contém 8 registros, de janeiro a março de 2023, distribuídos em 4 regiões (North, South, East, West) e 3 produtos (Widget A, Widget B, Widget C).

## Como executar

**Pré-requisito:** MySQL instalado (ou MySQL Workbench).

1. Clone ou baixe este repositório.
2. Importe o script pelo terminal:

   ```bash
   mysql -u seu_usuario -p < db_sales.sql
   ```

   Ou abra o arquivo `db_sales.sql` no MySQL Workbench e execute-o.

3. Selecione o banco e confira os dados:

   ```sql
   USE db_sales;
   SELECT * FROM RegionalSales;
   ```

## Análises realizadas

### 1. Total de vendas por região

**Pergunta de negócio:** qual é o total de vendas por região, considerando apenas regiões com vendas totais de pelo menos 200, em ordem decrescente?

```sql
SELECT Region, SUM(Sales) AS TotalSales
FROM RegionalSales
GROUP BY Region
HAVING SUM(Sales) >= 200
ORDER BY TotalSales DESC, Region;
```

**Resultado:**

| Region | TotalSales |
|--------|-----------:|
| East   | 610 |
| South  | 380 |
| North  | 370 |
| West   | 370 |

> O filtro é aplicado com `HAVING` e não com `WHERE`, pois incide sobre um valor agregado (a soma), e o `WHERE` é avaliado antes do agrupamento.

### 2. Tendência mensal do Widget A

**Pergunta de negócio:** como as vendas do Widget A evoluíram mês a mês?

```sql
SELECT DATE_FORMAT(SaleDate, '%Y-%m') AS Month,
       SUM(Sales) AS TotalSales
FROM RegionalSales
WHERE Product = 'Widget A'
GROUP BY DATE_FORMAT(SaleDate, '%Y-%m')
ORDER BY Month;
```

**Resultado:**

| Month   | TotalSales |
|---------|-----------:|
| 2023-01 | 120 |
| 2023-02 | 300 |
| 2023-03 | 400 |

## Principais insights

- **East lidera as vendas** com 610, cerca de 35% do total (1.730), bem à frente das demais regiões.
- **South, North e West têm desempenho próximo**, entre 370 e 380.
- A liderança do East depende de poucas vendas de valor alto (300 e 310), o que indica concentração.
- **O Widget A cresce a cada mês** (120, 300 e 400) e soma 820 no trimestre, sendo o produto mais vendido, à frente do Widget C (460) e do Widget B (450).

## Tecnologias e conceitos aplicados

- **MySQL** e **MySQL Workbench**
- DDL e DML: `CREATE DATABASE`, `CREATE TABLE`, `INSERT`
- Funções de agregação: `SUM`
- Agrupamento e filtros: `GROUP BY`, `WHERE`, `HAVING`
- Ordenação: `ORDER BY`
- Funções de data: `DATE_FORMAT`
- Uso de IA generativa como apoio na construção e no refinamento de consultas

## Sobre o projeto

Este projeto foi desenvolvido como atividade do **Bootcamp de Analista de Dados da Generation Brasil**.
