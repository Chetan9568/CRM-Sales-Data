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




-- Questions and Answers:-

-- 1. Can you determine the total number of sales opportunities recorded in the system?
select count(*) as total_opportunities
from sales_pipeline;


-- 2. What are the different stages through which a sales opportunity progresses?
select distinct deal_stage
from sales_pipeline;


-- 3. How many opportunities were successfully converted into closed deals?
select count(*) as successfull_deals
from sales_pipeline
where deal_stage = "won";


-- 4. What is the total revenue generated from all successfully closed deals?
select sum(close_value) as revenue_generated
from sales_pipeline
where deal_stage = "won";


-- 5. What is the average deal value for successfully closed opportunities?
select avg(close_value) as average_deal_value
from sales_pipeline
where deal_stage = "won";


-- 6. What is the time range covered in the dataset?
select min(engage_date) as earliest_engagement,
max(close_date) as latest_closure
from sales_pipeline;


-- 7. Which sales agent has generated the highest total revenue?
select sales_agent, sum(close_value) as total_revenue 
from sales_pipeline 
where deal_stage = "won"
group by sales_agent
order by total_revenue desc;


-- 8. How does revenue performance vary across different products?
select product, sum(close_value) as revenue
from sales_pipeline
where deal_stage = "won"
group by product
order by revenue desc;


-- 9. Which industry sector generates the highest revenue?
select a.sector,
sum(sp.close_value) as total_revenue
from sales_pipeline sp
join accounts a
on sp.account = a.account
where sp.deal_stage = 'won'
group by a.sector
order by total_revenue desc;


-- 10. What is the overall win rate of the sales team?
select
sum(case when deal_stage = 'Won' then 1 else 0 end) * 100.0 
/ count(*) AS win_rate_percentage
from sales_pipeline;


-- 11. Provide a monthly revenue trend for closed deals.
select 
Date_format(close_date, '%Y-%m') as month,
sum(close_value) as monthly_revenue
from sales_pipeline
where deal_stage = 'Won'
group by month
order by month;


-- 12. Which manager leads the most successful team in terms of revenue?
select 
st.manager,
sum(sp.close_value) as total_revenue
from sales_pipeline sp
join sales_teams st
on sp.sales_agent = st.sales_agent
where sp.deal_stage = 'Won'
group by st.manager
order by total_revenue desc;


-- 13. Rank sales agents based on revenue and identify top performers.
select 
sales_agent,
sum(close_value) as total_revenue,
rank() over (order by sum(close_value) desc) as revenue_rank
from sales_pipeline
where deal_stage = 'Won'
group by sales_agent;


-- 14. Which accounts contribute the highest revenue?
select 
account,
sum(close_value) as total_revenue
from sales_pipeline
where deal_stage = 'Won'
group by account
order by total_revenue desc;


-- 15. What is the average sales cycle duration?
select 
avg(datediff(close_date, engage_date)) as avg_sales_cycle_days
from sales_pipeline
where deal_stage = 'Won';


-- 16. Is there a relationship between company size and revenue generated?
select 
a.employees,
sum(sp.close_value) as total_revenue
from sales_pipeline sp
join accounts a
on sp.account = a.account
where sp.deal_stage = 'Won'
group by a.employees
order by a.employees;


-- 17. Which regional office generates the most revenue?
select 
st.regional_office,
sum(sp.close_value) AS total_revenue
from sales_pipeline sp
join sales_teams st
on sp.sales_agent = st.sales_agent
where sp.deal_stage = 'Won'
group by st.regional_office
order by total_revenue desc;


-- 18. Which product series generates the highest revenue?
select 
p.series,
sum(sp.close_value) as total_revenue
from sales_pipeline sp
join products p
on sp.product = p.product
where sp.deal_stage = 'Won'
group by p.series
order by total_revenue desc;


-- 19. Which agent handles the most opportunities but not the highest revenue?
select 
sales_agent,
count(*) as total_opportunities,
sum(close_value) as total_revenue
from sales_pipeline
group by sales_agent
order by total_opportunities desc;


-- 20. Are longer sales cycles associated with higher deal values?
select 
datediff(close_date, engage_date) as sales_cycle_days,
avg(close_value) AS avg_deal_value
from sales_pipeline
where deal_stage = 'Won'
group by sales_cycle_days
order by sales_cycle_days;