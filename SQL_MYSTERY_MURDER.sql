# Create a database for the SQL Mystery
CREATE DATABASE sql_murder_mystery;
# Now we have to enter into the database.
USE sql_murder_mystery;
# Show the databases whether it is created or not.
SHOW DATABASES;

# Importing the tables in murder mystery.
-- DROP TABLES if exist
DROP TABLE IF EXISTS employees, keycard_logs, calls, alibis, evidence;

-- Employees Table
CREATE TABLE employees (employee_id INT PRIMARY KEY,name VARCHAR(50),department VARCHAR(50),role VARCHAR(50));

INSERT INTO employees VALUES
(1, 'Alice Johnson', 'Engineering', 'Software Engineer'),
(2, 'Bob Smith', 'HR', 'HR Manager'),
(3, 'Clara Lee', 'Finance', 'Accountant'),
(4, 'David Kumar', 'Engineering', 'DevOps Engineer'),
(5, 'Eva Brown', 'Marketing', 'Marketing Lead'),
(6, 'Frank Li', 'Engineering', 'QA Engineer'),
(7, 'Grace Tan', 'Finance', 'CFO'),
(8, 'Henry Wu', 'Engineering', 'CTO'),
(9, 'Isla Patel', 'Support', 'Customer Support'),
(10, 'Jack Chen', 'HR', 'Recruiter');

-- Keycard Logs Table
CREATE TABLE keycard_logs (log_id INT PRIMARY KEY,employee_id INT,room VARCHAR(50),entry_time TIMESTAMP,exit_time TIMESTAMP);

INSERT INTO keycard_logs VALUES
(1, 1, 'Office', '2025-10-15 08:00', '2025-10-15 12:00'),
(2, 2, 'HR Office', '2025-10-15 08:30', '2025-10-15 17:00'),
(3, 3, 'Finance Office', '2025-10-15 08:45', '2025-10-15 12:30'),
(4, 4, 'Server Room', '2025-10-15 08:50', '2025-10-15 09:10'),
(5, 5, 'Marketing Office', '2025-10-15 09:00', '2025-10-15 17:30'),
(6, 6, 'Office', '2025-10-15 08:30', '2025-10-15 12:30'),
(7, 7, 'Finance Office', '2025-10-15 08:00', '2025-10-15 18:00'),
(8, 8, 'Server Room', '2025-10-15 08:40', '2025-10-15 09:05'),
(9, 9, 'Support Office', '2025-10-15 08:30', '2025-10-15 16:30'),
(10, 10, 'HR Office', '2025-10-15 09:00', '2025-10-15 17:00'),
(11, 4, 'CEO Office', '2025-10-15 20:50', '2025-10-15 21:00');

-- Calls Table
CREATE TABLE calls (call_id INT PRIMARY KEY,caller_id INT,receiver_id INT,call_time TIMESTAMP,duration_sec INT);

INSERT INTO calls VALUES
(1, 4, 1, '2025-10-15 20:55', 45),
(2, 5, 1, '2025-10-15 19:30', 120),
(3, 3, 7, '2025-10-15 14:00', 60),
(4, 2, 10, '2025-10-15 16:30', 30),
(5, 4, 7, '2025-10-15 20:40', 90);

-- Alibis Table
CREATE TABLE alibis (alibi_id INT PRIMARY KEY,employee_id INT,claimed_location VARCHAR(50),claim_time TIMESTAMP);

INSERT INTO alibis VALUES
(1, 1, 'Office', '2025-10-15 20:50'),
(2, 4, 'Server Room', '2025-10-15 20:50'),
(3, 5, 'Marketing Office', '2025-10-15 20:50'),
(4, 6, 'Office', '2025-10-15 20:50');

-- Evidence Table
CREATE TABLE evidence (evidence_id INT PRIMARY KEY,room VARCHAR(50),description VARCHAR(255),found_time TIMESTAMP);

INSERT INTO evidence VALUES
(1, 'CEO Office', 'Fingerprint on desk', '2025-10-15 21:05'),
(2, 'CEO Office', 'Keycard swipe logs mismatch', '2025-10-15 21:10'),
(3, 'Server Room', 'Unusual access pattern', '2025-10-15 21:15');

# Check the tables whether they are inserted or not.
SHOW TABLES;
# Checking the tables data is inserted
SELECT * FROM employees;

