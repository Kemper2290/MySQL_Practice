

create table seat_626 (
    id int,
    student varchar(256)
);

select *
from seat_626;

insert into seat_626 (id,student)
values
    (1, 'Abbot'),
    (2, 'Doris'),
    (3, 'Emerson'),
    (4, 'Green'),
    (5, 'Jeames');

select *
from seat_626;

/*
 Table: Seat

+-------------+---------+
| Column Name | Type    |
+-------------+---------+
| id          | int     |
| student     | varchar |
+-------------+---------+
id is the primary key (unique value) column for this table.
Each row of this table indicates the name and the ID of a student.
The ID sequence always starts from 1 and increments continuously.


Write a solution to swap the seat id of every two consecutive students.
 If the number of students is odd, the id of the last student is not swapped.
Return the result table ordered by id in ascending order.

The result format is in the following example.



Example 1:

Input:
Seat table:
+----+---------+
| id | student |
+----+---------+
| 1  | Abbot   |
| 2  | Doris   |
| 3  | Emerson |
| 4  | Green   |
| 5  | Jeames  |
+----+---------+
Output:
+----+---------+
| id | student |
+----+---------+
| 1  | Doris   |
| 2  | Abbot   |
| 3  | Green   |
| 4  | Emerson |
| 5  | Jeames  |
+----+---------+
Explanation:
Note that if the number of students is odd, there is no need to change the last one's seat.
 */



/*
 Write a solution to swap the seat id of every two consecutive students.
 If the number of students is odd, the id of the last student is not swapped.
Return the result table ordered by id in ascending order.

 */


select *,
    case
        when id%2 != 0 and id+1 in (select id from seat_626) then id+1
        when id%2 = 0  and id -1 in (select id from seat_626) then id -1
        else id
        end as test, student
from seat_626
;


select *,
       case
           when id%2 != 0 and lead(id) over(order by id asc) in (select id from seat_626) then lead(id) over(order by id asc)
            when id%2 = 0 and lag(id) over(order by id asc) in (select id from seat_626) then lag(id) over(order by id asc)
            else id
            end as test, student

from seat_626;








