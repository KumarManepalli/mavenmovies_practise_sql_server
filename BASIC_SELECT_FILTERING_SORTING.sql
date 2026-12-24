use mavenmovies;
--1. Select all columns from the actor table
select * from actor;

--2. Retrieve only the first_name and last_name of all actors from the actor table.  
select first_name,last_name from actor;

--3. Find all distinct movie ratings available in the film table. 
select distinct(rating) as movie_rating from film;

--4. Display all records from the customer table where the customer is active (active = 1).  
select * from customer where active=1;

--5. List all films with a rental_rate equal to 0.99.  
select * from film where rental_rate=0.99;

--6. Find all films with a rental_duration greater than 5 days.
select * from film where rental_duration > 5;

--7. List all customers registered under store_id 2.
select * from customer where store_id =2;

--8. Find all payments where the payment amount is greater than 5.00.
select * from payment where amount > 5.00;

--9. Get the titles and lengths of all films that are longer than 120 minutes.
select title,length from film where length >120;

--10. Find all actors whose first_name is 'PENELOPE'.
select * from actor where first_name = 'PENELOPE';

--11. Retrieve all countries from the country table arranged alphabetically.
SELECT * from country order by country asc;

--12. Find all cities located in country_id 44.  
select * from city where country_id =44;

--13. Get all rental records where the staff_id is 1.  
select * from rental where staff_id =1;

--14. Retrieve all category names from the category table. 
select name from category;
--15. Select the top 10 longest films from the film table. 
SELECT top 10 title, length
FROM film
ORDER BY length DESC;
--16. Find all actors with the last name 'DAVIS'.  
select * from actor where last_name = 'DAVIS';

--17. Find all films rated 'PG-13'.
select * from film where rating = 'PG-13';

--18. List all payments processed on or after '2005-07-01'.  
select * from payment where payment_date >= '2005-07-01';

--19. Find all addresses located in the district of 'California'.
select * from address where district ='california';

--20. Display the title and replacement cost of films with a replacement_cost under 15.00.
select title,replacement_cost from film where replacement_cost < 15.00;

--21. Select all customers whose last name starts with the letter 'A'.
select * from customer where last_name like 'A%';

--22. Find all films with a rental_rate between 2.99 and 4.99.
select * from film where rental_rate between 2.99 and 4.99;

--23. Find all actors whose first_name contains the letter 'A'.  
select * from actor where first_name like '%A%';

--24. List all inactive customers from the customer table.  
select * from customer where active=0;

--25. Retrieve the first 5 records from the payment table sorted by payment_date descending. 
select top 5 * from payment order by payment_date desc;

--26. Select all languages supported in the language table. 
select name from language

--27. Find all films where special_features includes 'Deleted Scenes'.
select * from film where special_features like '%Deleted Scenes%';

--28. List all addresses where address2 is NULL or empty. 
select address from address where address is null;

--29. Find all customer IDs who rented inventory on staff member 2's shift.
select table_name from INFORMATION_SCHEMA.tables;
select distinct customer_id from rental where staff_id =2 ;

--30. Retrieve all awards listed in the actor_award table.  
select * from actor_award

--31. Find all advisors from the advisor table who are current chairmen (is_chairmain = 1).
select * from advisor where is_chairmain = 1;

--32. Find all investors listed in the investor table.
select * from investor

--33. Display film titles and lengths where length is between 60 and 90 minutes.
select title,length from film where length between 60 and 90;

--34. Find all actors whose last_name ends with 'SON'.  
select * from actor where last_name like '%SON';


--35. Select all staff members who are currently active.  
select * from staff where active=1;

--36. List all unique postal_code values from the address table. 
select distinct postal_code from address;

--37. Find all films rated either 'G' or 'PG'.
select * from film where rating in ('G','PG');

--38. Get the list of payments where rental_id is NULL. 
select * from payment where rental_id is null;

--39. List the top 20 most expensive films based on replacement_cost.
select top 20 replacement_cost from film order by replacement_cost desc;

--40. Select all actors whose actor_id is less than or equal to 30.  
select * from actor where actor_id <= 30;

--41. Display titles of films that do not have a rating of 'R'.
select title,rating from film where rating != 'R';

--42. List all customer email addresses ending in @sakilacustomer.org.  
select email from customer where email like '%sakilacustomer.org';

--43. Find all rentals created in the month of May. 
select * from rental where month(rental_date) = 5;

--44. Retrieve all addresses where postal_code is not null.  
select * from address where postal_code is not null and postal_code != '';

--45. Find all films where the title consists of exactly one word.
select title from film where title like '%%';

--46. List all films sorted by length ascending and rental_rate descending.
select length,rental_rate from film order by length asc,rental_rate desc;

--47. Find all actors where first_name equals last_name.  
select * from actor where first_name = last_name;

--48. Retrieve store details where manager_staff_id is 2.
select * from store where manager_staff_id =2;

--49. Select all cities whose name contains a space.  
select * from city where city like '% %';

--50. Display payment details where amount is an exact integer value (e.g., 2.00, 3.00). 
SELECT * FROM payment WHERE MOD(amount, 1) = 0;