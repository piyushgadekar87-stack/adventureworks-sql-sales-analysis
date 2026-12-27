use AdventureWorks2012

--a. Get all the details from the person table including email ID, phone 
--number and phone number type 

--select * from Person.EmailAddress
--select * from Person.PersonPhone
--select * from Person.PhoneNumberType

select e.EmailAddressId,p.PhoneNumber 
from Person.EmailAddress as e
left join Person.PersonPhone as p
on (e.BusinessEntityID=p.BusinessEntityID);

--b. Get the details of the sales header order made in May 2011 
select * from Sales.SalesOrderHeader
where OrderDate between '2011-05-01' and '2011-05-31';

--c. Get the details of the sales details order made in the month of May 2011
select d.*,h.*
from Sales.SalesOrderDetail as d
left join Sales.SalesOrderHeader as h
on (d.SalesOrderID=h.SalesOrderID)
where OrderDate between '2011-05-01' and '2011-05-31';

--d. Get the total sales made in May 2011   
select sum(Totaldue) as Total_sales_May 
from sales.SalesOrderHeader 
where year(OrderDate)=2011 and MONTH(OrderDate)=5;

--e.Get the total sales made in the year 2011 by month order by increasing sales 
select sum(Totaldue) as Total_sales_2011,month(OrderDate) as sales_month
from sales.SalesOrderHeader 
where year(OrderDate)=2011 
group by month(OrderDate)
order by Total_sales_2011; 


--select * from Person.Person
--select * from Sales.Customer
--select* from Sales.SalesOrderHeader

--f. Get the total sales made to the customer with FirstName='Gustavo' and LastName ='Achong' 
select p.Firstname,p.Lastname,sum(soh.TotalDue) as total_sales
from Sales.SalesOrderHeader as soh 
left join sales.customer as c
on (soh.CustomerID=c.CustomerID)
left join Person.Person as p
on (c.PersonID=p.BusinessEntityID)
where p.FirstName='Gustavo' and LastName='Achong'
group by p.FirstName,p.LastName;




