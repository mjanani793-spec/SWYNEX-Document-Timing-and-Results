# Timing Analysis – Digital Controller

## 1. Objective

The objective of this document is to describe the timing behaviour and signal transitions of the simulated digital controller developed as part of the SWYNEX Technologies internship Task 4.

This analysis focuses on RTL simulation timing assumptions and waveform observations. It does not represent physical timing signoff.

## 2. Design Under Test

The digital controller is implemented using the following Boolean expression:

`output_y = (~reset) & enable & input_a & input_b`

### Input and Output Signals

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Active-high reset signal |
| enable | Input | Controller enable signal |
| input_a | Input | First logic input |
| input_b | Input | Second logic input |
| output_y | Output | Result of the logic operation |

## 3. Timing Characteristics

The design is a combinational logic circuit. It does not contain a clock signal or sequential storage elements.

The output depends directly on the current input conditions.

- When reset = 1, output_y = 0.
- When reset = 0 and enable = 0, output_y = 0.
- When reset = 0 and either input_a or input_b is 0, output_y = 0.
- When reset = 0, enable = 1, input_a = 1 and input_b = 1, output_y = 1.

## 4. Simulation Timing Assumptions

1. The design is evaluated using RTL simulation.
2. The testbench applies input combinations at defined simulation intervals.
3. The testbench time unit is defined using the Verilog timescale directive.
4. The output is observed after the input values are applied and the simulation has had time to evaluate the combinational logic.
5. No clock period or clock frequency is applicable because the design is combinational.
6. No physical propagation delay is assumed or measured.

## 5. Reset Behaviour

The reset signal is active-high.

When reset is HIGH, the inverted reset term becomes LOW. Therefore, the output remains LOW regardless of the other input values.

When reset is LOW, the controller evaluates the enable, input_a and input_b conditions.

## 6. Input Transition Analysis

The following conditions are considered during waveform analysis:

| Condition | Expected output |
|---|---|
| Reset changes from 0 to 1 | 0 |
| Enable changes from 1 to 0 | 0 |
| Input A changes from 1 to 0 | 0 |
| Input B changes from 1 to 0 | 0 |
| All required inputs are active | 1 |

These are logical expectations based on the implemented Boolean expression. Actual waveform observations must be verified using the simulation output.

## 7. Timing Limitations

- The analysis is based on functional RTL simulation.
- Physical propagation delay is not measured.
- Setup time and hold time are not evaluated.
- Clock-to-Q delay is not applicable.
- No FPGA or ASIC hardware measurements are included.
- No static timing analysis or physical timing signoff is performed.

## 8. Conclusion

The timing analysis describes the logical relationship between the controller inputs and output. The waveform observations and simulation results will be used to support the final Task 4 simulation report.

**Project:** SWYNEX Digital Controller  
**Assignment:** Document Timing and Results  
**Status:** Timing documentation prepared; simulation evidence verification pending.
