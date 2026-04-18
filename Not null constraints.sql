use faiz;
--Creating of table
--Sql not null constrainsts
create table Empdata(
   ID int not null,
   Name varchar(255) not null,
   City varchar(255),
   Salery int
)
--Inserting of data
insert into Empdata(ID,Name,City,Salery)Values('1','Faiz','Lahore','45000');
INSERT INTO Empdata(ID, Name, City, Salery) VALUES ('2', 'Ali', 'Karachi', '52000');
INSERT INTO Empdata(ID, Name, City, Salery) VALUES ('3', 'Ahmed', 'Islamabad', '60000');
INSERT INTO Empdata(ID, Name, City, Salery) VALUES ('4', 'Sara', 'Lahore', '48000');
INSERT INTO Empdata(ID, Name, City, Salery) VALUES ('5', 'Hassan', 'Peshawar', '55000');
INSERT INTO Empdata(ID, Name, City, Salery) VALUES ('6', 'Ayesha', 'Multan', '47000');
Select * from empdata;
