create database fastcampus_stock;

use fastcampus_stock;

/*
truncate table nasdaq_company;
*/
create table nasdaq_company(
symbol varchar(255),
company_name varchar(255),
last_sale decimal(18,2),
net_change decimal(18,2),
change_ratio decimal(18,2),	
market_cap bigint,
country	varchar(255),
ipo_year int,
volume bigint,
sector varchar(255),
industry varchar(255),
last_crawel_date_stock datetime,
is_delete varchar(5),
open decimal(18,2),
high decimal(18,2),
low decimal(18,2),
close decimal(18,2),
adj_close decimal(18,2)
);
alter table nasdaq_company add primary key (symbol);

create table stock(
date datetime,
symbol varchar(255),
open decimal(18,2),
high decimal(18,2),
low decimal(18,2),
close decimal(18,2),
adj_close decimal(18,2),
volume bigint
);
create index ix_stock_1 on stock(date,symbol);
create index ix_stock_2 on stock(symbol,date);

create table stock_actions (
date datetime,
symbol varchar(255),
dividends decimal(18,2),
splits decimal(18,2)
);
create index ix_stock_actions_1 on stock_actions (date,symbol);
create index ix_stock_actions_2 on stock_actions (symbol,date);


create table stock_recommendations (
date datetime,
symbol varchar(255),
firm varchar(255),
to_grade varchar(255),
from_grade varchar(255),
action varchar(255)
);
create index ix_stock_stock_recommendations_1 on stock_recommendations (date,symbol);
create index ix_stock_stock_recommendations_2 on stock_recommendations (symbol,date);


create table industry_group (
num int,
industry varchar(255),
comments varchar(255)
);
create index ix_industry_group_1 on industry_group (num,industry);
create index ix_industry_group_2 on industry_group (industry,num);


create table industry_group_symbol (
num int,
symbol varchar(255)
);
create index ix_industry_group_symbol_1 on industry_group_symbol (num,symbol);
create index ix_industry_group_symbol_2 on industry_group_symbol (symbol,num);

