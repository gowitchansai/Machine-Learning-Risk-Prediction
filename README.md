# ระบบพยากรณ์ระดับความเสี่ยงของเครื่องจักรด้วย Machine Learning

โปรเจคนี้พัฒนาโมเดล Machine Learning
เพื่อพยากรณ์ระดับความเสี่ยงของเครื่องจักรล่วงหน้า 60 นาที
จากข้อมูล Sensor แบบ Time-Series
โดยใช้ Feature ชุดเดียวกัน (Sliding Window)
และเปรียบเทียบประสิทธิภาพของโมเดล SVM และ LSTM

---

## 🔍 ที่มาของปัญหา
เครื่องจักรในอุตสาหกรรมมีโอกาสเกิดความเสียหายโดยไม่คาดคิด
การพยากรณ์ระดับความเสี่ยงล่วงหน้าจะช่วยลด Downtime
และเพิ่มประสิทธิภาพการบำรุงรักษาเชิงป้องกัน (Predictive Maintenance)

---

## 📊 ข้อมูลที่ใช้
- Temperature
- Pressure
- Voltage  
(ข้อมูล Time-Series)

> หมายเหตุ: ไม่ได้อัปโหลดไฟล์ข้อมูลจริง

---

## ⚙️ ขั้นตอนการเตรียมข้อมูล (ใช้ร่วมกันทั้ง 2 โมเดล)

1. เลื่อนค่าข้อมูล Sensor ไปในอนาคต 60 นาที
   เพื่อใช้เป็น Target ของการพยากรณ์
2. แปลงค่าของ Sensor เป็นระดับความเสี่ยงรายตัว
3. คำนวณ Risk Score และจัดกลุ่มเป็นระดับความเสี่ยง 5 ระดับ
4. สร้าง Feature ด้วย Sliding Window
   - Window Size = 60 นาที
   - Feature ต่อหนึ่งตัวอย่าง = 60 × 3 ตัวแปร
5. แบ่งข้อมูลเป็น Train/Test = 70/30
6. ทำ Normalization โดยอ้างอิงเฉพาะ Train Set

> ขั้นตอนนี้ถูกใช้เหมือนกันทั้ง SVM และ LSTM

---

## 🤖 โมเดลที่ใช้

### Support Vector Machine (SVM)
- ใช้ Feature จาก Sliding Window แบบเดียวกับ LSTM
- RBF Kernel
- ECOC สำหรับ Multi-class Classification
- เลือกโมเดลที่ดีที่สุดด้วย 10-Fold Cross Validation

### Long Short-Term Memory (LSTM)
- ใช้ Feature จาก Sliding Window ชุดเดียวกัน
- เรียนรู้ลำดับเวลาในรูปแบบ Sequence
- มี Dropout เพื่อลด Overfitting
- เลือกโมเดลที่ดีที่สุดด้วย 10-Fold Cross Validation

---

## 📈 การประเมินผล
- Accuracy
- Precision
- Confusion Matrix
- เปรียบเทียบผลลัพธ์ระหว่าง SVM และ LSTM

---

## 🛠 เครื่องมือที่ใช้
- MATLAB

---

## 👤 ผู้จัดทำ
โกวิท จันทร์ซ้าย  
วิศวกรรมคอมพิวเตอร์
