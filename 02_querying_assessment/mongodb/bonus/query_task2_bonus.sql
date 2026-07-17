-- Task 2 Bonus: Shift Activity Report
-- Jane Doe has an upcoming performance review and the manager wants to look at her order history
-- ahead of the meeting. They only need to see when each order was placed and what it was worth —
-- no other details are required for this particular review.
--
-- The dataset is identical in PostgreSQL — the same business insight can be retrieved.
--
-- Hint: Write a query to find the order_date and total_price from the Orders table
-- for all orders handled by Jane Doe. You will need to join with the Staff table
-- to filter by the staff member's name.

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
--ดึงประวัติวันที่ (order_date) และมูลค่ารวม (tota_price) ของ Jane Doe เป็นผู้ดูแล
--ใช้ order_date และ total price จากตาราง Orders และ first_name กับ last_name จากตาราง Staff
-- ใช้ join เชื่อมตาราง Orders และ Staff
-- ใช้ where กรองข้อมูลให้เหลือแค่ของ Jane Doe

select Orders.order_date, Orders.total_price
from Orders
Join Staff ON Orders.staff_id = Staff.staff_id
where Staff.first_name = 'Jane' and Staff.last_name = 'Doe';
