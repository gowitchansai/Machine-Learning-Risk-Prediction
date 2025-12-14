# โมเดล Support Vector Machine (SVM)

โมเดล SVM ในโปรเจคนี้ถูกใช้เป็นโมเดล Baseline
เพื่อเปรียบเทียบกับโมเดลเชิงลำดับเวลา (LSTM)
โดยใช้ Feature ชุดเดียวกันจากขั้นตอน Sliding Window

---

## 🎯 วัตถุประสงค์ของโมเดล
- ใช้เป็น Baseline Model สำหรับการพยากรณ์ระดับความเสี่ยง
- ประเมินความสามารถของโมเดลเชิงสถิติ เมื่อใช้ Feature จาก Time-Series ที่ถูกแปลงเป็น Vector

---

## 📥 ข้อมูลนำเข้า (Input Features)
- Feature มาจาก Sliding Window
- Window Size = 60 นาที
- ตัวแปรที่ใช้:
  - Temperature
  - Pressure
  - Voltage

1 Sample จะถูกแทนด้วย Feature Vector ขนาด  
**60 × 3 = 180 Features**

> โมเดล SVM ไม่รับข้อมูลในรูปแบบลำดับเวลาโดยตรง
> จึงใช้การ Flatten Sliding Window เป็น Vector

---

## 🧪 Target (Output)
- ระดับความเสี่ยงของเครื่องจักร
- แบ่งเป็น 5 ระดับ
  - Very Low
  - Low
  - Medium
  - High
  - Very High

Target ถูกสร้างจากข้อมูล Sensor ในอนาคต 60 นาที

---

## ⚙️ การตั้งค่าโมเดล
- Kernel: Radial Basis Function (RBF)
- Multi-class Classification: Error-Correcting Output Codes (ECOC)
- Hyperparameters:
  - KernelScale = 5
  - BoxConstraint = 50

---

## 🔁 การฝึกและเลือกโมเดล
- ใช้ 10-Fold Cross Validation
- ประเมินผลจาก Accuracy และ Precision
- เลือกโมเดลที่ให้ Accuracy สูงสุด เพื่อนำไปใช้เป็นโมเดลสุดท้าย

---

## 📈 การประเมินผล
- Accuracy
- Precision (รายคลาส)
- Confusion Matrix (Train / Test)

ผลลัพธ์ถูกใช้เปรียบเทียบกับโมเดล LSTM เพื่อวิเคราะห์ข้อดีและข้อจำกัดของ SVM ในปัญหา Time-Series

---

## 💡 ข้อสังเกต
- SVM ทำงานได้ดีเมื่อ Feature ถูกเตรียมมาอย่างเหมาะสม
- ไม่สามารถเรียนรู้ลำดับเวลาโดยตรง
- ใช้เป็น Benchmark สำหรับวัดประสิทธิภาพของ LSTM ได้ดี
