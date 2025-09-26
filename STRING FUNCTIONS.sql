-- STRING FUNCTIONS

-- CONCAT 
select concat("John"," ","Doe") as full_name

-- CHAR_LENGTH

select char_length("hello") as namelength

-- UPPER AND LOWER

select upper("John") as uppername;
select lower("JoHn") as uppername;

-- REPLACE 
-- REPLACE FORMULA
-- REPLACE ( Main String , what to replace value , replace it with value )

select REPLACE("Hello World", "World" , "SQL") as replaceuse;

-- LEFT , RIGHT , SUBSTRING

select LEFT("Hello World" , 5) as leftpart ;

select RIGHT("Hello World" , 5) as rightpart ;

SELECT substring("Hello World" , 3 , 9) as substr;

-- REVERSE 
SELECT REVERSE("Hello") as revrse;


-- MATH FUNCTION

-- SQRT
select SQRT(100) as val;

-- PI
select PI() as pi_val;

-- SQUARE
select SQUARE(10) as val;

-- ROUND
select ROUND(125.391, 1) as val;

select ROUND(PI(),1) as pi_val;

-- CEILING AND FLOOR 

select ceiling(45.56) as val;

select floor(45.56) as val;

-- DATE FUNCTIONS

-- NOW
select now() as current_date_time;

-- CURDATE 
select curdate() as current_date_time;

-- CURTIME
select curtime() as current_time_;

-- DATE
select DATE('2025-09-26 16:44:52:571') as con_date;


-- EXTRACT
-- MILISECONDS , SECONDS , MINUTE , HOUR , DAY , WEEK , MONTH , QUARTER , YEAR
-- EXTRACT FORMULA
-- EXTRACT ( unit from date )

select extract( microsecond FROM '2025-01-26 16:44:52:571') as MICROSEC;
select extract( SECOND FROM '2025-01-26 16:44:52:571') as SEC;
select extract( MINUTE FROM '2025-01-26 16:44:52:571') as MIN;
select extract( HOUR FROM '2025-01-26 16:44:52:571') as HR;

select extract( DAY FROM '2025-01-26 16:44:52:571') as dy;

select extract( WEEK FROM '2025-01-26 16:44:52:571') as wk;


select extract( QUARTER FROM '2025-01-26 16:44:52:571') as qtr;

