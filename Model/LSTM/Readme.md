# โมเดล Long Short-Term Memory (LSTM)

โมเดล LSTM ถูกออกแบบมาเพื่อเรียนรู้ความสัมพันธ์เชิงเวลา
จากข้อมูล Sensor แบบ Time-Series
และถูกนำมาเปรียบเทียบกับโมเดล SVM
โดยใช้ Feature ชุดเดียวกันจาก Sliding Window

---

## 🎯 วัตถุประสงค์ของโมเดล
- เรียนรู้รูปแบบเชิงเวลา (Temporal Patterns) ของข้อมูล Sensor
- พยากรณ์ระดับความเสี่ยงของเครื่องจักรล่วงหน้า 60 นาที
- ประเมินความสามารถของโมเดลเชิง Sequence เมื่อเทียบกับโมเดลเชิงสถิติ

---

## 📥 ข้อมูลนำเข้า (Input Features)
- ข้อมูล Sensor จาก Sliding Window
- Window Size = 60 นาที
- ตัวแปรที่ใช้:
  - Temperature
  - Pressure
  - Voltage

1 Sample แทนข้อมูลลำดับเวลา  
**60 Time Steps × 3 ตัวแปร**

> แม้จะใช้ข้อมูลจาก Sliding Window เหมือนกับ SVM
> แต่ LSTM จะรับข้อมูลในรูปแบบ Sequence
> โดยไม่ทำการ Flatten

---

## 🧪 Target (Output)
- ระดับความเสี่ยงของเครื่องจักร
- แบ่งเป็น 5 ระดับ
  - Very Low
  - Low
  - Medium
  - High
  - Very High

Target ถูกสร้างจากข้อมูล Sensor ในอนาคต 60 นาทีเช่นเดียวกับ SVM

---

## 🧠 โครงสร้างโมเดล
- Sequence Input Layer
- LSTM Layer (128 Units)
- Dropout Layer (ป้องกัน Overfitting)
- Fully Connected Layers
- Softmax Output Layer

---

## ⚙️ การฝึกโมเดล
- Optimizer: Adam
- Max Epochs: 100
- Mini-batch Training
- Shuffle ข้อมูลทุก Epoch
- ใช้ GPU ในการฝึกโมเดล (ถ้ามี)

---

## 🔁 การเลือกโมเดล
- ใช้ 10-Fold Cross Validation
- เลือกโมเดลที่ให้ Accuracy สูงสุด
- โมเดลที่ดีที่สุดถูกนำไปประเมินกับ Test Set

---

## 📈 การประเมินผล
- Accuracy
- Precision (รายคลาส)
- Confusion Matrix (Train / Test)
- เปรียบเทียบผลลัพธ์กับโมเดล SVM

---

## 💡 ข้อสังเกต
- LSTM สามารถเรียนรู้รูปแบบเชิงเวลาได้ดีกว่า
- เหมาะกับข้อมูล Sensor แบบ Time-Series
- มีความซับซ้อนสูงกว่า SVM แต่ให้ผลลัพธ์ที่แม่นยำกว่าในหลายกรณี
