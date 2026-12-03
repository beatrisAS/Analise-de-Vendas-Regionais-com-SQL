-- Banco de dados db_sales com a tabela RegionalSales
CREATE DATABASE IF NOT EXISTS db_sales;
USE db_sales;

DROP TABLE IF EXISTS RegionalSales;

CREATE TABLE RegionalSales (
    Region VARCHAR(50),
    Product VARCHAR(50),
    Sales INT,
    SaleDate DATE
);

INSERT INTO RegionalSales (Region, Product, Sales, SaleDate)
VALUES
('North', 'Widget A', 120, '2023-01-10'),
('South', 'Widget B', 200, '2023-01-15'),
('East', 'Widget A', 300, '2023-02-01'),
('West', 'Widget C', 150, '2023-02-20'),
('North', 'Widget B', 250, '2023-02-25'),
('South', 'Widget A', 180, '2023-03-05'),
('East', 'Widget C', 310, '2023-03-10'),
('West', 'Widget A', 220, '2023-03-15');

-- Conferir os dados inseridos
SELECT * FROM RegionalSales;
