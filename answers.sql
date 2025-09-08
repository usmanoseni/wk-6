-- Quary to use database 
USE Salesdb;

/*
SQL query to get the firstName, lastName, email, and officeCode of all employees.
Use an INNER JOIN to combine the employees table with the offices table using the officeCode column.
*/

SELECT 
	e.firstName, 
    e.lastName, 
    e.email,
    o.officeCode
FROM employees e INNER JOIN offices o USING(officecode);

/*
SQL query to get the productName, productVendor, and productLine from the products table.
Use a LEFT JOIN to combine the products table with the productlines table using the productLine column.
*/

SELECT 
	P.productName, 
    P.productVendor,
    Pl.productLine
FROM 
	products P LEFT JOIN productlines Pl on P.productline = Pl.productline;

/*
SQL query to retrieve the orderDate, shippedDate, status, and customerNumber for the first 10 orders.
Use a RIGHT JOIN to combine the customers table with the orders table using the customerNumber column.
*/

SELECT 
	orderDate, 
    shippedDate, 
    status, 
    c.customerNumber
FROM 
	customers c RIGHT JOIN orders USING(customernumber) LIMIT 10;
