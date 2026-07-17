-- Task 4 Bonus: Total Revenue Summary
-- At the end of the trading period, the owner wants a single figure that shows how much revenue
-- the truck has generated across all recorded orders. This number will be used in their
-- financial summary report, so the result should be returned as a single value named total_revenue.
--
-- The dataset is identical in PostgreSQL — the same business insight can be retrieved.
--
-- Hint: Write a query that uses an aggregate function on the Orders table
-- to sum the total_price across all orders, returning the result as total_revenue.

-- ---------------------------------------------------------------
-- Your thinking process (required)
-- ---------------------------------------------------------------
-- Before writing your query, explain in your own words how you
-- interpreted the task, what data you need, which table(s) are
-- involved, and what SQL concepts you plan to use.
-- Write in English or Thai. Do not skip this step.
--
-- Your thinking:
--หาผลรวมรายได้ต้องใช้ total_price จากออเดอรืทุกรายการเพื่อทำสรุป
--ใช้ total price จากตาราง Orders
--ใช้ Aggregate Function คือ Sum() เพื่อรวมค่าทั้งหมด และ As เพื่อตั้งชื่อผลลัพธ์ว่า total_revenue
--ไม่จำเป็นต้องมี where เพราะ where ใช้กรองข้อมูล เมื่อโจทย์ไม่ระบุเงื่อนไขการกรองข้อมูล ก็จะต้องใช้ข้อมูลทั้งหมดในตาราง Orders

SELECT sum(total_price) as total_revenue
From Orders;