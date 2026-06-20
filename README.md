# Configurable Logic Block (CLB) Design, Layout, and Performance Characterization

### VLSI II Laboratory [EECE-458] | VLSI Design Project
**Military Institute of Science & Technology (MIST)**  
**Department of Electrical, Electronic and Communication Engineering (EECE)**

---



## 1. Project Overview

This project involves the complete design, layout, physical verification (DRC & LVS), and performance characterization of a **3:1 Configurable Logic Block (CLB)** unit. The CLB is the fundamental, repeating hardware building block of Field-Programmable Gate Arrays (FPGAs). 

At its core, a CLB is configured to perform both combinational and sequential logic. This design features:
- **Look-Up Table (LUT):** A 3-input LUT that holds a custom truth table.
- **SRAM Storage Array:** Integrated SRAM cells storing configuration bits representing the custom truth table.
- **Sequential Element:** A master-slave D Flip-Flop (D-FF) to register outputs.
- **Control Logic:** Peripheral circuitry to load data into the SRAM configuration cells.
- **Selection MUXes:** Routing multiplexers to select between sequential or combinational outputs.

![FPGA CLB Architecture](assets/images/fpga_clb_architecture.png)

---

## 2. Objectives

The primary objectives in designing this CLB include:
1. **Physical Soundness:** Complete DRC-clean and LVS-matched layout.
2. **Timing Optimization:** Characterizing worst-case propagation delays across state transitions and establishing the minimum clock period.
3. **Power Efficiency:** Minimizing average energy consumption per operation.
4. **Area Efficiency:** Optimizing layout floorplanning to minimize silicon real estate.
5. **Figure of Merit (FOM):** Minimizing the overall Energy-Delay-Area product ($E_{avg} \cdot t_{delay} \cdot \text{Area}$).

---

## 3. Block Diagram & Specifications

### Core Design Components
The system is constructed from the following custom CMOS-level components:
- Standard Inverter
- 2-Input NAND Gate
- 3-Input NAND Gate
- Master-Slave D Flip-Flop (D-FF)
- 2x1 Multiplexer
- 8x1 Multiplexer
- 6T SRAM Cell
- SRAM Decoder & Controller Array

![CLB CMOS Level Schematic Diagram](assets/images/clb_cmos_schematic.png)

---

## 4. Component-Level Design & Simulations

Each component was designed at the transistor level in Cadence Virtuoso, followed by symbol creation, physical layout design, and functionality verification.

### 4.1 Inverter
- **Schematic & Symbol:** Optimized CMOS inverter sizing to equalize rise and fall times.
- **Layout:** Compact layout using common centroid principles for match pairing.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![Inverter Schematic](assets/images/inverter_schematic.jpg) | ![Inverter Symbol](assets/images/inverter_symbol.jpg) | ![Inverter Layout](assets/images/inverter_layout.png) |

---

### 4.2 2-Input NAND Gate
- **Sizing:** Series NMOS transistors sized at $2 \times W_{min}$ to maintain symmetrical switching thresholds.
- **Layout:** Standard height cell matching the inverter pitch.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![2-Input NAND Schematic](assets/images/nand2_schematic.jpg) | ![2-Input NAND Symbol](assets/images/nand2_symbol.png) | ![2-Input NAND Layout](assets/images/nand2_layout.jpg) |

---

### 4.3 3-Input NAND Gate
- **Sizing:** Series NMOS stack sized at $3 \times W_{min}$ to mitigate body effect and stack resistance.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![3-Input NAND Schematic](assets/images/nand3_schematic.png) | ![3-Input NAND Symbol](assets/images/nand3_symbol.png) | ![3-Input NAND Layout](assets/images/nand3_layout.jpg) |

---

### 4.4 D Flip-Flop (D-FF)
- **Architecture:** Transmission gate-based master-slave D-FF.
- **Verification:** Simulated functionality showing correct latching behavior on clock edges.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![D-FF Schematic](assets/images/dff_schematic.png) | ![D-FF Symbol](assets/images/dff_symbol.png) | ![D-FF Layout](assets/images/dff_layout.jpg) |

#### D-FF Simulation & Waveform
The D-FF functionality test schematic and corresponding input/output waveforms verifying correct latching edge performance:

