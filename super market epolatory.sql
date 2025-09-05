CREATE DATABASE supermarket;
USE supermarket;

SELECT * FROM supermarket.supermarket;

-- 1 display first five row from the dataset

SELECT * FROM supermarket
limit 5;

-- 2 display the last 5 row from the dataset

SELECT * from supermarket
order by `invoice id` desc
limit 5;

-- 3 display random 5 row from the dataset 

SELECT * FROM supermarket 
order by rand() limit 5;

-- 4 display count min max and std values for a column (gross income) in the dataset

select count(`gross income`) as count_gross_income,min(`gross income`)as mingrossincome,max(`gross income`)as maxgrossincome,
std(`gross income`) as stdgrossincome from supermarket;

-- 5 find the num of missing values
SELECT count(*) from supermarket
where `gross income` is null;

-- 6 count the number of occurance of each city
SELECT city, count(city) from supermarket
group by city;

-- 7 find the most frequently used payment method
SELECT payment, count(payment) from supermarket
group by payment;

-- 8 does the cost of goods affect the rating that the customer provides
select cogs,rating from supermarket order by cogs desc;

-- 9 find the most profitable branch as per gross income
SELECT branch, round(sum(`gross income`),2) as total_gross_income from supermarket
group by branch
order by total_gross_income desc;

-- 10 find the most used payment method city wise
select city, sum(case when payment = "Credit card" then 1 else 0 end) as Credit_card,
sum(case when payment = "cash" then 1 else 0 end) as cash,
sum(case when payment = "Ewallet" then 1 else 0 end) as Ewallet from supermarket
group by city;

-- 11 find the product line purchased in the highest quantity
select `product line`, sum(quantity) from supermarket
group by `product line`
order by sum(quantity) desc;

-- 12 display daily sales by day of week
update supermarket set date = str_to_date(date,'%m/%d/%Y');
set sql_safe_updates=1;

select dayname(date),dayofweek(date),round(sum(total),2) as "total sales" from supermarket group by dayname(date),dayofweek(date)
order by dayofweek(date);

-- 13 find the month with the highest sales
select monthname(date) as name,month(date) as month, round(sum(total),2) as total_sale from supermarket
group by name,month
order by total_sale desc;

-- 14 find the time at which sales are highest
select hour(time) as hour, sum(total) as total from supermarket
group by hour
order by total desc; 

-- 15 which gender spend more on average
select gender,round(avg(total),2)as total from supermarket
group by gender order by total desc;




