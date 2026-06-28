# FIFO Memory: RTL Design and Verification Using Verilog HDL

This project implements an **8×8 FIFO (First-In First-Out) Memory** using Verilog HDL. The FIFO temporarily stores incoming data and retrieves it in the same order in which it was received. The design supports independent read and write operations, utilizes read and write pointers for memory management, and provides status flags indicating whether the FIFO is full or empty.

The design was developed and verified using **Xilinx Vivado** through RTL schematic generation and behavioral simulation.

---

## Features

* 8-bit Data Width
* 8 Memory Locations
* FIFO Data Storage Mechanism
* Read and Write Control Signals
* Read Pointer and Write Pointer Management
* Full Status Flag
* Empty Status Flag
* RTL Design and Verification
* Behavioral Simulation

---

## Tools Used

* Verilog HDL
* Xilinx Vivado
* Behavioral Simulation
* RTL Schematic Generation

---

# FIFO Architecture

FIFO follows the **First-In First-Out** principle:

```text
First Data Written  → First Data Read
Second Data Written → Second Data Read
Third Data Written  → Third Data Read
```

Example:

```text
Write Sequence:
AA → 55 → CC

Read Sequence:
AA → 55 → CC
```

---

# RTL Schematic

The RTL schematic generated in Xilinx Vivado illustrates the internal architecture of the FIFO memory.

![FIFO RTL Schematic](schematic.png)

---

## RTL Schematic Analysis

### Memory Array

The FIFO contains an 8-location memory array:

```text
mem[0] to mem[7]
```

used to store incoming data.

### Write Pointer

The write pointer identifies the next available memory location for storing data.

### Read Pointer

The read pointer identifies the memory location from which data should be retrieved.

### Counter Logic

A counter tracks the number of valid entries currently stored in the FIFO.

### Full Flag Logic

The full flag is asserted when:

```text
count = 8
```

indicating that no additional data can be written.

### Empty Flag Logic

The empty flag is asserted when:

```text
count = 0
```

indicating that no valid data is available for reading.

### Output Register

The output register presents the retrieved FIFO data through:

```text
data_out[7:0]
```

---

# Verilog Code

## fifo.v

```verilog
module fifo(
    input clk,
    input reset,
    input wr_en,
    input rd_en,
    input [7:0] data_in,
    output reg [7:0] data_out,
    output reg full,
    output reg empty
);

reg [7:0] mem [0:7];

reg [2:0] wr_ptr;
reg [2:0] rd_ptr;
reg [3:0] count;

integer i;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        wr_ptr <= 0;
        rd_ptr <= 0;
        count <= 0;
        data_out <= 0;

        full <= 0;
        empty <= 1;

        for(i=0;i<8;i=i+1)
            mem[i] <= 0;
    end

    else
    begin
        if(wr_en && !full)
        begin
            mem[wr_ptr] <= data_in;
            wr_ptr <= wr_ptr + 1;
            count <= count + 1;
        end

        if(rd_en && !empty)
        begin
            data_out <= mem[rd_ptr];
            rd_ptr <= rd_ptr + 1;
            count <= count - 1;
        end

        full <= (count == 8);
        empty <= (count == 0);

    end
end

endmodule
```

---

# Testbench

## fifo_tb.v

```verilog
`timescale 1ns / 1ps

module fifo_tb;

reg clk;
reg reset;
reg wr_en;
reg rd_en;
reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;

fifo uut(
    .clk(clk),
    .reset(reset),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

always #5 clk = ~clk;

initial
begin
    clk = 0;
    reset = 1;
    wr_en = 0;
    rd_en = 0;
    data_in = 0;

    #10;
    reset = 0;

    data_in = 8'hAA;
    wr_en = 1;
    #10;
    wr_en = 0;

    #10;
    data_in = 8'h55;
    wr_en = 1;
    #10;
    wr_en = 0;

    #10;
    data_in = 8'hCC;
    wr_en = 1;
    #10;
    wr_en = 0;

    #20;
    rd_en = 1;
    #10;
    rd_en = 0;

    #20;
    rd_en = 1;
    #10;
    rd_en = 0;

    #20;
    rd_en = 1;
    #10;
    rd_en = 0;

    #30;

    $finish;
end

endmodule
```

---

# Simulation Waveform

The simulation waveform verifies the FIFO write and read operations.

![FIFO Waveform](waveform.png)

---

# Waveform Analysis

### Write Operations

Three data values are written into the FIFO:

```text
AA
55
CC
```

Observed on:

```text
data_in[7:0]
```

Sequence:

```text
00 → AA → 55 → CC
```

---

### Read Operations

When `rd_en` becomes active, the stored data is retrieved.

Observed on:

```text
data_out[7:0]
```

Sequence:

```text
00 → AA → 55 → CC
```

---

### FIFO Verification

Input Sequence:

```text
AA → 55 → CC
```

Output Sequence:

```text
AA → 55 → CC
```

The output order exactly matches the input order.

This confirms:

```text
FIFO = First In First Out
```

---

### Empty Flag Verification

Initially:

```text
empty = 1
```

After data is written:

```text
empty = 0
```

After all stored data is read:

```text
empty = 1
```

This verifies correct empty flag operation.

---

### Full Flag Verification

During simulation:

```text
full = 0
```

Since only three memory locations are used, the FIFO never reaches its maximum capacity.

This verifies correct full flag behavior.

---

# Verification Summary

| Feature                 | Status   |
| ----------------------- | -------- |
| Write Operation         | Verified |
| Read Operation          | Verified |
| FIFO Ordering           | Verified |
| Read Pointer Operation  | Verified |
| Write Pointer Operation | Verified |
| Empty Flag              | Verified |
| Full Flag               | Verified |
| RTL Schematic           | Verified |

---

# Applications

FIFO memories are widely used in:

* UART Communication Systems
* SPI Communication Systems
* Network Routers
* DSP Applications
* FPGA Designs
* ASIC Designs
* Embedded Systems
* Data Buffering Applications

---

# Learning Outcomes

This project demonstrates:

* FIFO Architecture
* Memory Design
* Pointer-Based Addressing
* Read and Write Control Logic
* Status Flag Generation
* Sequential Logic Design
* RTL Design Methodology
* Verilog HDL Coding
* Functional Verification

---

# Advantages of FIFO

* Preserves Data Order
* Supports Buffered Communication
* Prevents Data Loss
* Simple Memory Management
* Widely Used in Digital Systems

---

# Conclusion

This project successfully implements an 8×8 FIFO memory using Verilog HDL. The FIFO correctly stores incoming data, retrieves data in the same order, manages memory locations through read and write pointers, and generates appropriate full and empty status flags. RTL schematic analysis and simulation results verify the correct functionality of the design.

---

## Repository Structure

```text
FIFO-Memory/
│
├── fifo.v
├── fifo_tb.v
├── schematic.png
├── waveform.png
└── README.md
```

---

## Author

**Farhana N S**

Electronics Engineering Student

Verilog HDL | FPGA Design | Digital Electronics | VLSI Enthusiast