| Test Schematic | Output Waveform |
| :---: | :---: |
| ![D-FF Test Schematic](assets/images/dff_test_schematic.jpg) | ![D-FF Output Waveform](assets/images/dff_output_waveform.jpg) |

---

### 4.5 2x1 Multiplexer
- **Design:** Implemented using transmission gates to maintain full voltage swings and high speed.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![2x1 MUX Schematic](assets/images/mux2x1_schematic.png) | ![2x1 MUX Symbol](assets/images/mux2x1_symbol.png) | ![2x1 MUX Layout](assets/images/mux2x1_layout.jpg) |

#### 2x1 MUX Functionality & Simulation
- **Test Setup:** Selecting between two dynamic inputs.
- **Waveforms:** S1 controls the output path cleanly.

| Test Setup | Waveforms |
| :---: | :---: |
| ![2x1 MUX Test Setup](assets/images/mux2x1_test_schematic.jpg) | ![2x1 MUX Output](assets/images/mux2x1_output_waveform.jpg) |

---

### 4.6 8x1 Multiplexer
- **Architecture:** Tree multiplexer design built from 2x1 MUX primitives to reduce output parasitic capacitance.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![8x1 MUX Schematic](assets/images/mux8x1_schematic.png) | ![8x1 MUX Symbol](assets/images/mux8x1_symbol.png) | ![8x1 MUX Layout](assets/images/mux8x1_layout.png) |

#### 8x1 MUX Simulation
Waveforms confirming that the select lines ($S_0, S_1, S_2$) route the matching inputs ($I_0$ to $I_7$) to the output:

| Test Schematic | Output Waveform |
| :---: | :---: |
| ![8x1 MUX Test Schematic](assets/images/mux8x1_test_schematic.png) | ![8x1 MUX Output Waveform](assets/images/mux8x1_output_waveform.png) |

---

### 4.7 6T SRAM Cell
- **Sizing:** Sized for read stability and writeability. Static Noise Margin (SNM) optimized.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![SRAM Cell Schematic](assets/images/sram_cell_schematic.png) | ![SRAM Cell Symbol](assets/images/sram_cell_symbol.png) | ![SRAM Cell Layout](assets/images/sram_cell_layout.png) |

#### SRAM Cell Simulation
Simulations showing read, write, and hold modes:

| Test Setup | Output Waveform |
| :---: | :---: |
| ![SRAM Cell Test Setup](assets/images/sram_cell_test_schematic.png) | ![SRAM Cell Output Waveform](assets/images/sram_cell_output_waveform.png) |

---

### 4.8 Full SRAM Block
- **Description:** Formed by stitching together multiple SRAM cells with control wordlines and bitlines.

| Schematic | Symbol | Layout |
| :---: | :---: | :---: |
| ![SRAM Block Schematic](assets/images/sram_schematic.jpg) | ![SRAM Block Symbol](assets/images/sram_symbol.jpg) | ![SRAM Block Layout](assets/images/sram_layout.png) |

---

## 5. System Integration (CLB)

### 5.1 CLB Schematic & Test Bench
The integrated CLB links the 8x1 MUX (acting as LUT) to the SRAM block for look-up operations, with output routing connected to the master-slave D Flip-Flop. 

![CLB Integrated Schematic](assets/images/clb_schematic.png)

The test bench below demonstrates the setup used to verify full logic operation, loading values into the SRAM cells and validating the configured look-up truth table:

| CLB Test Bench | CLB Simulation Waveform | CLB Waveform Zoom |
| :---: | :---: | :---: |
| ![CLB Test Bench](assets/images/clb_test_schematic.jpg) | ![CLB Output Waveform](assets/images/clb_output_waveform.png) | ![CLB Waveform Zoom](assets/images/clb_output_waveform_zoom.jpg) |

---

### 5.2 CLB Layout & Verification
The layout was integrated in Cadence Virtuoso. Clean floorplanning minimizes cell-to-cell wire lengths.

![Integrated CLB Layout](assets/images/clb_layout.png)

