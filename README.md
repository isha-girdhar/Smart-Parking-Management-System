# Smart Parking Management System

This project implements a **Verilog-based Smart Parking Management System** capable of detecting vehicle entry and exit, automatically allocating the nearest available parking slot, displaying the number of available slots on a seven-segment display, controlling a servo gate, and generating alerts when the parking area is full or an invalid condition is detected. The complete design is modular and synthesizable for FPGA implementation.

---

## 🚗 Smart Parking Management System in Verilog

The system automates parking management using digital hardware modules. It detects the direction of vehicle movement using two IR sensors, updates parking slot occupancy, identifies the nearest available slot, controls the entry gate through PWM, displays the available parking spaces, and activates alerts whenever required.

---

## 📌 Description

The parking system operates as follows:

- Two IR sensors detect vehicle movement at the entrance and exit.
- Sensor signals are synchronized and debounced before processing.
- An FSM determines whether a vehicle is entering or leaving the parking area.
- The nearest available parking slot is automatically assigned using a priority encoder.
- Parking slot occupancy is updated in the slot register bank.
- A population counter calculates occupied and available parking spaces.
- The number of available slots is displayed on a multiplexed seven-segment display.
- A servo motor automatically opens the gate when parking space is available.
- A buzzer and LED indicate parking full or invalid operating conditions.

---

## 🧠 Features

- Fully modular RTL design
- Vehicle entry/exit detection using Finite State Machine (FSM)
- Sensor synchronization and debounce filtering
- Automatic nearest-slot allocation
- Configurable parking capacity
- Real-time occupied and available slot calculation
- Seven-segment display driver
- Servo motor PWM control
- Parking full and error indication using buzzer and LED
- Synthesizable Verilog HDL implementation
- Testbench included for functional verification

---

## 📁 Project Structure

```text
Smart-Parking-Management-System/
│
├── top_module.v                 # Top-level integration module
├── clock_enable_generator.v     # Clock enable generation
├── sensor_interface.v           # Sensor synchronizer & debounce
├── entry_exit_fsm.v             # Vehicle direction detection FSM
├── slot_register_bank.v         # Parking slot storage
├── population_counter.v         # Occupied & available slot counter
├── priority_encoder.v           # Nearest available slot finder
├── servo_pwm_controller.v       # Servo motor PWM controller
├── display_driver.v             # Seven-segment display controller
├── alert_ctrl.v                 # Buzzer & LED controller
├── top_module_tb.v              # Testbench
│
├── Images
│   ├── RTL_Schematic.png
│   ├── Simulation_Waveform.png
|
```

---

# 📦 Module Overview

## 🔧 top_module.v

The top-level module integrates all hardware blocks into a complete Smart Parking Management System.

### Inputs

- clk → 100 MHz system clock
- rst → Active-high reset
- sensor_A_raw → Entry IR sensor
- sensor_B_raw → Exit IR sensor

### Outputs

- servo_pwm → Servo motor control signal
- seg → Seven-segment display outputs
- an → Display anode control
- buzzer → Parking alert output
- led → Parking status LED

---

## ⏱ clock_enable_generator.v

Generates timing pulses required throughout the design.

Produces:

- 1 Hz clock enable
- 1 kHz debounce clock enable
- 50 Hz PWM timing enable

---

## 📡 sensor_interface.v

Processes raw sensor signals by:

- Two-stage synchronizer
- Debounce filtering
- Stable digital output generation

---

## 🚘 entry_exit_fsm.v

Finite State Machine that determines vehicle movement.

Detects:

- Vehicle Entry (Sensor A → Sensor B)
- Vehicle Exit (Sensor B → Sensor A)

Generates:

- vehicle_in pulse
- vehicle_out pulse

---

## 🅿 slot_register_bank.v

Maintains parking slot occupancy.

Functions:

- Marks slot occupied on vehicle entry
- Frees slot on vehicle exit
- Stores real-time slot status

---

## 📊 population_counter.v

Calculates:

- Number of occupied parking slots
- Number of available parking slots

---

## 🎯 priority_encoder.v

Automatically selects the nearest available parking slot by scanning from the lowest-index free slot.

Outputs:

- Slot Number
- Valid signal

---

## 🚪 servo_pwm_controller.v

Generates PWM signals for controlling the parking gate servo.

Operation:

- Gate opens when parking space is available.
- Gate remains closed when parking is full.

---

## 🔢 display_driver.v

Controls a multiplexed seven-segment display.

Displays:

- Available parking slots

---

## 🚨 alert_ctrl.v

Generates parking alerts.

Conditions:

- Parking Full → LED + Buzzer ON
- Invalid Slot/Error → Buzzer ON

---

## 🧪 top_module_tb.v

The testbench verifies complete system functionality by simulating:

- Reset operation
- Vehicle entry sequence
- Multiple vehicle entries
- Vehicle exit sequence
- Parking slot updates
- Display operation
- Servo control
- Alert generation

---

# ▶ Simulation

## 📷 Simulation Waveform

The simulation verifies:

- Correct vehicle entry detection
- Correct vehicle exit detection
- Automatic slot allocation
- Parking occupancy updates
- Seven-segment display operation
- Servo gate control
- Alert generation

*(Insert Simulation_Waveform.png here)*

---

## 📷 RTL Schematic

The synthesized RTL design consists of:

- Sensor Interface
- Entry/Exit FSM
- Slot Register Bank
- Population Counter
- Priority Encoder
- Servo Controller
- Display Driver
- Alert Controller

*(Insert RTL_Schematic.png here)*

---

# 💻 Requirements

- Xilinx Vivado (recommended)
- Any Verilog simulator (ModelSim, QuestaSim, Icarus Verilog)
- FPGA development board (optional)
- Basic understanding of Digital Electronics and Verilog HDL

---

# 🛠 Tools Used

- Verilog HDL
- Xilinx Vivado
- RTL Simulation
- FPGA Design Flow

# 📝 License

This project is licensed under the MIT License.

---

# 👩‍💻 Author

**Isha Rani**
