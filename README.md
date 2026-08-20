\# UVM AXI Verification Environment



\## Overview



This repository contains an original educational

SystemVerilog/UVM verification environment for a simplified

AXI4-Lite-style memory-mapped slave.



The project demonstrates key ASIC/SoC design verification

concepts including:



\- SystemVerilog

\- UVM

\- AXI-style protocol verification

\- Constrained-random verification

\- Functional coverage

\- SystemVerilog Assertions (SVA)

\- Scoreboard-based data checking

\- Regression testing

\- Python automation

\- RTL and testbench debugging



\---



\## Verification Architecture



The verification environment contains the following UVM

components:



```text

&#x20;                AXI UVM TEST

&#x20;                     |

&#x20;                AXI Environment

&#x20;                     |

&#x20;       --------------------------------

&#x20;       |                |             |

&#x20;    AXI Agent       Scoreboard      Coverage

&#x20;       |

&#x20;  -----------------------

&#x20;  |          |          |

Sequencer   Driver     Monitor

&#x20;  |

Sequences

&#x20;  |

Transactions

```



The driver converts transaction-level stimulus into

interface-level activity.



The monitor observes completed DUT transactions and sends

them to both the scoreboard and functional coverage

components.



The scoreboard maintains a reference memory model and checks

read data against expected values.



\---



\## DUT



The DUT is a simplified AXI4-Lite-style memory-mapped slave.



It contains:



\- 256 memory locations

\- 32-bit data width

\- 8-bit address width

\- Write address channel

\- Write data channel

\- Write response channel

\- Read address channel

\- Read data channel



The design is intentionally simplified for educational

verification purposes.



It is not intended to represent a complete commercial

AXI4-Lite implementation.



\---



\## UVM Components



\### Transaction



`axi\_transaction.sv`



Contains randomized:



\- Read/write operation

\- Address

\- Data



\---



\### Sequences



`axi\_sequences.sv`



Includes:



\- Random transaction sequence

\- Write-only sequence

\- Read-only sequence



\---



\### Sequencer



`axi\_sequencer.sv`



Controls sequence-item communication between sequences and

the driver.



\---



\### Driver



`axi\_driver.sv`



Converts UVM transactions into AXI-style interface signal

activity.



\---



\### Monitor



`axi\_monitor.sv`



Observes completed read/write transactions and publishes

them using a UVM analysis port.



\---



\### Agent



`axi\_agent.sv`



Contains:



\- Sequencer

\- Driver

\- Monitor



\---



\### Scoreboard



`axi\_scoreboard.sv`



Maintains an expected memory model and compares DUT read

results against expected data.



It detects:



\- Data corruption

\- Incorrect read values

\- Unexpected transaction behavior



\---



\### Functional Coverage



`axi\_coverage.sv`



Coverage includes:



\- Read transactions

\- Write transactions

\- Low address range

\- Mid address ranges

\- High address range

\- Data value ranges

\- Operation × address cross coverage



\---



\## SystemVerilog Assertions



Assertions are located in:



```text

assertions/axi\_assertions.sv

```



Checks include:



\- Write address stability during backpressure

\- Write data stability during backpressure

\- Read address stability during backpressure

\- Reset response behavior

\- Write response generation

\- Read response generation



\---



\## Test Scenarios



The environment exercises:



\- Basic write operations

\- Basic read operations

\- Random read/write operations

\- Back-to-back transactions

\- Random addresses

\- Random data

\- Address boundary conditions

\- Read-after-write checking

\- Interface handshakes

\- Backpressure-related signal stability

\- Reset behavior



\---



\## Functional Coverage



The project demonstrates coverage-driven verification using:



\- Covergroups

\- Coverpoints

\- Bins

\- Cross coverage



Coverage is collected from transactions observed by the

monitor.



\---



\## Regression Automation



A Python regression utility is available at:



```text

scripts/regression.py

```



It demonstrates:



\- Random seed execution

\- Simulation log collection

\- PASS/FAIL classification

\- UVM error detection

\- Regression result reporting



The simulator command may need to be adjusted depending on

the local EDA tool configuration.



\---



\## Repository Structure



```text

uvm-axi-verification/

|

├── rtl/

│   └── simple\_axi\_slave.sv

|

├── tb/

│   ├── axi\_if.sv

│   ├── axi\_transaction.sv

│   ├── axi\_sequences.sv

│   ├── axi\_sequencer.sv

│   ├── axi\_driver.sv

│   ├── axi\_monitor.sv

│   ├── axi\_agent.sv

│   ├── axi\_scoreboard.sv

│   ├── axi\_coverage.sv

│   ├── axi\_env.sv

│   ├── axi\_test.sv

│   ├── axi\_pkg.sv

│   └── tb\_top.sv

|

├── assertions/

│   └── axi\_assertions.sv

|

├── scripts/

│   └── regression.py

|

├── docs/

|

├── README.md

└── .gitignore

```



\---



\## Suggested Compilation Order



Compile the files in the following order:



```text

1\. tb/axi\_if.sv

2\. rtl/simple\_axi\_slave.sv

3\. tb/axi\_pkg.sv

4\. assertions/axi\_assertions.sv

5\. tb/tb\_top.sv

```



The `tb` directory should be included in the simulator's

include search path because `axi\_pkg.sv` includes the UVM

class files.



\---



\## Technologies



\- SystemVerilog

\- UVM

\- SystemVerilog Assertions

\- Constrained-Random Verification

\- Functional Coverage

\- Scoreboarding

\- AXI-style protocol verification

\- Python

\- Git

\- GitHub



\---



\## Learning Objectives



This project demonstrates practical understanding of:



\- UVM testbench architecture

\- Sequence-driver handshake

\- Transaction-level modeling

\- Reusable verification components

\- Constrained-random stimulus

\- Functional coverage

\- Assertion-based verification

\- Reference-model checking

\- Simulation debugging

\- Regression automation



\---



\## Disclaimer



This repository is an original educational verification

project developed for learning and portfolio demonstration.



It does not contain proprietary RTL, verification IP,

specifications, test plans, internal documentation, or source

code from any employer or commercial semiconductor project.

