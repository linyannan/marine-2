# AgriPredict AI: Phase 1 (โครงสร้างพื้นฐาน)

## เปิดใช้งาน (ต้องมี Docker)
1. คัดลอก `.env.example` เป็น `.env` แล้วเปลี่ยนรหัสผ่าน
2. `docker compose up --build`
3. หน้าเว็บ http://localhost:3000 และเอกสาร API http://localhost:8000/docs

ทดสอบ backend: `cd backend && pip install -r requirements.txt && pytest`

## รายงาน Phase 1
- ฟังก์ชัน: `GET /api/v1/health`, หน้าสถานะระบบ (มีสถานะกำลังโหลดและข้อผิดพลาด)
- ไฟล์: `backend/`, `frontend/`, `docker-compose.yml`
- ฐานข้อมูล: migration `0001` เปิด PostGIS และ TimescaleDB (ยังไม่มีตาราง)
- ทดสอบแล้ว: pytest 2 ข้อ, `next build`, health และ CORS ตอนไม่มีฐานข้อมูล
- ยังไม่ได้ทดสอบ: Docker Compose, migration กับฐานข้อมูลจริง, หน้าเว็บในเบราว์เซอร์

## Phase 2 (ขั้นที่ 1: backend)
- Login แบบ session token (หมดอายุ 12 ชม.), รหัสผ่านเก็บแบบ scrypt, จำกัดการลองรหัส
- 5 บทบาท แยกข้อมูลตามองค์กร ผู้สมัครคนแรกเป็น admin และ admin เพิ่มผู้ใช้อื่นได้
- CRUD สินค้า, สร้าง/แก้ Batch และ Shipment, กันการจัดสรรเกินจำนวน, ประวัติ Shipment, บันทึกผลประเมินความเสี่ยง
- ทดสอบแล้ว: pytest บน SQLite และ PostgreSQL 16, migration 0002 ตรงกับ models
- ยังไม่ได้ทดสอบ: migration 0001 (PostGIS/TimescaleDB) และ Docker Compose
- ยังไม่มี: ยืนยันอีเมล, รีเซ็ตรหัสผ่าน

## เชื่อมกับแดชบอร์ด ThaiMarine (ขั้นที่ 2)
1. `docker compose up --build` แล้วเปิด http://localhost:8080
2. ที่กล่อง AgriPredict shipments: กด Create a new organisation (ครั้งแรก) หรือ Sign in
3. สร้าง Shipment จากฟอร์ม หรือเลือกแล้วกด Load into form → Assess risk → Save assessment

ไม่ใช้ Docker สำหรับหน้าเว็บก็ได้: `python dashboard/server.py` (ต้องเปิดผ่าน server ไม่ใช่ดับเบิลคลิกไฟล์)

## ขึ้นเว็บ (Render)
1. สร้าง repository บน GitHub แล้วอัปโหลดไฟล์ทั้งหมดในโฟลเดอร์นี้ (ห้ามอัปโหลด `.env`)
2. ที่ https://render.com เลือก New > Blueprint แล้วเลือก repository นั้น
3. ช่อง `MT_API_KEY` ใส่ key ของ MarineTraffic หรือเว้นว่าง แล้วกด Apply
4. เมื่อ build เสร็จ เปิดลิงก์ `https://….onrender.com` แล้วสมัครบัญชีที่กล่อง AgriPredict shipments

ข้อจำกัดแผนฟรี: เว็บหลับเมื่อไม่มีคนใช้ (เปิดครั้งแรกช้า) และฐานข้อมูลหมดอายุใน 30 วัน
ใครก็สมัครบัญชีได้ (แต่ละองค์กรเห็นเฉพาะข้อมูลตัวเอง)

## ลำดับงาน
- [ ] Phase 1: รอยืนยันว่า `docker compose up` ผ่าน
- [ ] Phase 2: ตาราง, Login, สิทธิ์ผู้ใช้, CRUD สินค้า / Batch / Shipment
- [ ] Phase 3: Dashboard และหน้าจัดการข้อมูล (เพิ่ม Shadcn UI)
- [ ] Phase 4–10: ข้อมูลย้อนหลัง, IoT, ติดตามเส้นทาง, AI, Digital Twin, Tableau, ทดสอบและ Deploy
