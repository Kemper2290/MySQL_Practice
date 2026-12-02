
create table sales (
    `Group` varchar(50),
    SalesYTD int
);

insert into sales(`Group`,SalesYTD)
values
    ('Europe',13590506.0212),
    ('North America',33182889.0168),
    ('Pacific',5977814.9154);

select *
from sales;

CREATE TABLE yt
(Store int,
 Week int,
 xCount int)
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

select 
    store,
    sum(case when week =1 then xCount else 0 end) as 'week1', 
    sum(case when week =2 then xCount else 0 end) as 'week2',
    sum(case when week =3 then xCount else 0 end) as 'week3'
from yt
group by store;




