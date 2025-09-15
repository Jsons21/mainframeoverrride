@@ -47,6 +47,7 @@

--STEP 5-- There will only be one EmptyStack employee with a forum account. Use their credentials
--   to access `node mainframe`, which will output a new `sql` file for you to run.
 --\q before using node--
--\d emptystack_accounts
-- SELECT username, password FROM emptystack_accounts WHERE first_name = 'Andrew' and last_name = 'Steele';
--results below:
@@ -61,6 +62,40 @@
--\d emptystack_messages
--select id, "from" ,subject, body from emptystack_messages where body ilike '%taxi%' or body
--ilike '%self-driving%' or body ilike '%self driving%';
--results below:

-- id   |     from     |   subject    |                            body                            
--------+--------------+--------------+------------------------------------------------------------
--LidWj | your-boss-99 | Project TAXI | Deploy Project TAXI by end of week. We need this out ASAP.
--LidWj | your-boss-99 | Project TAXI | Deploy Project TAXI by end of week. We need this out ASAP.

--STEP 7-- Get the credentials for the admin account from `emptystack_accounts`.
--\d
--select username, password, first_name, last_name from emptystack_accounts where username='your-boss-99';
--results below--

----username   |    password    | first_name | last_name 
---------------+----------------+------------+-----------
--your-boss-99 | notagaincarter | Skylar     | Singer

--STEP 8-- Get the ID of the project from `emptystack_projects`
--\d
--select id, code from emptystack_projects where code ilike '%taxi%';
--results below:

----- id    | code 
------------+------
-- DczE0v2b | TAXI

--STEP 9-- Use that information to stop the project: `node mainframe -stop`!
--\q
--Username: your-boss-99
--Password: notagaincarter
--Welcome, your-boss-99.
--Project ID: DczE0v2b
--Initiating project shutdown sequence...
--5...
--4...
--3...
--2...
--1...
--Project shutdown complete.