#### Physical Verification (DRC & LVS)
Physical verification ensures manufacturability:
- **Design Rule Check (DRC):** Passed with zero rule violations.
- **Layout Versus Schematic (LVS):** Passed, verifying complete matching of nets, terminals, and devices.

| DRC Test Result | LVS Test Result |
| :---: | :---: |
| ![DRC Results](assets/images/clb_drc_test.jpg) | ![LVS Results](assets/images/clb_lvs_test.jpg) |

---

## 6. Circuit Analysis & Performance Calculations

### 6.1 D-FF Clock-to-Q Delay
Adding buffers to stabilize setup times resolved initial latching issues. The Clock-to-Q propagation delay is measured as:
$$\mathbf{t_{c2q} = 3.3411 \times 10^{-11}\text{ s}\quad (33.411\text{ ps})}$$

![DFF Clock to Q Delay](assets/images/dff_clock_to_q_delay.jpg)

---

### 6.2 Worst-Case Delay Finding and Calculation
By testing all transitions inside the customized truth table, we mapped the state transition delays below:

![Worst Case Delay Waveform](assets/images/worst_case_delay_calculation.png)
![CLB State Transition Diagram](assets/images/clb_state_diagram.jpg)

#### Detailed State Transition Delays Table

| State Transition | Rise Time ($t_{rise}$, ps) | Fall Time ($t_{fall}$, ps) |
| :---: | :---: | :---: |
| **0 to 1** | 47.190 | 38.846 |
| **0 to 3** | 52.347 | 136.869 |
| **0 to 5** | 194.196 | 61.859 |
| **0 to 6** | 62.994 | 56.663 |
| **0 to 7** | 59.142 | 131.130 |
| **2 to 1** | 54.180 | 44.220 |
| **2 to 3** | 51.930 | 163.580 |
| **2 to 5** | 98.830 | 46.590 |
| **2 to 6** | 192.675 | 91.110 |
| **2 to 7** | 36.440 | 149.010 |
| **4 to 1** | 52.196 | 58.632 |
| **4 to 3** | 47.856 | 33.440 |
| **4 to 5** | 52.301 | 154.440 |
| **4 to 6** | 60.570 | 110.139 |
| **4 to 7** | 50.250 | 132.990 |

> [!NOTE]
> The absolute worst-case combinational transition delay occurs during the **0 to 5 transition** for rising edges ($1.94196 \times 10^{-10}\text{ s}$ / $194.196\text{ ps}$) and **2 to 3 transition** for falling edges ($1.63580 \times 10^{-10}\text{ s}$ / $163.580\text{ ps}$). The maximum overall combinational delay is **$1.92675 \times 10^{-10}\text{ s}$** ($192.675\text{ ps}$) (during state transition 2 to 6).

---

### 6.3 Minimum Clock Period
The minimum operating clock period is calculated using:
$$T_{min} = \text{Total Combinational Delay} + \text{Clock-to-Q Delay} + \text{Setup Time}$$
$$T_{min} = 1.92675 \times 10^{-10}\text{ s} + 3.3411 \times 10^{-11}\text{ s} = 2.26086 \times 10^{-10}\text{ s} \approx \mathbf{2.26 \times 10^{-10}\text{ s}}\quad (226\text{ ps})$$

![Minimum Clock Period](assets/images/min_clock_period_waveform.jpg)

---

### 6.4 Critical Frequency
If the system clock frequency exceeds the critical frequency limit, setup violations occur and the output fails to follow the input. 

Through parametric sweeping, we found the pulse width limit to be **$7.8 \times 10^{-11}\text{ s}$** ($78\text{ ps}$).
- **Critical frequency limit pulse parameter:** $\mathbf{T_{pulse} = 7.8 \times 10^{-11}\text{ s}}\quad (78\text{ ps})$

| Critical Frequency Graph | Output Waveform at Limit |
| :---: | :---: |
| ![Critical Frequency Graph](assets/images/critical_frequency_graph.jpg) | ![Critical Frequency Waveform](assets/images/critical_frequency_waveform.jpg) |

---

### 6.5 Average Energy Calculation
Average energy consumption was measured over 1000 input cycles at the optimal clock period ($2.26 \times 10^{-10}\text{ s}$ / $226\text{ ps}$) by integrating the supply current waveform ($IT("/V0/MINUS")$) and VDD voltage:

