create database churnDB;
use churnDB;

-- ----------------------- --
-- Customer Churn Analysis -- 
-- ----------------------- --

-- EDA --

-- record count
select count(*)
from customers;

-- data preview
select *
from customers
limit 5;

-- data description
desc customers;

-- assign primary key
alter table customers
modify customer_id varchar(50) primary key;

-- 1. gender distribution 
-- using window fn
select
	gender,
    count(*) as total_count,
    round(100.0* count(*) / sum(count(*)) over(),2) as pct
from customers
group by gender;

-- 2. contract distribution
select
	contract,
    count(*) as total_count,
    round(100.0* count(*) / sum(count(*)) over(),2) as pct
from customers
group by contract
order by pct desc;

-- 3. customer status
select
	customer_status,
    count(*) as total_count,
    round(100.0* count(*) / sum(count(*)) over(),2) as pct
from customers
group by customer_status;

-- 4. state wise distribution
select
	state,
    count(*) as total_count,
    round(100.0* count(*) / sum(count(*)) over(),2) as pct
from customers
group by state
order by pct desc;

-- 5. types in internet connection
select DISTINCT(internet_type) as type
from customers;