/*    Identify who accessed the CEO Office around 9 PM
The murder happened at:
       October 15, 2025, at 9:00 PM (21:00)
       Location: CEO Office
So first, we check keycard logs to see who entered the CEO Office between 20:45 and 21:05.*/ 

select kl.employee_id,e.name,kl.room,kl.entry_time,kl.exit_time from keycard_logs kl
join employees e on kl.employee_id = e.employee_id
where kl.room = 'CEO Office' and kl.entry_time between '2025-10-15 20:45' and '2025-10-15 21:05';

### Now we have to Check if David Kumar’s alibi is TRUE or FALSE
--    David claimed in the alibis table that:
-- 		      He was in the Server Room at 20:50
--    But from keycard_logs, we saw he was actually in the CEO Office at 20:50.

--   SO Let's Check the mismatch by taking as queries.
# Query 1 — What did David claim?

select a.employee_id,e.name,a.claimed_location,a.claim_time from alibis as a
join employees as e on a.employee_id = e.employee_id where a.employee_id = 4;

# Query 2 — Where was David ACTUALLY at 20:50?

select kl.employee_id,e.name,kl.room,kl.entry_time,kl.exit_time from keycard_logs as kl
join employees as e on kl.employee_id = e.employee_id
where kl.employee_id = 4 and '2025-10-15 20:50' between kl.entry_time and kl.exit_time;


/* Conclusion From above two queries we can say: 
			David Kumar lied about his alibi.
			He was NOT in the Server Room — he was inside the CEO Office during the murder.
This makes him the prime suspect.
*/
### We can investigate step by step too.

--      Step-by-Step SQL Investigation
-- 1 Who entered the CEO’s Office close to the time of the murder (9:00 PM)?
SELECT e.employee_id, e.name, k.room, k.entry_time, k.exit_time FROM keycard_logs as k
JOIN employees as e ON k.employee_id = e.employee_id
WHERE k.room = 'CEO Office' AND k.entry_time BETWEEN '2025-10-15 20:40' AND '2025-10-15 21:05';

#            This identifies anyone who accessed the CEO Office near 9 PM.

-- 2.Who claimed to be somewhere else but was not? (Lying about alibi)
-- Now we have to Compare alibi location with actual keycard logs.
SELECT a.employee_id,e.name,a.claimed_location,a.claim_time,k.room AS actual_room,k.entry_time,k.exit_time
FROM alibis as a
JOIN employees as e ON a.employee_id = e.employee_id
LEFT JOIN keycard_logs as k ON a.employee_id = k.employee_id
    AND a.claim_time BETWEEN k.entry_time AND k.exit_time WHERE k.room IS NULL;

# Anyone returned here has a FALSE alibi.

-- 3. Who made or received calls around 20:50–21:00?
SELECT c.call_id,c.caller_id,caller.name AS caller_name,c.receiver_id,receiver.name AS receiver_name,c.call_time,c.duration_sec
FROM calls as c
JOIN employees caller ON c.caller_id = caller.employee_id
JOIN employees receiver ON c.receiver_id = receiver.employee_id
WHERE c.call_time BETWEEN '2025-10-15 20:50' AND '2025-10-15 21:00';

#     This reveals suspicious calls just before the murder.

-- 4. What evidence was found at the crime scene?
SELECT * FROM evidence WHERE room = 'CEO Office';
#      This shows fingerprints, keycard mismatch, etc.

-- 5.Whose movements, alibi, and call activity don’t add up?

-- Here, We combine all red flags in one consolidated check.

SELECT DISTINCT e.employee_id,e.name,'Suspicious Movement/Alibi/Call' AS reason
FROM employees as e
JOIN keycard_logs as k ON e.employee_id = k.employee_id      -- 1. Access to CEO Office near murder
    AND k.room = 'CEO Office'
    AND k.entry_time BETWEEN '2025-10-15 20:40' AND '2025-10-15 21:05'
LEFT JOIN alibis as a ON e.employee_id = a.employee_id       -- 2. Lying about alibi
LEFT JOIN keycard_logs as k2
    ON a.employee_id = k2.employee_id
    AND a.claim_time BETWEEN k2.entry_time AND k2.exit_time WHERE k2.room IS NULL
OR e.employee_id IN (                                       -- 3. Suspicious calls
    SELECT caller_id FROM calls WHERE call_time BETWEEN '2025-10-15 20:50' AND '2025-10-15 21:00');

### This narrows down to one single suspect:
--    David Kumar is the suspected murderer.