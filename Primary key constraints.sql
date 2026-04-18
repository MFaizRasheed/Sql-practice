--Primary key Constraint in sql
use faiz;
--Creating table
create table bdata(
   ID int not null Primary key,
   Name varchar(255) not null,
   City varchar(255),
   Salery int 
)
--Inserting of data
insert into bdata(ID,Name,City,Salery)Values('1','Faiz','Lahore','45000');
INSERT INTO bdata(ID, Name, City, Salery) VALUES ('2', 'Ali', 'Karachi', '52000');
Select * from bdata;