

#question 1
select*from payments;

select paymentDate, SUM(amount) as totalamount
from payments
group by paymentDate
order by paymentDate desc 
limit 5;

#question 2
select*from customers;
select  customerName,country,  avg(creditLimit) as credit from customers group by customerName,country;


#question 3
select*from orderdetails;

select orderNumber,sum(quantityOrdered*priceEach) totalprice from orderdetails group by orderNumber;
select orderNumber,productCode,sum(quantityOrdered*priceEach) as totals from orderdetails group by orderNumber,productCode;
 
 #final answer for question 3
select orderNumber,productCode, SUM(quantityOrdered) as totalquantity, SUM(quantityOrdered * priceEach) as totalprice
from orderdetails
group by productCode,orderNumber
order by productCode,quantityOrdered;

#question 4
select*from payments;
select checkNumber, max(amount) as maximum
from payments
group by checkNumber;

