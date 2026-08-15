

### Overview

This project implements an **8×8 Random Access Memory (RAM)** using **Verilog HDL**. RAM is a digital memory component that allows data to be **stored and retrieved from any memory location using an address**.

The designed RAM consists of:

* **Memory Depth:** 8 locations
* **Data Width:** 8 bits per location
* **Address Width:** 3 bits
* **Total Storage Capacity:** 8 × 8 = **64 bits**

Since 3 address bits can represent 8 different addresses (`000` to `111`), each address selects one 8-bit memory location.

### What is RAM?

**Random Access Memory (RAM)** is a semiconductor memory that provides direct access to individual memory locations. Unlike a FIFO, where data must generally be accessed in the order it was stored, RAM allows the user to **read or write data at any selected address**.

### Write Operation

During a write operation, data is stored in the selected memory location.

**Conditions:**

1. Set `wr_enb = 1`
2. Select the required **3-bit write address**
3. Apply the **8-bit input data**
4. Apply a **positive edge of the clock**
5. The data is stored at the selected address

**Example:**

`wr_enb = 1`
`address = 3'b010`
`data_in = 8'b10101010`

At the positive clock edge, `10101010` is stored in memory location `2`.

### Read Operation

During a read operation, the stored data is retrieved from the selected memory location.

**Conditions:**

1. Set `wr_enb = 0`
2. Select the required **3-bit read address**
3. The corresponding stored data appears at the output

**Example:**

If memory location `2` contains `10101010` and:

`wr_enb = 0`
`address = 3'b010`

then:

`data_out = 8'b10101010`

### Working Principle

#### 1. Write Mode

```text
wr_enb = 1
     ↓
Write Address
     ↓
Address Selection
     ↓
Selected Memory Location
     ↓
Store 8-bit Input Data
```

The write operation takes place on the **positive edge of the clock**.

#### 2. Read Mode

```text
wr_enb = 0
     ↓
Read Address
     ↓
Address Selection
     ↓
Selected Memory Location
     ↓
8-bit Output Data
```

The selected memory location is accessed and its stored data is provided at the output.

### Memory Organization

The RAM contains eight 8-bit locations:

| Address | Memory Location | Data   |
| ------- | --------------- | ------ |
| `000`   | 0               | 8 bits |
| `001`   | 1               | 8 bits |
| `010`   | 2               | 8 bits |
| `011`   | 3               | 8 bits |
| `100`   | 4               | 8 bits |
| `101`   | 5               | 8 bits |
| `110`   | 6               | 8 bits |
| `111`   | 7               | 8 bits |

Thus, the RAM can store **8 different 8-bit values simultaneously**.

### Key Features

* 💾 **8 memory locations**
* 🔢 **3-bit address input**
* 📦 **8-bit data storage per location**
* ⏱️ **Clock-controlled write operation**
* 🔍 **Direct/random access to any memory location**
* 🔄 **Supports both read and write operations**
* ⚡ Suitable for **FPGA and digital system implementations**

### Applications

8×8 RAM can be used in various digital and embedded systems, including:

* 🖥️ **Microprocessors**
* 🔧 **Microcontrollers**
* ⚡ **FPGA-based designs**
* 🚀 **Cache and buffer memory**
* 💾 **Temporary data storage**
* 🔄 **Digital data processing systems**
* 🧩 **Embedded systems**
* 📡 **Communication systems**

### Conclusion

The **8×8 RAM using Verilog HDL** demonstrates the basic operation of digital memory. It provides **8 addressable memory locations**, with each location capable of storing **8 bits of data**. The design illustrates how address lines, control signals, data inputs, and clock signals work together to perform reliable memory **write and read operations**. This project provides a fundamental understanding of RAM architecture and its implementation in FPGA-based digital systems.

