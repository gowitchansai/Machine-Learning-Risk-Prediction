## การเตรียมข้อมูลและสร้าง Feature

ขั้นตอนการเตรียมข้อมูลในโปรเจคนี้
ถูกออกแบบให้สามารถนำไปใช้กับโมเดลได้หลายประเภท
โดยไม่ผูกติดกับโมเดลใดโมเดลหนึ่ง

### การสร้าง Target (Risk Level)
- ใช้ค่าข้อมูล Sensor ในอนาคต 60 นาที
- แปลงเป็นระดับความเสี่ยงรายตัว (Temperature / Pressure / Voltage)
- รวมเป็น Risk Score
- จัดกลุ่มเป็นระดับความเสี่ยง 5 ระดับ

### Sliding Window Feature
- Window Size = 60
- ใช้ข้อมูล Sensor 3 ตัวแปร
- 1 Sample = 60 × 3 ค่า
- Feature ชุดนี้ถูกใช้ร่วมกันทั้ง SVM และ LSTM

### Normalization
- คำนวณค่า Mean / Std จาก Train Set เท่านั้น
- นำไปใช้กับ Test Set เพื่อป้องกัน Data Leakage
