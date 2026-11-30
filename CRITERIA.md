# เกณฑ์การแปลงข้อมูล (Transform criteria)

## ชั้น staging

| โมเดล | กติกาการแปลงเฉพาะตาราง | คีย์ที่ต้องไม่ซ้ำ | จำนวนแถว |
| --- | --- | --- | --- |
| `stg_customers` | `id` -> `customer_id` · ตัดแถวที่ซ้ำกันทั้งแถวออก | `customer_id` | 29 |
| `stg_employees` | `id` -> `employee_id` | `employee_id` | 9 |
| `stg_suppliers` | `id` -> `supplier_id` · `company` -> `supplier_name` | `supplier_id` | 10 |
| `stg_shippers` | `id` -> `shipper_id` · `company` -> `shipper_name` | `shipper_id` | 3 |
| `stg_products` | `id` -> `product_id` · `supplier_ids` ที่มีหลายตัวคั่นด้วย `;` ให้เลือกตัวแรกเป็น `supplier_id` · `discontinued` เป็น `boolean` · หมวด `'Dairy Products'` | `product_id` | 45 |
| `stg_orders` | เพิ่ม `source_system = 'current'` · `id` -> `order_id` · คอลัมน์วันที่ (`order_date`, `shipped_date`, `paid_date`) เป็นข้อความรูป `เดือน/วัน/ปี` ให้แปลงเป็น `date` · `status_id` -> `status` | `order_id` | 48 |
| `stg_order_details` | เพิ่ม `source_system = 'current'` · `id` -> `order_detail_id` · `date_allocated` เป็น `date` | `order_detail_id` | 58 |
| `stg_legacy_orders` | เพิ่ม `source_system = 'legacy'` · คอลัมน์วันที่เป็นรูป `ปี-เดือน-วัน` อยู่แล้ว | `order_id` | 830 |
| `stg_legacy_order_details` | เพิ่ม `source_system = 'legacy'` | `order_detail_id` | 2,155 |