$$\text{Energy} = \frac{\int_{0}^{226\text{ ns}} (V_{DD} \cdot I_{DD})\,dt}{500}$$

$$\mathbf{E_{avg} = 3.84427 \times 10^{-13}\text{ J}\quad (384.427\text{ fJ})}$$

![Energy Calculation Waveform](assets/images/energy_calculation_waveform.jpg)

---

### 6.6 Layout Area Calculation
To calculate the physical area of the CLB layout, we developed a custom **Cadence SKILL script** ([calculateLayoutArea.il](scripts/calculateLayoutArea.il)).

The script retrieves the layout cell bounding box (`bBox`) and calculates width, height, and area:

```lisp
procedure( calculateLayoutAreaInMeters()
    let( (cv bbox x_min y_min x_max y_max width height area_um2 area_m2)
        cv = geGetEditCellView() ; Get current cell view
        bbox = cv~>bBox         ; Get bounding box in microns
        if( bbox then
            x_min = car(car(bbox))
            y_min = cadr(car(bbox))
            x_max = car(cadr(bbox))
            y_max = cadr(cadr(bbox))
            
            width  = abs(x_max - x_min)
            height = abs(y_max - y_min)
            area_um2 = width * height
            area_m2 = area_um2 * 1e-12 ; Convert um^2 to m^2
            
            printf("Layout Area: %g m^2\n" area_m2)
        else
            printf("Bounding box not found. Is the layout empty?\n")
        )
    )
)
```

Running this script yields the layout bounds:

![Area Calculation SKILL IDE Output](assets/images/area_calculation_skill_output.png)

- **Calculated Area:** $\mathbf{1.35949 \times 10^{-8}\text{ m}^2}$ (which equals $13,594.9\text{ }\mu\text{m}^2$)

---

### 6.7 Figure of Merit (FOM)
The Figure of Merit (FOM) balances delay, energy, and physical area:
$$\text{FOM} = E_{avg} \cdot t_{delay} \cdot \text{Area}$$

Using the calculated metrics:
- $E_{avg} = 3.84427 \times 10^{-13}\text{ Joules}$ ($384.427\text{ fJ}$)
- $t_{delay} = 2.26086 \times 10^{-10}\text{ seconds}$ ($226.086\text{ ps}$)
- $\text{Area} = 1.35949 \times 10^{-8}\text{ m}^2$

$$\text{FOM} = (3.84427 \times 10^{-13}\text{ J}) \cdot (2.26086 \times 10^{-10}\text{ s}) \cdot (1.35949 \times 10^{-8}\text{ m}^2)$$
$$\mathbf{\text{FOM} = 1.181 \times 10^{-30}\text{ J}\cdot\text{s}\cdot\text{m}^2}$$

---

## 7. Conclusion

This project successfully achieved the design, implementation, physical verification, and electrical characterization of a custom **3:1 Configurable Logic Block (CLB)**. 

### Key Findings
- **Physical Verification:** Completed physical cell layout, passing DRC and LVS checks in Cadence Virtuoso.
- **Timing Benchmarks:** Measured a worst-case combinational delay of $1.92675 \times 10^{-10}\text{ s}$ ($192.675\text{ ps}$) and a D-FF clock-to-Q delay of $3.3411 \times 10^{-11}\text{ s}$ ($33.411\text{ ps}$), establishing a minimum clock period of **$2.26086 \times 10^{-10}\text{ s}$** ($226\text{ ps}$).
- **Energy Analysis:** Measured average energy consumption of **$3.84427 \times 10^{-13}\text{ J}$** ($384.427\text{ fJ}$) over 1000 operation cycles.
- **Silicon Area:** Calculated layout area using a custom SKILL tool to be **$1.35949 \times 10^{-8}\text{ m}^2$** ($13,594.9\text{ }\mu\text{m}^2$).
- **Efficiency metric (FOM):** Established a holistic Figure of Merit of **$1.181 \times 10^{-30}\text{ J}\cdot\text{s}\cdot\text{m}^2$**.

This project establishes key performance metrics for FPGA repeating block design, validating structural reliability alongside speed and power trade-offs.
