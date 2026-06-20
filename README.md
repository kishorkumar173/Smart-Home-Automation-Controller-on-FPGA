# Smart Home Automation Controller on FPGA

## Overview

A Smart Home Automation Controller implemented using Verilog HDL on FPGA. The system automatically controls home appliances such as lights, fans, AC units, and security alarms based on sensor inputs while supporting manual override and energy-saving operation.

This project demonstrates FPGA-based automation, digital logic design, sensor integration concepts, priority-based control, and verification using simulation waveforms.

---

## Features

* Motion-Based Light Control
* Temperature-Based Fan & AC Control
* Security Alarm System
* Manual Override Priority Control
* Energy Saving Mode
* FPGA-Friendly RTL Design
* Verilog Testbench Verification
* GTKWave Simulation Analysis

---

## Project Architecture

### Inputs

* PIR Motion Sensor (`pir_sensor`)
* LDR Light Sensor (`ldr_dark`)
* Temperature Sensor (`temp_high`)
* Door Sensor (`door_open`)
* Security Mode Switch (`security_mode`)
* Manual Override Controls
* Clock (`clk`)
* Reset (`rst`)

### Outputs

* Light Control (`light_out`)
* Fan Control (`fan_out`)
* AC Control (`ac_out`)
* Alarm Output (`alarm_out`)
* Energy Save Indicator (`energy_save`)

---

## Control Logic

### Lighting Automation

IF:

* Motion Detected
* Room Dark

THEN:

* Turn ON Light

### HVAC Automation

IF:

* Temperature High

THEN:

* Turn ON Fan
* Turn ON AC

### Security System

IF:

* Security Mode Enabled
* Door Opened

THEN:

* Activate Alarm

### Manual Override

IF:

* Manual Override Enabled

THEN:

* Manual Controls Get Highest Priority

### Energy Saving

IF:

* No Motion Detected

THEN:

* Enable Energy Saving Mode

---

## Folder Structure

Smart-Home-Automation-FPGA/

├── rtl/

├── tb/

├── constraints/

├── simulation/

├── waveforms/

├── reports/

├── images/

├── docs/

├── README.md

└── .gitignore

---

## Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* Vivado (Optional FPGA Deployment)
* GitHub

---

## Simulation Flow

Compile:

iverilog -o smart_home_sim rtl/smart_home_controller.v tb/tb_smart_home_controller.v

Run:

vvp smart_home_sim

Open Waveform:

gtkwave smart_home.vcd

---

## Verification Results

Verified Features:

* Motion Controlled Lighting
* Fan and AC Automation
* Security Alarm Triggering
* Manual Override Operation
* Energy Saving Logic

---

## VLSI Concepts Demonstrated

* Combinational Logic
* Sequential Logic
* Finite State Machine Concepts
* Sensor-Based Control
* Priority Logic
* RTL Design
* Functional Verification
* FPGA-Based Automation

---

## Future Improvements

* PWM Light Dimming
* PWM Fan Speed Control
* UART Communication
* ESP32 Integration
* MQTT Connectivity
* Home Assistant Support
* Scene Presets
* Scheduling System

---

## Author

Kishor Kumar L

BE CSE (AI & ML)

FPGA / VLSI / Embedded Systems Enthusiast
