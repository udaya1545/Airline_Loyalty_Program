create database airlinedb;

use airlinedb;

select * from Calendar;

select * from Flight;

select * from History;

--Check Loyalty Number is unique
select count (distinct Loyalty_Number) as unique_loyaltynum from History;

--count orphan flight rows 

select count(*) from Flight f
left join History h
on h.Loyalty_Number=f.Loyalty_Number
where f.Loyalty_Number is null;

--find duplicate member-months

select Loyalty_Number, year, month, count(*) as cnt from Flight
group by Loyalty_Number , year, Month
having count(*)>1;


select count(*) as duplicate_MemMonth
from (
		select Loyalty_Number, Year,Month from Flight
		group by Loyalty_Number, Year, Month
		having count(*)>1
)d 

