# SQL-Murder-Mystery
A SQL-based detective project solving the “SQL Murder Mystery” using joins, subqueries, and analytical reasoning. Includes datasets, investigation queries, and final culprit identification.
.

🕵️ SQL Murder Mystery: Who Killed the CEO?
Capstone Project – 21-Day SQL With IDC Challenge

Welcome to my investigation into the mysterious death of the CEO of TechNova Inc., solved entirely using SQL queries.
This project was completed as part of the #SQLWithIDC challenge by Indian Data Club (@indiandataclub) and DPDZero (@DPDzero).

🔍 Project Overview

On October 15, 2025 at 9:00 PM, the CEO was found dead in their office.
To uncover the truth, I analyzed:

🔐 Keycard entry logs

📞 Phone call records

🧾 Employee alibis

🧤 Physical evidence found at the scene

🧑‍💼 Employee roles and departments

Using pure SQL, I pieced together the clues to reveal:

✔️ Who committed the murder
✔️ Where it happened
✔️ When it happened
✔️ How they were caught

🗂️ Database Structure

The investigation uses 5 main tables:

1. employees

Contains employee details (name, department, role)

2. keycard_logs

Tracks room entries & exits

3. calls

Records phone calls made between employees

4. alibis

Contains locations employees claim they were at

5. evidence

All items found at different rooms after the crime

🧠 Investigation Steps

I solved the case using SQL, step-by-step:

🕒 1. Identify who was at the CEO office around 9PM

Used WHERE with time filters + JOIN on employees.

🧾 2. Check who had suspicious or false alibis

Compared claimed location vs actual keycard logs.

📞 3. Analyze calls made around the time of the crime

Filtered calls between 20:40–21:00.

🧤 4. Inspect evidence found in the CEO office

Connected room evidence with key suspects.

🧩 5. Combine ALL findings

Used joins + filters to catch the killer.

🕵️‍♂️ Final Case Solved
killer
David Kumar

Why?

He entered the CEO Office at 20:50–21:00 using his keycard.

He lied in his alibi claiming he was in the Server Room at the same time.

He made suspicious calls right before the murder.

Evidence found in the room matched his movements.

Everything pointed to David Kumar as the murderer.
