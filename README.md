# 📬 Smart Mailbox Notifier

> **Authors**: Anuja Joshi, Vaishnavi Jadhav  
> **Course/Context**: IoT Embedded Firmware

---

A **Bluetooth Low Energy (BLE)-based IoT system** that detects mailbox deliveries using **sensor fusion** (light + distance), notifies an indoor client device, and provides real-time feedback via an **LCD display and buzzer**.

---

## 🚀 Project Overview

The Smart Mailbox Notifier solves the problem of **missed mail deliveries** by combining sensors and BLE communication.

**Mailbox Node (Server):**
- Uses a **BH1750 ambient light sensor** and an **ultrasonic distance sensor**.
- Detects **lid openings** and **mail insertions**.
- Runs a custom **BLE GATT server** that notifies the client on each event.
- Operates in **low-power modes (EM2)** with periodic wake-ups via **LETIMER**.

**Indoor Display Node (Client):**
- Continuously scans for the mailbox server.
- Displays **mail status, timestamp, and total count** on an LCD.
- Activates a **buzzer** for new mail events.
- Provides a **PB0 button** to clear history and reset counters.

---

## 📹 Demo Video
**Watch:** [https://github.com/CU-ECEN-5823/ecen5823-courseproject-anjo6767/blob/master/Mailbox_Notifier_IoT_project/DEMO.mp4](https://github.com/anujajoshi758/BLE-Based-Smart-Mailbox-System/blob/main/DEMO.mp4)

---

## ✨ Features
- 📡 **BLE Notifications** for mail events  
- 🕒 **Timestamps** recorded and displayed on client  
- 🔊 **Buzzer alerts** for new mail  
- 📺 **LCD Display** with mail count and history  
- 🔋 **Energy-efficient design** using EM2/EM1 modes  
- 🔐 **Secure BLE bonding & encryption**  
- 🔄 **Reset counter support** via client write characteristic  

---

## 🛠️ System Architecture

### Sensors & Hardware
- **Ultrasonic Sensor (HC-SR04):** Detects mail insertions  
- **BH1750 Light Sensor:** Detects mailbox lid openings  
- **Blue Gecko EFR32 SoCs:** BLE server & client nodes  
- **LCD Display + Buzzer (Client):** User notifications  
- **PB0 Button:** Clears history  

---

## ⚡ Energy Efficiency
- Mailbox server spends most of its time in **EM2 (deep sleep, ~3.3 µA)**.  
- Wakes up every **3 seconds via LETIMER**.  
- **Conditional sensor activation:**
  - BH1750 checks ambient light (**> 50 lux**).
  - Ultrasonic sensor only triggers if light suggests lid opening.  
- Profiler graphs show periodic **low-power idle → active spikes** during sensing and BLE transmission.
