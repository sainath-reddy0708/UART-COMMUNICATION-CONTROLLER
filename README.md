# UART Communication Controller

## Description
A Verilog-based UART Communication Controller designed for serial data transmission and reception.
Implements UART transmitter and receiver modules with baud rate control and start/stop bit detection.
Includes simulation testbench and sample input/output for functional verification.

## Features
- UART transmitter and receiver.
- Baud rate generation.
- 8-bit serial data communication.
- Start and stop bit handling.
- Testbench-based simulation.

## Scope
This project focuses on designing and simulating UART-based serial communication using Verilog HDL.  
It covers data transmission, reception, baud rate generation, and functional verification through a testbench.

## Technologies Used
- Verilog HDL
- Icarus Verilog
- GTKWave

## Repository Structure
UART-Communication-Controller/
│
├── rtl/
│   ├── uart_top.v
│   ├── uart_tx.v
│   ├── uart_rx.v
│   └── baud_rate_generator.v
│
├── testbench/
│   └── uart_tb.v
│
├── simulation/
│   ├── input.txt
│   └── output.txt
│
├── README.md
│
└── LICENSE

## Compilation and Execution

Step 1: Compile the Verilog files
```bash
iverilog -o uart_sim rtl/baud_rate_generator.v rtl/uart_tx.v rtl/uart_rx.v rtl/uart_top.v testbench/uart_tb.v
```

Step 2: Run the simulation
```bash
vvp uart_sim
```

Step 3: View waveform
```bash
gtkwave uart.vcd

### Working Principle

1. The baud rate generator produces timing pulses for serial communication.
2. The transmitter converts parallel data into serial data.
3. Data is transmitted with a start bit and stop bit.
4. The receiver collects incoming serial data and converts it into parallel format.
5. The testbench verifies the transmitted and received data.

## Sample Input

```text
Clock Frequency : 50000000 Hz
Baud Rate       : 9600
Data Width      : 8 bits
Input Data      : A5
Start Bit       : 0
Stop Bit        : 1
```

## Sample Output

```text
Transmitted Data = A5
Received Data    = A5
TEST PASSED
```

## Limitations
- Supports only 8-bit data transmission.
- Advanced error detection is not implemented.
- No parity bit support.
- Baud rate configuration is limited by the clock frequency.
- Receiver requires improved bit sampling and start/stop bit validation for reliable communication.

## Applications
- Microcontrollers
- Embedded systems
- Serial communication interfaces
- Digital communication systems

## Author 
Sainath Reddy

## Language
Verilog(HDL)

## Domain
Electronics and Communication Engineering(ECE)

## License
Released under the MIT License.see LICENSE
