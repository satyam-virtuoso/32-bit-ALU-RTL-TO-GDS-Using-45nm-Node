# 32-bit ALU RTL to GDS Using 45nm Node

This repository contains **complete RTL-to-GDS implementation** of a **32-bit Arithmetic Logic Unit (ALU)** using an **open-source VLSI toolchain** and the **Nangate 45nm standard cell library**.  

The project covers **front-end synthesis, static timing analysis (Pre-STA & Post-STA), power analysis, physical design, and final GDS generation**.

This work is intended to demonstrate a **realistic industry-style digital backend flow** using open-source tools.

---

##  Project Overview

- **Design**: 32-bit Arithmetic Logic Unit (ALU)
- **Technology Node**: 45nm
- **Standard Cell Library**: Nangate45
- **Flow**: RTL → Netlist → PreSTA → Floorplan → Placement → CTS → Routing →PostSTA → GDS
- **Design Style**: Standard-cell based digital ASIC design

---

##  Tools Used

- **Yosys** – RTL synthesis & technology mapping  
- **OpenSTA** – Static Timing Analysis & Power Estimation  
- **OpenROAD** – Floorplanning, placement, CTS, routing and GDS generation

---
## RTL Synthesis (Yosys)

RTL synthesis was carried out using **Yosys** with the **Nangate 45nm standard cell library**.  
The 32-bit ALU RTL was successfully synthesized and technology-mapped to generate a gate-level netlist for backend implementation.

<img src="rtl%20to%20gds%20resource/yosys/netlist%20stats.png" alt="Netlist Statistics" width="500"/>


**Synthesis Summary**
- Total cells: **624**
- D Flip-Flops (DFF_X1): **34**
- Combinational-logic dominant design
- No memories inferred

The synthesized netlist serves as the input for subsequent **STA and physical design stages**.
## Pre-Layout Static Timing & Power Analysis (OpenSTA)

Pre-layout STA was performed using **OpenSTA** on the synthesized netlist with **Nangate 45nm** libraries to verify timing before physical design.

<img src="rtl%20to%20gds%20resource/opensta/PreSTA.png" alt="Pre-STA Report" width="500"/>


**Timing Summary**
- Worst slack (max): **6.33 ns (MET)**
- Worst slack (min): **1.82 ns**
- TNS: **0.000**

**Power Summary**
- Total power: **7.49e-05 W**
- Combinational logic: **65.8%**
- Sequential logic: **34.2%**
- Clock power: **0% (no CTS at this stage)**

All timing constraints are satisfied, confirming readiness for physical design.
## Physical Design (OpenROAD)

Physical design was carried out using **OpenROAD**, converting the synthesized netlist into a fully routed layout and final GDS.

---

###  Floorplanning

The die and core areas were defined as follows:

die_area  {0 0 120 120}
core_area {10 10 110 110}

###  Placement

Standard-cell placement was **successfully completed** within the defined core area.

- Cells placed without overlap
- Target utilization achieved
- No placement overflows
- Design ready for CTS

**Special Cells Inserted**
- **Tap Cells**: Inserted to maintain proper well/substrate biasing and prevent latch-up.
- **Endcap Cells**: Placed at row boundaries to ensure correct well and diffusion termination.
- **Tie Cells**: Used to provide constant logic values (`tie-high` / `tie-low`) safely.
- **Filler Cells**: Inserted to maintain well continuity and satisfy spacing rules.
###  Clock Tree Synthesis (CTS)

Clock Tree Synthesis was performed successfully to distribute the clock signal across all sequential elements.

- Clock buffers and inverters inserted automatically
- Clock skew balanced across flip-flops
- Clock insertion delay controlled
- No clock-related violations reported
###  Routing

Global and detailed routing were completed successfully for the design.

- All signal and clock nets routed
- No routing overflows reported
- Congestion within acceptable limits
- Antenna violations checked and repaired

###  Physical Design & Layout Views
####  Final Layout
<img src="rtl%20to%20gds%20resource/GDS/finallayout.png" alt="Final Layout" height="900" style="max-width:70%;"/>

---

####  Placement Density
<img src="rtl%20to%20gds%20resource/GDS/Placement%20density.png" alt="Placement Density" height="900" style="max-width:70%;"/>

---

####  Clock Tree Synthesis (CTS)
<img src="rtl%20to%20gds%20resource/GDS/CTS.png" alt="CTS" height="900" style="max-width:70%;"/>

---

####  Routing Congestion
<img src="rtl%20to%20gds%20resource/GDS/Routing%20congestion.png" alt="Routing Congestion" height="900" style="max-width:70%;"/>

---

####  Power Density
<img src="rtl%20to%20gds%20resource/GDS/Power%20Density.png" alt="Power Density" height="900" style="max-width:70%;"/>



---

## Post-Layout Static Timing & Power Analysis (OpenSTA)

Post-layout STA and power analysis were performed using **OpenSTA** after placement, CTS, and routing.  
Parasitic effects were included to validate timing and power under realistic physical conditions.

<img src="rtl%20to%20gds%20resource/opensta/postSTA.png" alt="Post-Layout STA Report" width="500"/>

### Timing Summary
- Worst slack (max): **6.209 ns (MET)**
- Worst slack (min): **1.746 ns**
- Total Negative Slack (TNS): **0.000**

All timing constraints are met after routing, confirming the design is **timing clean**.

---

<img src="rtl%20to%20gds%20resource/opensta/powerSTA.png" alt="Post-Layout Power Report" width="500"/>

### Power Summary
- Total power: **~1.06e-04 W**
- Combinational logic: **51.8%**
- Sequential logic: **24.8%**
- Clock network: **23.3%**

Clock power appears after CTS, and combinational logic dominates power consumption, as expected for an ALU-centric design.

