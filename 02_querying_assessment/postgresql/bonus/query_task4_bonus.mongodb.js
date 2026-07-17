// Task 4 Bonus: Supplier Dependency Check
// The manager has just heard that 'Freshest Farm Produce' may be delayed on their next delivery.
// Before deciding whether to source from an alternative supplier, they need to know exactly
// which ingredients depend on that supplier, so they can assess the impact on the menu.
//
// The dataset is identical in MongoDB — the same business insight can be retrieved.
//
// Hint: In the ingredients collection, supplier references are stored as ObjectIds rather than names.
// Use an aggregation pipeline with $lookup to join the ingredients collection with the suppliers
// collection, then filter where the supplier name is 'Freshest Farm Produce' and return
// only the ingredient names.

// ---------------------------------------------------------------
// Your thinking process (required)
// ---------------------------------------------------------------
// Before writing your query, explain in your own words how you
// interpreted the task, what data you need, which collection(s)
// are involved, and what MongoDB concepts you plan to use.
// Write in English or Thai. Do not skip this step.
//
// Your thinking:
//-หาชื่อวัตถุดิบที่ซื้อมาจาก supplier ชื่อ Freshest Farm Produce ต้องใช้ ingredients
//-เพื่อสรุปผลข้อมูลต้องใช้ db._____.aggregate([]) (อ้างอิงจากquery-cheat-sheet บรรทัก232-246)
//-$lookup=ใช้เชื่อมข้อมูลระหว่าง ingredients และ suppliers
//-$unwind=ใช้แปลงชุดข้อมูล(Array)ที่ได้จาก lookup เป็น object ปกติ
//-$match=ใช้กรองหาเฉพาะตัวแปรที่กำหนด
//-$project=ใช้แสดงผลเฉพาะชื่อวัตถุดิบที่ต้องการหา

use("chrome-burger-db");
db.ingredients.aggregate([
    {$lookup: {
        from: "suppliers",
        localField: "supplier_id",
        foreignField: "_id",
        as: "supplier_details"
    }},
    {$unwind:
        "$supplier_details"
    },
    {$match: {
        "supplier_details.name":"Freshest Farm Produce"
    }},
    {$project:{_id:0, name:1}}
]);