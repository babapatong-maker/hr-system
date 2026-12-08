-- =====================================================================
-- hr-system : บันทึกว่าใครกดอนุมัติ/ไม่อนุมัติใบลา และเมื่อไร
-- วันที่ 2026-12-08
--
-- เพิ่มคอลัมน์ใหม่ 3 คอลัมน์ในตาราง leaves (เป็นค่าว่างได้ทั้งหมด)
-- ไม่แก้ข้อมูลใบลาเดิม — ใบลาเก่าจะเป็น NULL และหน้าเว็บจะแสดง
-- "ไม่ทราบผู้อนุมัติ (ก่อนมีระบบบันทึก)"
--
-- รันได้ใน Supabase > SQL Editor (รันซ้ำได้ ไม่มีผลข้างเคียง)
-- ก่อนรัน SQL นี้ เว็บยังใช้งานได้ปกติ แค่ยังไม่บันทึก/ไม่แสดงผู้อนุมัติ
-- =====================================================================

alter table public.leaves
  add column if not exists approved_by text,
  add column if not exists approved_by_id uuid,
  add column if not exists approved_at timestamptz;

comment on column public.leaves.approved_by is 'ชื่อผู้กดอนุมัติ/ไม่อนุมัติใบลา';
comment on column public.leaves.approved_by_id is 'employees.id ของผู้กดอนุมัติ/ไม่อนุมัติใบลา';
comment on column public.leaves.approved_at is 'วันเวลาที่กดอนุมัติ/ไม่อนุมัติใบลา';

-- ให้ PostgREST รู้จักคอลัมน์ใหม่ทันที
notify pgrst, 'reload schema';
