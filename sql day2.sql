create database day2;
use day2;
CREATE TABLE patient (
    pid INT,
    fname VARCHAR(50),
    lname VARCHAR(50),
    age INT,
    bg VARCHAR(10)
);

INSERT INTO patient (pid, fname, lname, age, bg) VALUES
(1, 'madhava', 'reddy', 45, 'o+ve'),
(2, 'abhinav', 'bandra', 45, 'o-ve'),
(4, 'hari', 'kiran', 60, 'b-ve'),
(3, 'madhava', 'kiran', 52, 'o+ve'),
(5, 'veena', 'kumari', 42, NULL),
(6, 'k_iran', 'kumar', 39, 'b-ve'),
(2, 'abhinav', 'bandra', 45, 'o-ve'),
(7, 'mahes%h', 'nambootri', 36, 'b+ve'),
(8, 'rahul', 'kumar', 46, 'b-ve'),
(9, 'bharat', 'kumar', 56, 'b-ve');

select * from patient;

select concat(fname,lname) as "full name",age from patient;
select concat(fname,lname) as "full name",age from patient order by age desc;
select concat(fname,lname) as "full name",age from patient order by age asc;
select distinct  * from patient;
select concat(fname,lname) as "full name",age from patient limit 3;
select concat(fname,lname) as "full name",age from patient limit 3,5;
select concat(fname,lname,"'s id is" ,pid,"and age is",age,"blood group",bg) as "emp ddetails" from patient;
select avg(age) as "average" from patient;
select max(age) as "max" from patient;
select min(age) as "min" from patient;
select sum(age) as "sum" from patient;
select distinct fname,age from patient order by age desc limit 6 ;
select * from patient where fname like 'a%';
select * from patient where fname like '%a';
select * from patient where fname like '--a%';
select * from patient where fname like 'a%a';
select * from patient where fname like '%a-';
select * from patient where fname like '%a%' order by bg desc ;
select bg from patient group by bg;
select 1,2 from patient group by 1,2;
select bg, count(*) as'count' from patient group by bg;
SELECT bg, COUNT(*) FROM patient GROUP BY bg;
select p1.* from patient p1 where 0=( select count(distinct(p2.pid)) from patient p2 where p2.age>p1.age) 

 