# Simulation Report – Digital Controller

## 1. Introduction

This report documents the functional simulation, waveform observations, timing assumptions and validation approach for the digital controller developed as part of the SWYNEX Technologies internship.

The project uses fictional synthetic practice data and Verilog HDL simulation.

## 2. Objective

- Verify the digital controller logic through simulation.
- Document waveform behaviour.
- Record timing assumptions.
- Compare expected and observed output values.
- Provide reproducible simulation evidence.

## 3. Design Description

The controller implements the Boolean expression:

`output_y = (~reset) & enable & input_a & input_b`

The reset input is active-high.

The output becomes HIGH only when reset is LOW and enable, input_a and input_b are HIGH.

## 4. Simulation Environment

| Item | Description |
|---|---|
| HDL | Verilog |
| Simulator | Icarus Verilog |
| Code editor | Visual Studio Code |
| Waveform viewer | GTKWave |
| Design type | Combinational logic |
| Input data | Synthetic practice dataset |

## 5. Simulation Procedure

1. Review the supplied practice dataset.
2. Open the Verilog design and testbench.
3. Compile the source files using Icarus Verilog.
4. Execute the compiled simulation.
5. Observe the output values.
6. Inspect the generated waveform.
7. Compare expected and observed values.
8. Record results and supporting evidence.

## 6. Timing Assumptions

- The controller is a combinational logic design.
- There is no clock signal.
- Testbench input changes occur at defined simulation intervals.
- Output values are observed after input changes.
- Simulation timing is based on the testbench timescale.
- Physical propagation delay is not measured.
- No physical timing signoff is claimed.

## 7. Validation Summary

The following validation categories are included:

| Test ID | Test case | Expected result | Observed result | Status |
|---|---|---|---|---|
| T01 | Normal input | 1 | Pending verification | Pending |
| T02 | Missing/unknown input | X | Pending verification | Pending |
| T03 | Constraint violation | X | Pending verification | Pending |

The expected and observed values must be confirmed using actual simulator output before assigning PASS or FAIL.

## 8. Waveform Analysis

The waveform is used to inspect the relationship between input transitions and output response.

When reset is HIGH, the output is LOW. When reset is LOW and all other required inputs are HIGH, the output becomes HIGH.

The waveform evidence is included separately in the Evidence folder.

## 9. Input Data and Assumptions

The supplied practice dataset contains 16 intended records and six fields:

- case_id
- reset
- enable
- input_a
- input_b
- expected_output

The original input data is preserved. Any formatting issues or synthetic validation inputs are documented separately.

## 10. Limitations

- The project uses synthetic practice data.
- Results are based on RTL simulation.
- No physical hardware testing is performed.
- No gate-level timing or static timing analysis is performed.
- No setup-time, hold-time or physical signoff is claimed.

## 11. Reproducibility

Compile the design and testbench:

`iverilog -o controller_sim digital_controller.v digital_controller_tb.v`

Run the simulation:

`vvp controller_sim`

Review the simulator output and waveform evidence.

## 12. Conclusion

The project documents the functional behaviour, timing assumptions, waveform observations and validation approach of the digital controller.

The final submission is intended to provide a clear and reproducible simulation report without claiming physical timing signoff.

**Internship:** SWYNEX Technologies  
**Task:** Document Timing and Results  
**Project:** Simulated Digital Controller  
**Status:** In Progress – Final simulation evidence verification pending.
