--Backup database in sql
use faiz
select * from data
backup database faiz to disk='D:\Backup db\mybackup.bak'