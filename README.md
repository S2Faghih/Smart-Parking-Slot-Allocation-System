# 🅿️ Smart Parking Car Allocation System

## Introduction

In today's world, the use of modern technologies in various aspects of daily life, especially in transportation, has become one of the key factors in improving quality and efficiency. One of the main challenges in large and densely populated cities is **car parking and optimal management of parking spaces**. Traditional parking systems usually have many limitations in terms of space management, time, and cost.

Therefore, using smart technologies to design and implement modern parking systems that can **automatically guide cars to suitable spots with minimal human intervention** has become an essential requirement in smart cities.

This project, **Design of a Car Allocation System in a Smart Parking Lot using FPGA**, aims to provide an intelligent solution for optimizing the car parking process using Field Programmable Gate Arrays (FPGAs).

The goal of this project is to design a **digital system** that can intelligently guide cars in large and complex parking lots and minimize parking time by detecting free spots based on priority.

![Smart Parking System](parking_lot.png)  
_Figure 1 – Car Allocation System with 4 parking slots_

---

## Problem Statement

The system is designed as a simplified model of a smart parking allocation system, implementable with sequential circuits. The parking lot consists of 4 parking spaces. Car entry and exit are detected using two sensors: `Entry_sensor` and `Exit_sensor`. Each parking spot has a **LED indicator**: **green** means the spot is available, **red** means the spot is occupied (or reserved).

Additionally, the parking lot has a **4-digit 7-segment display**:

- The **two left digits** show the number of **available parking spaces**.
- The **two right digits** indicate the **best parking spot\*** for the driver upon entry.

( \*best parking spot : If multiple parking spaces are available, the priority is given to the parking space with the lower number )

Furthermore, **two LEDs at the entrance** indicate:

- **Green/Red LED**: Parking lot **FULL**
- **Door LED**: **DOOR_OPEN**

---

## System Features

- Intelligent allocation of parking spots based on availability.
- Real-time update of available spots and best spot guidance.
- LED indicators for each parking spot.
- 7-segment display showing both available spaces and recommended parking slot.
- Blinking LEDs to indicate door opening or parking full.
- Implementation based on Moore FSM.

---

## Technologies Used

- **FPGA** for hardware implementation.
- **Digital Logic Design** concepts including:
  - Sequential circuits
  - FSM (Finite State Machines)
  - LED and 7-segment display interfacing
- **Sensors** for car entry and exit detection.
