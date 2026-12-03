# RTL-to-GDS Implementation of a Low-Power Configurable Multi-Clock Digital System

## Overview
A low-power, configurable multi-clock digital system written in Verilog HDL and taken through the complete RTL-to-GDSII flow. The system acts as a command-driven processing unit: it accepts commands over UART, executes register or ALU operations, and returns the results over a UART transmitter. Reliable data transfer between clock domains is achieved with Clock Domain Crossing (CDC) techniques, including an asynchronous FIFO, data synchronizer, and reset synchronizers.

## Key Features
- **Low power:** ALU clock gating reduces dynamic power when the ALU is idle.
- **Configurable:** UART settings and clock division ratios are programmable through the register file.
- **UART command interface:** Commands received over UART trigger register read/write and ALU operations.
- **Safe result transmission:** Results are buffered in an asynchronous FIFO before UART transmission, so no data is lost.
- **Robust CDC handling:** Dedicated synchronizers for data, reset, and FIFO pointers keep multi-clock operation safe.

## Top-Level Block Diagram

![SYS_TOP Block Diagram]
<img width="1070" height="628" alt="top_module_block_diagram" src="https://github.com/user-attachments/assets/be06ce0b-2a0f-4d47-a1ea-25c32fa91099" />

*Figure: SYS_TOP architecture showing the UART, controller, register file, ALU, async FIFO, and clock/reset management blocks.*

## System Architecture
The top-level module `SYS_TOP` integrates the following blocks:

| Block | Description |
|---|---|
| **UART RX / TX** | RX receives serial input (`RX_IN`); TX drives serial output (`TX_OUT`) to the testbench. |
| **SYS_CTRL** | Central FSM that decodes commands and coordinates the Register File, ALU, and UART configuration. |
| **RegFile** | Stores ALU operands (`Op_A`, `Op_B`) and holds the UART configuration (`UART_Config`). |
| **ALU** | Executes operations selected by `FUN` and `EN`, producing a valid `ALU_OUT` that is sent to the FIFO. |
| **Async FIFO** | Bridges the system clock domain and the UART TX domain, buffering `WR_DATA` until the TX module reads it as `RD_DATA`. |

## Clocking and Reset Management
- **Clock domains:** `REF_CLK` drives the controller, register file, and ALU. `UART_CLK` is separate, and clock dividers (set by `Div_Ratio`) derive `RX_CLK` and `TX_CLK` from it.
- **Clock gating:** A clock-gating cell, controlled by `Gate_EN`, switches `ALU_CLK` on only when needed to save power.
- **Data synchronizer:** Safely transfers incoming UART data into the `SYS_CTRL` domain.
- **Reset synchronizers:** `RST_SYNC_1` and `RST_SYNC_2` align the global `RST` to each clock domain, giving asynchronous assertion and synchronous de-assertion.
