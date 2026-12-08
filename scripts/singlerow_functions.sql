-- Lesson 4 and 5
-- Single row functions

-- character functions
-- case conversion function (upper, lower, initcap)
select upper(first_name) from employees;
select lower(first_name) from employees;
select initcap(first_name) from employees;

-- usage
select * from employees where last_name = 'king'; -- case sensitive search
select * from employees where lower(last_name) = 'king'; -- case insensitive search

-- length function (returns the number of characters)
select first_name, length(first_name) from employees;
-- instr function
select first_name, instr(first_name,'a') from employees;
select first_name, instr(lower(first_name),'a') from employees; -- nesting of fuctions
select * from employees where instr(lower(first_name),'a') = 0;
--substr function
select substr(first_name,1,3) from employees;
select substr(first_name,3) from employees; -- ignore the second param and the rest of the string is returned start from 3.
select lower(substr(first_name,1,4))||employee_id from employees; -- create some temp id's

-- padding functions
select first_name, lpad(first_name,20,'*') from employees;
select first_name, lpad(first_name,20,' ') from employees;
select first_name, rpad(first_name,20,'*') from employees;
select first_name, rpad(first_name,20,' ') from employees;

-- trimming functions
select trim('   Oracle Sql  '); -- trims spaces from both ends
select length('   Oracle Sql  '), length(trim('   Oracle Sql  ')); -- proof

select ltrim('***Oracle','*') ; -- trim the left
select rtrim('Oracle***','*') ;-- trim the right

-- concatenation
select concat(first_name, last_name) from employees;
select concat(concat(first_name,' '), last_name) as "Full Name" from employees;

--translate
select translate('12345' , '123', 'abc'); -- character to character mapping
select translate('123453' , '123', 'abc');
select replace('123453' , '123', 'abcd'); -- looks for substring and not character mapping


select length('test') - length(replace(translate('test', 'aeiou','&&&&&'),'&',''));  -- vowels
select length('&&str') - length(replace(translate('&str', 'aeiou','&&&&&'),'&',''));
undefine str;

select first_name, length(first_name) - length(replace(translate(lower(first_name), 'aeiou','&&&&&'),'&','')) Vowels from employees; 
select first_name, length(first_name) - length(replace(translate(first_name, 'aeiouAEIOU','&&&&&'),'&','')) Vowels from employees; 

-- Ascii
select ascii('A');
--chr
select chr(65);

--sound based matching
select * from employees where soundex(last_name) = soundex('Smyth'); -- searches with pronunciation.

--Number functions
-- round function
select round(123.456,2) as dec_round;
select round(123.56,0) as integer_round;
select round(123.56) as integer_round; -- ignored second parameter is considered as zero
select round(123.56,-1) as tens_round;
select round(153.56,-2) as hundreds_round;
select round(salary*commission_pct,-2) from employees where commission_pct is not null;

--truncate function
select trunc(123.4588886,3) as dec_trunc;
select trunc(123.4588886,0) as dec_trunc;
select trunc(123.4588886) as dec_trunc;
select trunc(123.4588886,-1) as tens_trunc;
select trunc(193.4588886,-2) as hundreds_trunc;

--ceil function
select ceil(9.18);
--floor function
select floor(9.18);

-- modulus function
select mod(100,3); -- modulus operator applied i.e. the reminder after division

--absolute function
select abs(10-90);
select 10-89;

--conversion functions
select to_char(998877,'999999.99');
select to_char(salary,'$99999.99') from employees;
select to_char(salary,'$000000.00') from employees; -- add leading zero's
select to_char(salary,'$99,999.99') from employees;
select to_char(salary,'FML99,999.99') from employees; -- local currency symbol
select to_char(salary,'$000,000.00') from employees; -- add leading zero's

-- display negative values
select to_char(-1234,'999999.99MI')MI_Format;
select to_char(-1234,'999999.99PR')PR_Format;
select to_char(-1234,'S999999.99')Sign_Format;

--Date functions
select sysdate; -- servers timezone
select current_date; --clients session time zone
select current_timestamp as server_date, systimestamp as local_date;

select dbtimezone;
select sessiontimezone;

select current_timestamp as server_date, systimestamp as local_date;

--arithmetic operations on dates
select hire_date, trunc((sysdate-hire_date),0) as "#days" from employees;
select hire_date, trunc((sysdate-hire_date),0) as "#days", trunc((sysdate-hire_date)/7) as "#weeks" from employees;

select add_months(sysdate,12);
select next_day(sysdate,'saturday');

select add_months(hire_date,12) as "First_Increment" from employees;

-- date conversion
select to_char(sysdate,'DD'); -- day
select to_char(sysdate,'D'); -- day of week (numeric)
select to_char(sysdate,'Day'); -- day of week
select to_char(sysdate,'Dy'); -- day of week
select to_char(sysdate,'MM'); --Numeric Month
select to_char(sysdate,'MON'); --abbr Month
select to_char(sysdate,'MONTH'); -- Month
select to_char(sysdate,'YYYY'); 
select to_char(sysdate,'YY'); 

select to_char(current_timestamp,'HH-MM');-- (1-12)
select to_char(current_timestamp,'HH-MM AM');-- (1-12)
select to_char(current_timestamp,'HH24-MM'); --(1-23)

select first_name || ' has joined on the ' || to_char(hire_date,'fmDDth Month YYYY') as detail from employees;

--Null Values functions
--NVL
select first_name, salary, nvl(commission_pct,0) as commission from employees;
select first_name || ' earns a total of ' || nvl(salary*commission_pct,salary) as total_pay from employees;
select first_name || ' earns a total of ' || to_char(nvl(salary*commission_pct,salary),'FML99,999.99') as total_pay from employees;

--nvl2
NVL2(expression1, expression2, expression3)
-- If expression1 is NOT NULL ? returns expression2.
-- If expression1 IS NULL ? returns expression3.

select first_name, nvl2(commission_pct,'Eligible','Not Eligible') from employees;
select first_name || nvl2(commission_pct,' is Eligible for Commission',' is Not Eligible for Commission') from employees;

--nullif
--NULLIF(expression1, expression2)
-- If expression1 = expression2 ? Returns NULL.
-- If expression1 <> expression2 ? Returns expression1.
-- to avoid divide by zero
select 10000/0;
select 10000/nullif(0,0);

--coalesce function
--returns the first non null value from the list.
select first_name,salary, coalesce(salary+(salary*commission_pct),salary+200) as Revised from employees;

--case expression
-- if-else in programming

select last_name, job_id, salary,
    case job_id
        when 'IT_PROG' then 1.1*salary
        when 'ST_CLERK' then 1.2*salary
        when 'SA_REP' then 1.3*salary
    else salary
    end
    as Revised_Salary 
    from employees;
    
select last_name, job_id, salary,
    case 
        when salary<5000 then 'Low'
        when salary<10000 then 'AVG'
        when salary<20000 then 'Good'
    else 'Excellent'
    end
    as Salary_Grade 
    from employees;    
    
--decode
select first_name, department_id,decode(department_id,
    10, 'Sales',
    60, 'Admin',
    'other_dept') as Dname
    from employees;








