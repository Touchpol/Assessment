-- Task 3: Staff Performance Review
-- At the end of the month, the owner wants to reward the hardest-working cashiers.
-- To decide fairly, they want to see how many orders each staff member has processed,
-- with the busiest staff member appearing at the top of the list.
--
-- Hint: Write a query to find the total number of orders processed by each staff member.
-- The result should show the staff member's full name (concatenated) and their total order count,
-- ordered by the count in descending order.

-- Bonus: The dataset is identical in the MongoDB database, meaning the same business insight can be retrieved.
-- Write the equivalent query for MongoDB. See query_task3_bonus.mongodb.js

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
--ต้องหาจำนวนออเดอร์รวมของพนักงานแต่ละคนโดยข้อมูลพนักงานอยู่ในตาราง staff และข้อมูลออเดอรือยู่ในตาราง order
--ใช้ concat เพื่อรวม first_name, last_name ให้เป็น full_name
--ใช้ count เพื่อนับจำนวนทั้งหมดที่แต่ละคนจัดการ
--ใช้JOINเพื่อเชื่อมสองข้อมูล (join___on___)
--ใช้ group by โดย staff_id เพื่อจัดกลุ่มพนักงานแต่ละคน
--ใช้ order by ร่วมกับDESC เพื่อเรียงลำดับออเดอร์จากมากไปน้อย(เรียงจากออเด้อสูงสุด)
--count in descending order = ต้องใช้ DESC

SELECT CONCAT(staff.first_name, ' ', staff.last_name) as Full_Name , count(orders.order_id) as total_order from staff
FULL OUTER JOIN orders ON staff.staff_id = orders.staff_id
GROUP BY staff.staff_id
ORDER BY total_order DESC