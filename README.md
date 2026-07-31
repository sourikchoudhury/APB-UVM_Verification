# APB Protocol Verification using UVM

## Overview

This project implements a complete **AMBA APB (Advanced Peripheral Bus) verification environment** using the **Universal Verification Methodology (UVM)** in **SystemVerilog**.

The verification environment is designed using industry-standard UVM architecture including driver, monitor, sequencer, agent, environment, scoreboard, functional coverage, constrained-random sequences, protocol assertions, multiple directed test cases and regression testing.

The DUT consists of an APB Master communicating with two APB Slaves through an APB Top module.

---

# Project Features

- APB Master RTL
- APB Slave RTL
- APB Top Integration
- UVM Based Verification Environment
- Driver
- Monitor
- Sequencer
- Agent
- Environment
- Scoreboard
- Functional Coverage
- SystemVerilog Assertions
- Constrained Random Verification
- Directed Verification
- Regression Test
- Two APB Slaves
- Multiple Verification Scenarios

---

# UVM Architecture

<h2 align="center">UVM Verification Architecture</h2>

<p align="center">
    <img src="docs\UVM_Verification_architecture.png" width="1000">
</p>

---

# DUT Architecture

<h2 align="center">APB RTL Architecture</h2>

<p align="center">
    <img src="docs\APB_RTL_Architecture.png" width="1000">
</p>

---

# Directory Structure

```
APB-UVM-Verification
│
├── rtl
│   ├── apb_master.sv
│   ├── apb_slave.sv
│   └── apb_top.sv
│
├── tb
│   ├── apb_if.sv
│   ├── apb_pkg.sv
│   ├── apb_assertions.sv
│   ├── tb_top.sv
│   │
│   ├── Transaction
│   │   └── apb_transaction.sv
│   │
│   ├── Agent
│   │   ├── apb_driver.sv
│   │   ├── apb_monitor.sv
│   │   ├── apb_sequencer.sv
│   │   └── apb_agent.sv
│   │
│   ├── Environment
│   │   ├── apb_scoreboard.sv
│   │   ├── apb_coverage.sv
│   │   └── apb_env.sv
│   │
│   ├── Sequences
│   │   ├── apb_base_sequence.sv
│   │   ├── apb_write_sequence.sv
│   │   ├── apb_read_sequence.sv
│   │   ├── apb_random_sequence.sv
│   │   ├── apb_sequential_sequence.sv
│   │   ├── apb_corner_sequence.sv
│   │   ├── apb_slave1_sequence.sv
│   │   └── apb_slave2_sequence.sv
│   │
│   └── Tests
│       ├── apb_base_test.sv
│       ├── apb_write_test.sv
│       ├── apb_read_test.sv
│       ├── apb_random_test.sv
│       ├── apb_sequential_test.sv
│       ├── apb_corner_test.sv
│       ├── apb_slave1_test.sv
│       ├── apb_slave2_test.sv
│       └── apb_regression_test.sv
│
├── docs
│
├── results
│
└── README.md
```

---

# Verification Components



  Component              Description
  ----------------- -------------------------------------------
  Interface         Connects DUT and UVM Components
  Transaction       APB Transaction Object
  Driver            Drives Transactions to DUT
  Monitor           Captures DUT Activity
  Sequencer         Sends Transactions to Driver
  Agent             Encapsulates Driver, Monitor and Sequencer
  Scoreboard        Checks DUT Correctness
  Coverage          Functional Coverage Collection
  Assertions        APB Protocol Checking
  Environment       Top Verification Environment

---

# Verification Test Cases


  Test              Description
  ----------------- -------------------------------------------
  Base Test         Builds and configures the UVM environment
  Write Test        Verifies APB write operations
  Read Test         Verifies APB read operations
  Random Test       Constrained-random verification
  Sequential Test   Multiple back-to-back transactions
  Corner Test       Boundary address/data verification
  Slave 1 Test      Verifies Slave-1 address space
  Slave 2 Test      Verifies Slave-2 address space
  Regression Test   Executes all verification scenarios

---

# Functional Coverage

The verification environment includes functional coverage to measure protocol verification completeness.

Coverage includes:

-   Read coverage
-   Write coverage
-   Address coverage
-   Data coverage
-   Sequential transfer coverage
-   Corner-case coverage
-   Slave selection coverage

---

# SystemVerilog Assertions


    No. Assertion
  ----- --------------------------------------------------
      1 Reset clears control signals
      2 No transaction during reset
      3 Read and Write are mutually exclusive
      4 Read/Write requires Transfer
      5 Transfer contains exactly one command
      6 Write address remains stable
      7 Read address remains stable
      8 Write data remains stable
      9 Write address within valid range
     10 Read address within valid range
     11 Control signals never become X/Z during transfer
     12 Read data valid during read transactions

**Status:** All 12 assertions compile successfully and pass during
simulation.
---


# Running the Simulation

Run any desired UVM test by specifying the test name.

Examples:

```
+UVM_TESTNAME=apb_write_test
```

```
+UVM_TESTNAME=apb_read_test
```

```
+UVM_TESTNAME=apb_random_test
```

```
+UVM_TESTNAME=apb_sequential_test
```

```
+UVM_TESTNAME=apb_corner_test
```

```
+UVM_TESTNAME=apb_slave1_test
```

```
+UVM_TESTNAME=apb_slave2_test
```

```
+UVM_TESTNAME=apb_regression_test
```

---

# Simulation Results

The verification environment successfully performs:

- Environment Build
- APB Write Verification
- APB Read Verification
- Random Verification
- Sequential Verification
- Corner Case Verification
- Slave-1 Verification
- Slave-2 Verification
- Regression Verification
- Functional Coverage Collection
- Protocol Assertion Checking

---

# Tools Used

- SystemVerilog
- Universal Verification Methodology (UVM 1.2)
- Synopsys VCS
- EDA Playground

---

# Future Improvements

- APB Wait-State Verification
- APB Error Response Verification
- APB Register Model (UVM RAL)
- APB Functional Coverage Expansion
- Assertion Coverage
- Formal Verification Support

---

# Author

**Sourik Choudhury**

Electronics and Communication Engineering

Verification | RTL Design | SystemVerilog | UVM | VLSI

[GitHub](https://github.com/sourikchoudhury)
[LinkdIn](https://www.linkedin.com/in/sourik-choudhury-332b72248/)