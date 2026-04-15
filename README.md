# RTL-Design-of-UART-TX-RX-using-Verilog
This repository contains the RTL design and implementation of a Universal Asynchronous Receiver Transmitter (UART) using Verilog HDL. The design includes both transmitter (TX) and receiver (RX) modules, enabling full-duplex serial communication.
# 📡 UART Transmitter and Receiver (TX/RX) Design in Verilog

The design includes both **Transmitter (TX)** and **Receiver (RX)** modules, enabling **full-duplex communication**. A configurable **baud rate generator** is also implemented to support different communication speeds.

---

## 🚀 Features
- ✔️ Full-duplex UART communication (TX & RX)
- ✔️ Configurable baud rate generator  
- ✔️ Start and stop bit handling  
- ✔️ Optional parity support *(if implemented)*  
- ✔️ Modular and clean RTL design  
- ✔️ Synthesizable Verilog code  
- ✔️ Easy FPGA/SoC integration  

---

## 🧱 Architecture

### 🔹 Transmitter (TX)
- Converts parallel data into serial format  
- Adds start and stop bits  
- Sends data based on baud rate timing  

### 🔹 Receiver (RX)
- Receives serial data  
- Detects start bit and samples incoming bits  
- Reconstructs parallel data  

### 🔹 Baud Rate Generator
- Generates clock enable signals  
- Controls timing for TX and RX  

### 🔹 Top Module
- Integrates TX, RX, and baud generator  


---

## ⚙️ How It Works
1. Data is given in **parallel** form to the TX module  
2. TX adds:
   - Start bit (0)  
   - Data bits  
   - Stop bit (1)  
3. Data is transmitted serially  
4. RX detects the start bit and samples incoming bits  
5. RX reconstructs the original parallel data  

---

## 🧪 Simulation

### Using ModelSim / QuestaSim
```bash
vlog src/*.v tb/uart_tb.v
vsim uart_tb
run -all
