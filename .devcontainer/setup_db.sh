#!/bin/bash
set -e

psql -U postgres -c "DROP DATABASE IF EXISTS adventureworks;"
psql -U postgres -c "CREATE DATABASE adventureworks;"

psql -U postgres -d adventureworks << 'SQL'

CREATE TABLE sales (
  SalesOrderNumber VARCHAR,
  OrderDate DATE,
  ProductKey INT,
  ResellerKey INT,
  EmployeeKey INT,
  SalesTerritoryKey INT,
  Quantity INT,
  UnitPrice NUMERIC,
  Sales NUMERIC,
  Cost NUMERIC
);

CREATE TABLE targets (
  EmployeeID BIGINT,
  Target NUMERIC,
  TargetMonth DATE
);

CREATE TABLE product (
  ProductKey INT PRIMARY KEY,
  Product VARCHAR,
  StandardCost NUMERIC,
  Color VARCHAR,
  Subcategory VARCHAR,
  Category VARCHAR
);

CREATE TABLE region (
  SalesTerritoryKey INT PRIMARY KEY,
  Region VARCHAR,
  Country VARCHAR,
  GroupName VARCHAR
);

CREATE TABLE salesperson (
  EmployeeKey INT PRIMARY KEY,
  EmployeeID BIGINT,
  Salesperson VARCHAR,
  Title VARCHAR,
  UPN VARCHAR
);

SQL
echo "Schema created successfully."
