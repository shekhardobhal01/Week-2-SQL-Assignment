SHOW DATABASES;

USE Chinook;
SHOW TABLES;

-- Query 1: Find customers from Brazil
SELECT * FROM Customer WHERE Country = 'Brazil';

-- Query 2: Find customers having a support representative
SELECT FirstName, LastName, Email, SupportRepId FROM Customer WHERE SupportRepId IS NOT NULL;

-- Query 3: Display tracks in alphabetical order
SELECT Name, Composer, Milliseconds FROM Track ORDER BY Name ASC;

-- Query 4: Count customers country-wise
SELECT Country, COUNT(*) AS Total_Customers FROM Customer GROUP BY Country ORDER BY Total_Customers DESC;

-- Query 5: Calculate customer-wise invoice statistics
SELECT CustomerId,SUM(Total) AS Total_Spending,AVG(Total) AS Average_Invoice FROM Invoice GROUP BY CustomerId;

-- Query 6: Find customers spending more than 40
SELECT CustomerId, SUM(Total) AS Total_Spending FROM Invoice GROUP BY CustomerId HAVING SUM(Total) > 40;

-- Query 7: Display customers and their invoices
SELECT Customer.FirstName,Customer.LastName,Invoice.InvoiceId,Invoice.Total FROM Customer INNER JOIN Invoice ON Customer.CustomerId = Invoice.CustomerId;

-- Query 8: Display tracks with their album names
SELECT Track.Name AS Track_Name, Album.Title AS Album_Name
FROM Track INNER JOIN Album ON Track.AlbumId = Album.AlbumId;

-- Query 9: Display all customers and their invoices
SELECT Customer.FirstName, Customer.LastName, Invoice.InvoiceId
FROM Customer LEFT JOIN Invoice 
ON Customer.CustomerId = Invoice.CustomerId;

-- Query 10: Find tracks longer than average duration
SELECT 
    Name,
    Milliseconds
FROM Track
WHERE Milliseconds > (SELECT AVG(Milliseconds) FROM Track);


-- SQL Murder Mystery Solution
-- Find the crime scene report

SELECT * FROM crime_scene_report
WHERE date = 20180115
AND type = 'murder'
AND city = 'SQL City';

-- Find the first witness – Morty Schapiro

SELECT * FROM person
WHERE address_street_name = 'Northwestern Dr'
ORDER BY address_number DESC
LIMIT 1;

-- Find the second witness – Annabel
SELECT * FROM person
WHERE name LIKE 'Annabel%'
AND address_street_name = 'Franklin Ave';

-- Read both witness interviews
SELECT * FROM interview
WHERE person_id IN (14887, 16371);
 
-- Find vehicles matching the witness description
SELECT * FROM drivers_license
WHERE plate_number LIKE '%H42W%';

-- Identify the murderer using JOIN
SELECT
    p.id AS person_id,
    p.name AS suspect_name,
    g.id AS gym_membership_id,
    d.plate_number,
    g.membership_status
FROM person p
INNER JOIN get_fit_now_member g
    ON p.id = g.person_id
INNER JOIN drivers_license d
    ON p.license_id = d.id
INNER JOIN get_fit_now_check_in c
    ON g.id = c.membership_id
WHERE g.id LIKE '48Z%'
    AND g.membership_status = 'gold'
    AND c.check_in_date = 20180109
    AND d.plate_number LIKE '%H42W%';
-- Final Culprit: Jeremy Bowers
-- Reason:
-- 1. Witness Morty Schapiro reported a Get Fit Now gym bag.
-- 2. The membership ID started with 48Z and belonged to a gold member.
-- 3. Jeremy Bowers had membership ID 48Z55.
-- 4. He checked into the gym on 9 January 2018.
-- 5. His car registration number 0H42W2 contained H42W,
--    matching the witness's statement.


