**PlatinumRx – Data Analyst Assignment**

This repository contains my complete submission for the PlatinumRx Data Analyst Assignment, covering SQL proficiency, spreadsheet analysis, and Python scripting.

🧩 1. SQL Tasks
Hotel Management System (Part A)

Created schema and inserted test data.

Implemented queries to fetch:
✔ Last booked room
✔ Billing for Nov 2021
✔ Bills above 1000
✔ Most/least ordered items per month using window functions
✔ Second highest bill using ranking

Clinic Management System (Part B)

Created schema and added 15+ records per table.

Wrote queries for:
✔ Revenue by sales channel
✔ Top 10 customers
✔ Month-wise revenue, expense & profit
✔ Most profitable clinic (per city, per month)
✔ Second least profitable clinic (per state, per month)

All SQL is written for PostgreSQL.

🧮 2. Spreadsheet Tasks

Workbook: Ticket_Analysis.xlsx

Task 1 – Populate ticket_created_at in feedbacks

Used cms_id as the matching key.

Applied INDEX-MATCH / VLOOKUP to pull created_at from the ticket sheet.

Task 2 – Time-Based Ticket Analysis

Added helper columns in the ticket sheet:

created_date = INT(created_at)

closed_date = INT(closed_at)

created_hour = HOUR(created_at)

closed_hour = HOUR(closed_at)

Same Day Flag → 1 if created & closed on same day

Same Hour Flag → 1 if created & closed same hour of same day

Final Output

Used Pivot Table to generate outlet-wise counts:

Tickets closed on same day

Tickets closed in same hour

🐍 3. Python Tasks
Script 1 — Time Conversion (01_Time_Converter.py)

Converts total minutes into X hrs Y minutes using integer division and modulo.

Script 2 — Remove Duplicate Characters (02_Remove_Duplicates.py)

Loops through each character and builds a string with unique characters only.

These tasks demonstrate Python basics: loops, string manipulation, and formatting.

🎯 Summary

This assignment covers core data analyst skills:

SQL: Joins, aggregations, groupings, window functions, and complex filtering

Excel: Lookups, date/time processing, helper columns, Pivot Tables

Python: Logic building, arithmetic operations, and string handling

All components are modular, reproducible, and organized for easy review.

📬 Contact

Name: Pavan Kalyan

LinkedIn: https://www.linkedin.com/in/pavanmusham/
