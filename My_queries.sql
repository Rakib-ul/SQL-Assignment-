1. 
SELECT FIRST_NAME, LAST_NAME, salary
FROM employee
WHERE salary = (
    SELECT DISTINCT salary 
    FROM employee 
    ORDER BY salary DESC 
    LIMIT 1 OFFSET 1
)
LIMIT 3;

2. 
SELECT MAX(salary) AS Second_Highest_Salary
FROM employee
WHERE salary < (SELECT MAX(salary) FROM employee);

3.
SELECT OPEN_BRANCH_ID, AVG(PENDING_BALANCE) AS Average_Pending_Balance
FROM account
WHERE STATUS = 'ACTIVE'
GROUP BY OPEN_BRANCH_ID
HAVING SUM(PENDING_BALANCE) < 4300;

4.
Pagination is used to divide a large number of records into smaller parts so that data can be displayed page by page. 
This improves readability and performance when handling large tables.

Query:

SELECT * FROM account
ORDER BY ACCOUNT_ID
LIMIT 10 OFFSET 20;

How it works:
    ORDER BY ACCOUNT_ID is used to arrange the records in a fixed order. This is important because pagination requires consistent ordering of data.
    LIMIT 10 means only 10 rows will be returned. This represents the page size.
    OFFSET 20 means the database will skip the first 20 rows before returning data.
    Result: 
        This query returns rows 21 to 30, which represents Page 3 if each page contains 10 records.


5.
SELECT COUNT(DISTINCT OPEN_BRANCH_ID) AS Total_Branches
FROM account;