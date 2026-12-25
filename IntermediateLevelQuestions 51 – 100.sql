-- Find films where the description contains the keyword 'Drama' and rating is 'G'.  
use mavenmovies;
select description,rating from film where description like '%Drama%%' and rating = 'G';

--52. Select customers whose first_name starts with 'J' and last_name starts with 'M'.
select first_name,last_name from customer where first_name like 'J%' and last_name like '%M';

--53. Retrieve payments made between '2005-05-01' and '2005-06-01'.  
select payment_date from payment where payment_date between  '2005-05-01' and '2005-06-01';

--54. Find actors whose last name is 'BERRY', 'WILLIAMS', or 'PENN'. 
select last_name from actor where last_name in ('BERRY', 'WILLIAMS', 'PENN');

--55. Retrieve films that have a rental_duration of 3, 5, or 7 days.  
SELECT rental_duration FROM film WHERE rental_duration IN (3, 5, 7); 

--56. Find addresses located in districts starting with 'Texas' or 'Alberta'. 
select district from address where district like ('Texas%') or district like ('Alberta%');

--57. List film titles that start with 'AC' or end with 'A'.
select title from film where title like 'AC%' or title like '%A';


--58. Find  active customers assigned to store_id 1 with an address_id less than 100.
SELECT * FROM customer WHERE store_id = 1 AND active = 1 AND address_id < 100;

--59. Retrieve all payments where the amount is NOT in (0.99, 2.99, 4.99). 
select amount from payment where amount not in (0.99, 2.99, 4.99);

--60. Get the titles of films whose description starts with 'A Thoughtful'.
select title,description from film where description like 'A Thoughtful%';


--61. List actors whose first_name has exactly 4 letters. 
select trim(first_name) as first_name from actor where first_name like '____';

--62. Retrieve all rentals where return_date is NULL (films not yet returned).
select return_date from rental where return_date is null;

--63. Find all customers where first_name equals 'SUSAN' or last_name equals 'WILSON'.
select first_name,last_name from customer where first_name ='SUSAN' or last_name = 'WILSON';


--64. Find films where the title contains the word 'DOG' or 'CAT'.
select title from film where title like '%DOG%' or  title like '%CAT';

--65. Retrieve actor awards where awards contain both 'Emmy' and 'Oscar'. 

select awards from actor_award where awards like '%Emmy%' and awards like '%Oscar%';


--66. List cities with country_id between 10 and 20 sorted by city name. 
select city_id,city from city where country_id between 10 and 20 order by city asc;

--67. Select all films where rental_rate is greater than 2.99 and replacement_cost is greater than 20.00.
select rental_rate,replacement_cost from film where rental_rate > 2.99 and  replacement_cost >20.00;

--68. Retrieve addresses where phone numbers start with '10' or '44'. 
select phone from address where phone like '10%' or phone like '44%';

--69. Find film titles that contain a double letter (e.g., 'GOLDFINGER', 'BULL').  
SELECT title FROM film WHERE  title LIKE '%jj%'
   OR title LIKE '%kk%'
   OR title LIKE '%ll%'
   OR title LIKE '%mm%'
   OR title LIKE '%nn%'
   OR title LIKE '%oo%'
   OR title LIKE '%pp%'
   OR title LIKE '%qq%'
   OR title LIKE '%rr%'
   OR title LIKE '%ss%'
   OR title LIKE '%tt%'
   OR title LIKE '%uu%'
   OR title LIKE '%vv%'
   OR title LIKE '%ww%'
   OR title LIKE '%xx%'
   OR title LIKE '%yy%'
   OR title LIKE '%zz%';

--70. List customers whose ID is an even number and are registered at store 1.  
select customer_id,store_id from customer where customer_id %2=0 and store_id =1;

--71. Get  payments made on a weekend (Saturday or Sunday).  
select payment_date from payment where day(payment_date) in (01,07);

--72. Select actors whose first_name starts with 'C' and last_name does NOT start with 'A'. 
select first_name,last_name from actor where first_name like 'C%' and last_name not like 'A%';

--73. Find films with a length of 180 minutes or more, ordered by title. 
select title,length from film where length >180 order by title asc;

--74. Find customer IDs who paid an amount greater than 10.00 in a single transaction.
SELECT DISTINCT customer_id,amount FROM payment WHERE amount > 10.00;

--75. Retrieve all categories where category_id is greater than 10. 
select category_id from category where category_id >10;

--76. List all films where release_year is not equal to 2006.
select * from film where year(release_year) != 2006

--77. Find all addresses with a postal_code containing exactly 5 digits.  
select * from address where postal_code like '_____';

--78. Retrieve all staff members who have a email address configured.  
select * from staff where email != '';


--79. Get all unique district values from the address table that are not empty. 
select distinct district from address where district != ''


--80. Select all films that contain both 'Trailers' and 'Behind the Scenes' in special_features.  
select * from film where special_features like  '%Trailers%' and  special_features like  '%Behind the Scenes%';

--81. Find all rentals that occurred between 12:00 AM and 06:00 AM on any date. 
SELECT datepart(hour,rental_date) FROM rental WHERE datepart(hour,rental_date) BETWEEN 0 AND 5; 

--82. Select all actors where actor_id is between 50 and 100, ordered by last_name. 
select * from actor where actor_id between 50 and 100 order by last_name asc;

--83. Retrieve film titles that do NOT contain the letter 'E'.  
select * from film where title not like '%E%';

--84. Find all payments where payment_date fell in the year 2006.  
select * from payment where year(payment_date) =2006;

--85. List all distinct store IDs present in the inventory table.  
select distinct store_id from inventory ;

--86. Find all customers where email does not contain their first_name.  
select * from customer where email not like concat('%',lower(first_name),'%');

--87. Select all actor awards given to actors who do not have an actor_id linked (actor_id IS NULL).  
select * from actor where actor_id is null;

--88. Get all cities where the name ends with 'ton' or 'ville'.  
select * from city where city like '%ton' or city like '%ville';


--89. List all films sorted by title length ascending.  
select * from film order by title asc,length asc;

--90. Retrieve  customer records sorted by create_date descending, limiting to 15 records. 
select top 15 create_date from customer order by create_date desc

--91. Find all films where rental_duration is an odd number.  
select * from film where rental_duration %2 !=0

--92. Get all payments processed by staff_id 2 where the amount was less than 2.00.  
select * from payment where staff_id =2 and amount <2.00;

--93. Select all unique rating values for films longer than 150 minutes.
select distinct rating from film where length > 150;
--94. Find all actors whose first_name contains 'JOHN' or 'JOHNNY'.  
select * from actor where first_name like '%JOHN%' and  first_name like '%JOHNNY%';

--95. Retrieve all addresses in city_id 300, 400, or 500.  
select * from address where city_id in (300,400,500);

--96. Select all films where the ratio of replacement_cost to rental_rate is greater than 10.
SELECT title, rental_rate, replacement_cost, (replacement_cost / rental_rate) AS cost_ratio  
FROM film WHERE (replacement_cost / rental_rate) > 10;


--97. Get all inventory items belonging to store_id 1 with film_id less than 50. 
select * from inventory WHERE store_id =1 and film_id <50;

--98. List all awards from actor_award where the award list starts with 'Oscar'.  
select * from actor_award where awards like '%Oscar';

--99. Retrieve all active customers sorted by last_name ascending and first_name ascending.
select * from actor_award order by last_name asc, first_name asc;

--100. 
--Find all films where description contains both 'Moose' and 'Squirrel'. 
select * from film where description like '%Moose%' and  description like '%Squirrel%';