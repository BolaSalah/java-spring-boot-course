--1. Find all employee where the emp_id is within a certain range  100  and  105.
SELECT * FROM EMPLOYEES WHERE EMPLOYEE_ID >=100 AND EMPLOYEE_ID <=105 ;
-- OR  --
SELECT * FROM EMPLOYEES WHERE EMPLOYEE_ID BETWEEN 100 AND 105 ;

------------------------------------------------------------------------------------------

--2. Find all employee that belong to a specific set of emp_id  151 , 152, 153, 154 , 155.
SELECT * FROM EMPLOYEES WHERE EMPLOYEE_ID IN ( 151 , 152, 153, 154 , 155);

------------------------------------------------------------------------------------------

--3. Retrieve all employee where the employee first_name starts with the letter 'P' OR 'p'
SELECT * FROM EMPLOYEES WHERE UPPER(FIRST_NAME) LIKE 'P%';

------------------------------------------------------------------------------------------

--4. Retrieve all employee where the employee first_name end with the letter 'A' OR 'a'
SELECT * FROM EMPLOYEES WHERE LOWER(FIRST_NAME) LIKE '%a';

------------------------------------------------------------------------------------------

--5. Retrieve all employee where the employee first_name with the letter 'A' OR 'a'
SELECT * FROM EMPLOYEES WHERE LOWER(FIRST_NAME) LIKE '%a%';

------------------------------------------------------------------------------------------

--6. Retrieve all employee where the employee first_name  third char with the letter 'e' OR 'E'
SELECT * FROM EMPLOYEES WHERE LOWER(FIRST_NAME) LIKE '__e%';

------------------------------------------------------------------------------------------

--7. Retrieve all employees who don't have a manager assigned (i.e., manager_id is NULL).
SELECT * FROM EMPLOYEES WHERE MANAGER_ID IS null;

------------------------------------------------------------------------------------------

--8. Find all employees who have a manager assigned.
SELECT * FROM EMPLOYEES WHERE MANAGER_ID IS NOT NULL;

------------------------------------------------------------------------------------------

--9. Insert a new employee without assigning a manager (NULL value for manager_id).
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, job_id, salary, COMMISSION_PCT, manager_id)
VALUES (20, 'Omar', 'Hassan', 'O_HASSAN', DATE '2026-12-25', 'IT_PROG', 9000, NULL, NULL);
COMMIT;
------------------------------------------------------------------------------------------

--10. Find all employees who work either in the 'AD_VP' JOB_ID or the 'IT_PROG' JOB_ID.
SELECT * FROM EMPLOYEES WHERE JOB_ID = 'AD_VP' OR JOB_ID = 'IT_PROG';
-- OR  -- 
SELECT * FROM EMPLOYEES WHERE JOB_ID IN ('AD_VP', 'IT_PROG');

------------------------------------------------------------------------------------------

--11. Retrieve all employees sorted by their last_name in ascending order.
SELECT * FROM EMPLOYEES ORDER BY LAST_NAME ASC;

------------------------------------------------------------------------------------------

--12. Retrieve all employees sorted by their hire_date in descending order.
SELECT * FROM EMPLOYEES ORDER BY hire_date DESC;

------------------------------------------------------------------------------------------

--13. Sort employees first by department in ascending order and then by salary in descending order within each department_id.
SELECT * FROM EMPLOYEES ORDER BY department_ID ASC, salary DESC;

------------------------------------------------------------------------------------------

--14. Retrieve all employees with their last_name in lowercase
SELECT LOWER(LAST_NAME) AS last_name_lower FROM EMPLOYEES;

------------------------------------------------------------------------------------------

--15. Retrieve all employees with their first_name in uppercase.
SELECT UPPER(first_name) AS first_name_upper FROM EMPLOYEES;

------------------------------------------------------------------------------------------

--16. Retrieve all employees with their first_name and last_name in title case (first letter capitalized).
SELECT INITCAP(first_name) AS first_name_title,
       INITCAP(last_name)  AS last_name_title FROM EMPLOYEES;

------------------------------------------------------------------------------------------

--17. Find employees whose last_name is 'smith', regardless of the case.
SELECT * FROM EMPLOYEES WHERE UPPER(LAST_NAME)='SMITH';
