# VLSI Digital Design Internship – Task 1

## Project Title: Digital Controller Logic Specification

### 1. Project Overview

This project is part of the VLSI Digital Design Internship. The objective is to specify a digital logic function, implement it using Verilog HDL, and verify its functionality through simulation.

### 2. Input and Output Signals

The digital controller consists of four input signals and one output signal.

| Signal   | Description              |
| reset    | Active-HIGH reset input  |
| enable   | Controller enable signal |
| input_a  | First data input         |
| input_b  | Second data input        |
| output_y | Controller output        |

### 3. Truth Table

| Reset | Enable | A | B | Output Y |
| 0     | 0      | 0 | 0 | 0        |
| 0     | 0      | 0 | 1 | 0        |
| 0     | 0      | 1 | 0 | 0        |
| 0     | 0      | 1 | 1 | 0        |
| 0     | 1      | 0 | 0 | 0        |
| 0     | 1      | 0 | 1 | 0        |
| 0     | 1      | 1 | 0 | 0        |
| 0     | 1      | 1 | 1 | 1        |
| 1     | 0      | 0 | 0 | 0        |
| 1     | 0      | 0 | 1 | 0        |
| 1     | 0      | 1 | 0 | 0        |
| 1     | 0      | 1 | 1 | 0        |
| 1     | 1      | 0 | 0 | 0        |
| 1     | 1      | 0 | 1 | 0        |
| 1     | 1      | 1 | 0 | 0        |
| 1     | 1      | 1 | 1 | 0        |

### 4. Boolean Expression

The derived Boolean expression is:

**Y = (~reset) & enable & input_a & input_b**

The output becomes HIGH only when reset is LOW and enable, input_a and input_b are HIGH.

### 5. Design Implementation

The design was implemented using Verilog HDL.

Design file: `controller.v`

The circuit uses a continuous assignment statement to implement the combinational logic.

### 6. Tools Used

- EDA Playground
- Icarus Verilog Simulator
- Verilog HDL
- GitHub for project hosting

### 7. Clock and Reset Assumptions

- The design is combinational and does not require a clock signal.
- Reset is active HIGH.
- When reset is HIGH, the output is forced LOW.
- When reset is LOW, the output depends on enable, input_a and input_b.
- All inputs are assumed to be binary values (0 or 1).

### 8. Simulation and Verification

A Verilog testbench was developed to verify all possible combinations of the four binary input signals.

Simulation results:

- Total test cases: 16
- Passed test cases: 16
- Failed test cases: 0
- Pass percentage: 100%

The observed output matched the expected output for all 16 test cases.

### 9. Validation

Three validation cases were checked using the simulation results:

| Test                              | Expected | Observed | Result |
| All inputs LOW                    | 0        | 0        | PASS   |
| Valid active condition            | 1        | 1        | PASS   |
| Reset HIGH, all other inputs HIGH | 0        | 0        | PASS   |

### 10. Assumptions and Limitations

- Only binary input combinations are considered.
- Missing and invalid input handling is not defined by the supplied binary dataset.
- Clocked behaviour is not implemented because the specified logic is combinational.
- The design has been verified through simulation, not physical hardware testing.

### 11. Conclusion

The digital controller logic was successfully specified and implemented using Verilog HDL.

All 16 possible binary input combinations were simulated successfully, with zero failures.

This project provided practical experience in truth table generation, Boolean algebra, Verilog coding, testbench development and functional verification.

**Project Status: Simulation Completed Successfully – 16/16 PASS.**
Project Status: Simulation Completed Successfully – 16/16 PASS.
