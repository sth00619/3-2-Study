use fastcampus_stock;

insert into industry_group (num, industry) values (1, N'Oil');
insert into industry_group (num, industry) values (2, N'Gas');
insert into industry_group (num, industry) values (3, N'석유,가스 관련');
insert into industry_group (num, industry) values (4, N'Auto Manufacturing');
insert into industry_group (num, industry) values (5, N'전기자동차');
insert into industry_group (num, industry) values (6, N'자동차 부품 관련');
insert into industry_group (num, industry) values (7, N'전기 자동차 부품 관련');
insert into industry_group (num, industry) values (8, N'배터리');
insert into industry_group (num, industry) values (9, N'자동차 반도체');
insert into industry_group (num, industry) values (10, N'전기 자동차 충전소');
insert into industry_group (num, industry) values (11, N'석유,가스 탐사');
insert into industry_group (num, industry) values (12, N'Shale gas');
insert into industry_group (num, industry) values (13, N'Auto Parts:O.E.M.');
insert into industry_group (num, industry) values (14, N'Air Freight/Delivery Services');
insert into industry_group (num, industry) values (15, N'Aerospace');
insert into industry_group (num, industry) values (16, N'Automotive Aftermarket');
insert into industry_group (num, industry) values (17, N'Integrated oil Companies');
insert into industry_group (num, industry) values (18, N'Oil & Gas Production');
insert into industry_group (num, industry) values (19, N'Oil Refining/Marketing');
insert into industry_group (num, industry) values (20, N'Oil/Gas Transmission');
insert into industry_group (num, industry) values (21, N'Oilfield Services/Equipment');
insert into industry_group (num, industry) values (22, N'Natural Gas Distribution');

/* Oil */
insert into industry_group_symbol (num, symbol) values (1 , N'CVX');
insert into industry_group_symbol (num, symbol) values (1 , N'XOM');
insert into industry_group_symbol (num, symbol) values (1 , N'BP');
insert into industry_group_symbol (num, symbol) values (1 , N'TOT');
insert into industry_group_symbol (num, symbol) values (1 , N'E');
insert into industry_group_symbol (num, symbol) values (1 , N'OXY');
insert into industry_group_symbol (num, symbol) values (1 , N'EQT');
insert into industry_group_symbol (num, symbol) values (1 , N'APC');
insert into industry_group_symbol (num, symbol) values (1 , N'NFX');
insert into industry_group_symbol (num, symbol) values (1 , N'RRC');
insert into industry_group_symbol (num, symbol) values (1 , N'NBL');
insert into industry_group_symbol (num, symbol) values (1 , N'CHK');
insert into industry_group_symbol (num, symbol) values (1 , N'OVV');

/* Gas */
insert into industry_group_symbol (num, symbol) values (2, N'LNG');
insert into industry_group_symbol (num, symbol) values (2, N'EQT');
insert into industry_group_symbol (num, symbol) values (2, N'COG');

/* 석유 가스 관련 */
insert into industry_group_symbol (num, symbol) values (3, N'KIM');
insert into industry_group_symbol (num, symbol) values (3, N'MMP');
insert into industry_group_symbol (num, symbol) values (3, N'PSXP');
insert into industry_group_symbol (num, symbol) values (3, N'EPD');
insert into industry_group_symbol (num, symbol) values (3, N'BPA');
insert into industry_group_symbol (num, symbol) values (3, N'BHGE');

/*자동차*/
insert into industry_group_symbol (num, symbol) values (4, 'TM');
insert into industry_group_symbol (num, symbol) values (4, 'HMC');
insert into industry_group_symbol (num, symbol) values (4, 'NSANY');
insert into industry_group_symbol (num, symbol) values (4, 'GM');
insert into industry_group_symbol (num, symbol) values (4, 'RACE');
insert into industry_group_symbol (num, symbol) values (4, 'F');

/* 전기 자동차 */
insert into industry_group_symbol (num, symbol) values (5, 'TSLA');

/* 자동차 부품 */
insert into industry_group_symbol (num, symbol) values (6, 'LEA');
insert into industry_group_symbol (num, symbol) values (6, 'APTIV');
insert into industry_group_symbol (num, symbol) values (6, 'MGA');
insert into industry_group_symbol (num, symbol) values (6, 'BWA');


/* 배터리*/
insert into industry_group_symbol (num, symbol) values (8, 'ALB');

/*자동차 반도체 */
insert into industry_group_symbol (num, symbol) values (9, 'STM');
insert into industry_group_symbol (num, symbol) values (9, 'NXP');


/* 전기차 충전소 */
insert into industry_group_symbol (num, symbol) values (10, 'BLNK');
insert into industry_group_symbol (num, symbol) values (10, 'TSLA');
insert into industry_group_symbol (num, symbol) values (10, 'NFE');


/* 석유, 가스 탐사 */
insert into industry_group_symbol (num, symbol) values (11, 'APA');

/* Shale gas */
insert into industry_group_symbol (num, symbol) values (12, 'CLR');
insert into industry_group_symbol (num, symbol) values (12, 'WLL');
insert into industry_group_symbol (num, symbol) values (12, 'CHK');
insert into industry_group_symbol (num, symbol) values (12, 'CL=F');

