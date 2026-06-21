# 🚦 Traffic Light Controller (FPGA / Verilog)

## 📌 Overview
This project implements a Finite State Machine (FSM)-based traffic light controller using Verilog. It simulates real-world traffic behavior with additional features like pedestrian request and emergency override.

---

## ⚙️ Features
- FSM-based design
- North-South and East-West traffic control
- Pedestrian crossing support 🚶
- Emergency vehicle override 🚑
- Parameterized timing
- Automatic testbench simulation

---

## 🧠 State Diagram
NS_GREEN → NS_YELLOW → EW_GREEN → EW_YELLOW → repeat

---

## 🛠️ Tools Used
- Verilog HDL
- EDA Playground / ModelSim / GTKWave

---

## ▶️ How to Run
1. Open simulator (EDA Playground / ModelSim)
2. Add design and testbench files
3. Run simulation
4. Open waveform (GTKWave)
5. Observe signal transitions

---

## 📸 Output
Waveform showing:
- Clock toggling
- State transitions
- Traffic light switching
- Emergency override behavior
- Pedestrian request handling

![Waveform](images/wave_form.png)

---

## 📂 Files
- `traffic_light_controller.v` → Main design
- `traffic_tb.v` → Testbench

---

## 💡 Applications
- Smart traffic systems
- FPGA-based control systems
- Embedded system design

---

## 🚀 Future Improvements
- Sensor-based traffic control
- AI-based traffic optimization
- Real FPGA hardware implementation

---

## 👩‍💻 Author
Nidhi Apotikar
