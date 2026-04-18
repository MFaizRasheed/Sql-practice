--Create index statement
use faiz
select * from data
create index rec
on data(name)
create index rec2 on data(name,city)
drop index data.rec,data.rec2