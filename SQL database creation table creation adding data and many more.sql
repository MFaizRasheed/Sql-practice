--Access database
use faiz;
--Display all from details
select * from details;
--Display all from details table where age is 15
select * from details where Age=15;
--Display CNIC column from details table where age is 30
select CNIC from details where Age=30;
--Display all from details table where age is greater than 20
select * from details where age>20;
--Making the data in Ascending order
Select * from details order by Age;
--Making data in descending order
Select * from details order by CNIC desc;
--AND operator in sql
Select * from details;
Select * from details where Name='Muhammad Faiz Rasheed' and age='25';
Select * from details where name='Aisha Noor' and age<28;
--OR operator in sql
Select * from details;
Select * from details where name='Altaf' or age='31';
Select * from details where name='Rasheed' or name='Muhammad Faiz Rasheed';
Select * from details where name='Rasheed' or name='Faiz Rasheed';
--NOT operator in sql
Select * from details;
Select * from details where not name='Muhammad Faiz Rasheed' and not name='Rasheed';
Select Name from details where not name='Muhammad Faiz Rasheed' and not name='Rasheed';
--IN operator in sql
Select * from details;
Select * from details where name in('Rasheed','Ali Khan','Fatima Shah');
Select Name from details where age not in(15,30,27);
--BETWEEN operator in sql
Select * from details;
Select * from details where Age between 15 and 25 order by age;
Select Name from details where Age between 15 and 25 order by name;
--LIKE operator in sql
Select * from details;
Select * from details where Name like '_a%';
Select * from details where Name like 'A%';
Select Name from details where name not like '_a%';
--MAX() function in sql
Select * from details;
Select max(Age) as Age from details;
Select max(Name) as Name from details;
Select max(CNIC) as Cnic from details;
Select max(Address) as Address from details;
--Min() function in sql
Select * from details;
Select min(Name) as Name from details;
Select min(CNIC) as Cnic from details;
Select min(Address) as Address from details;
Select min(Age) as Age from details;
--SUM() function in sql
Select Age from details;
Select Sum(Age) as Total_Age from details;
Select Sum(Age) as Total_Age from details where age>25;
--AVG() function in sql
Select Age from details;
Select AVG(Age) as Average_age from details;
Select AVG(Age) as Average_age from details Where age>26;
--Count() function in sql
Select * from details order by age;
Select count(Name) as Name from details;
Select count(Name) as Name from details where age>28;
