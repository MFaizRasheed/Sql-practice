--Check constraints in sql
use faiz
--Create table
create table Fix(
Id int not null primary key,
name varchar(255) not null,
city varchar(255),
salery int check (salery<20000)
)
--Inserting values
insert into fix(id,name,city,salery)Values('1','faiz','lahore','2200')
insert into fix(id,name,city,salery)Values('2','faaizan','lahodjbsjre','18000')
insert into fix(id,name,city,salery)Values('3','farizam','lahoondenre','12000')
--Display all
select * from fix

