CREATE DATABASE crm_project;
USE crm_project;


CREATE TABLE accounts (
    account VARCHAR(255) PRIMARY KEY,
    sector VARCHAR(100),
    year_established INT,
    revenue DECIMAL(15,2),
    employees INT,
    office_location VARCHAR(255),
    subsidiary_of VARCHAR(255)
);


CREATE TABLE products (
    product VARCHAR(255) PRIMARY KEY,
    series VARCHAR(100),
    sales_price DECIMAL(10,2)
);


CREATE TABLE sales_teams (
    sales_agent VARCHAR(255) PRIMARY KEY,
    manager VARCHAR(255),
    regional_office VARCHAR(100)
);


CREATE TABLE sales_pipeline (
    opportunity_id VARCHAR(255) PRIMARY KEY,
    sales_agent VARCHAR(255),
    product VARCHAR(255),
    account VARCHAR(255),
    deal_stage VARCHAR(100),
    engage_date DATE,
    close_date DATE,
    close_value DECIMAL(15,2),

    FOREIGN KEY (sales_agent) REFERENCES sales_teams(sales_agent),
    FOREIGN KEY (product) REFERENCES products(product),
    FOREIGN KEY (account) REFERENCES accounts(account)
);
