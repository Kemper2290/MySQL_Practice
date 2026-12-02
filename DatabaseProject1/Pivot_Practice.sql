-- Write your own SQL object definition here, and it'll be included in your package.

CREATE TABLE yt
(Store int, Week int, xCount int)
;

INSERT INTO yt
(Store, Week, xCount)
VALUES
    (102, 1, 96),
    (101, 1, 138),
    (105, 1, 37),
    (109, 1, 59),
    (101, 2, 282),
    (102, 2, 212),
    (105, 2, 78),
    (109, 2, 97),
    (105, 3, 60),
    (102, 3, 123),
    (101, 3, 220),
    (109, 3, 87)
;

select *
from yt;



select store,
       sum(case when week =1 then xcount else 0 end) as 'week1',
       sum(case when week =2 then xcount else 0 end) as 'week2',
       sum(case when week =3 then xcount else 0 end) as 'week3'
from yt
group by store;

select store,sum(xcount)
from yt
where week = 1
group by store;



## ---------- SALES SECTION ------------


select * 
from sales;

select 'New salesytd' salesytd,
       sum(case when ++`Group`='Europe' then SalesYTD else 0 end) as 'New Europe',
       sum(case when `Group`= 'North America' then SalesYTD else 0 end) as 'New North America',
       sum(case when  `Group` = 'Pacific' then SalesYTD else 0 end) as 'New Pacific'
from sales
;

with cte
as(
    select
        sum(case when sales.Group = 'Europe' then sales.SalesYTD else 0 end) as 'New Europe',
        sum(case when sales.`Group`= 'North America' then sales.SalesYTD else 0 end) as 'New North America',
        sum(case when sales.`Group` = 'Pacific' then sales.SalesYTD else 0 end) as 'New Pacific'
    from sales
    )
select * from cte;

select *
from sales;


## --------- Other sales section ---------

CREATE TABLE salespr (
                       product VARCHAR(50),
                       region VARCHAR(50),
                       amount INT
);

INSERT INTO salespr VALUES ('Laptop', 'North', 1000);
INSERT INTO salespr VALUES ('Laptop', 'South', 1200);
INSERT INTO salespr VALUES ('Desktop', 'North', 800);
INSERT INTO salespr VALUES ('Desktop', 'South', 900);
INSERT INTO salespr VALUES ('Tablet', 'North', 500);
INSERT INTO salespr VALUES ('Tablet', 'South', 600);

insert into salespr(product,region,amount)
values
    ('Laptop', 'North', 1000),
    ('Laptop', 'South', 1200),
    ('Desktop', 'North', 800),
    ('Desktop', 'South', 900),
    ('Tablet', 'North', 500),
    ('Tablet', 'South', 600)
;


select *
from salespr;

select product,
       sum(case when region = 'North' then amount else 0 end ) as 'New North',
       sum(case when region = 'South' then amount else 0 end) as 'New South'
from salespr
group by product;

select *
from salespr;

select product,
       (case when region = 'North' then amount else 0 end) as 'New North',
       (case when region = 'South' then amount else 0 end) as 'New South'
from salespr
order by 
    (case when region = 'North' then amount end) asc,
    (case when region = 'South' then amount end ) asc
;

##-------------- OCCUPATIONS

-- Source - https://stackoverflow.com/a/33017814
-- Posted by JamieD77, modified by community. See post 'Timeline' for change history
-- Retrieved 2025-12-03, License - CC BY-SA 4.0

CREATE TABLE Occupations (NAME VARCHAR(50),Occupation VARCHAR(50));
INSERT  INTO Occupations
VALUES
    ('Ashley', 'Professor'),
    ('Samantha', 'Actor'),
    ('Julia', 'Doctor'),
    ('Britney', 'Professor'),
    ('Maria', 'Professor'),
    ('Meera', 'Professor'),
    ('Priya', 'Doctor'),
    ('Priyanka', 'Professor'),
    ('Jennifer', 'Actor'),
    ('Ketty', 'Actor'),
    ('Belvet', 'Professor'),
    ('Naomi', 'Professor'),
    ('Jane', 'Singer'),
    ('Jenny', 'Singer'),
    ('Kristeen', 'Singer'),
    ('Christeen', 'Singer'),
    ('Eve', 'Actor'),
    ('Aamina', 'Doctor');




select *
from occupations;

## correct query from online ##############################
SELECT
    MAX(IF(occupation = 'Doctor', name, NULL)) AS Doctor,
    MAX(IF(occupation = 'Professor', name, NULL)) AS Professor,
    MAX(IF(occupation = 'Singer', name, NULL)) AS Singer,
    MAX(IF(occupation = 'Actor', name, NULL)) AS Actor
FROM (
         SELECT
             name, occupation,
             ROW_NUMBER() OVER (PARTITION BY occupation ORDER BY name) AS rn
         FROM occupations
     ) AS t
GROUP BY rn
ORDER BY rn;

## this is my correct result query ########################################
SELECT
    max(case when occupation = 'Doctor' then name else null end) as 'Doctor',
    max(case when occupation = 'Professor' then name else null end) as 'Professor',
    max(case when occupation = 'Singer' then name else null end) as 'Singer',
    max(case when occupation = 'Actor' then name else null end ) as 'Actor'
FROM (
         SELECT
             name, occupation,
             ROW_NUMBER() OVER (PARTITION BY occupation ORDER BY name asc) AS rn
         FROM occupations
     ) AS t
group by rn;
#dont need ORDER BY rn;



SELECT
    name, occupation,
    ROW_NUMBER() OVER (PARTITION BY occupation ORDER BY name asc) AS rn
FROM occupations;


SELECT
    (case when occupation = 'Doctor' then name else null end) as 'Doctor',
    (case when occupation = 'Professor' then name else null end) as 'Professor',
    (case when occupation = 'Singer' then name else null end) as 'Singer',
    (case when occupation = 'Actor' then name else null end ) as 'Actor'
FROM (
         SELECT
             name, occupation,
             ROW_NUMBER() OVER (PARTITION BY occupation ORDER BY name) AS rn
         FROM occupations
     ) AS t
order by rn
;









