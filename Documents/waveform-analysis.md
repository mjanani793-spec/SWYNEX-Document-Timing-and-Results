# Waveform Analysis – Digital Controller

## 1. Objective

This document explains the simulated waveform behaviour of the digital controller developed for SWYNEX Technologies Internship Task 4.

The purpose is to observe input signal transitions and verify the corresponding output behaviour using Verilog simulation.

## 2. Design Logic

The controller uses the following Boolean expression:

`output_y = (~reset) & enable & input_a & input_b`

The output becomes HIGH only when reset is LOW and all other input signals are HIGH.

## 3. Signals Observed

| Signal | Description |
|---|---|
| reset | Active-high reset input |
| enable | Controller enable input |
| input_a | First logic input |
| input_b | Second logic input |
| output_y | Controller output |

## 4. Waveform Observation Conditions

The following conditions are considered during waveform analysis.

| Test condition | Expected output |
|---|---|
| reset = 1 | 0 |
| enable = 0 | 0 |
| input_a = 0 | 0 |
| input_b = 0 | 0 |
| reset = 0, enable = 1, input_a = 1, input_b = 1 | 1 |

## 5. Waveform Interpretation

1. When reset is HIGH, the output remains LOW.
2. When enable is LOW, the output remains LOW.
3. When either input_a or input_b is LOW, the output remains LOW.
4. When all required conditions are satisfied, the output becomes HIGH.
5. When any required condition becomes inactive, the output returns LOW.

## 6. Simulation Time Interpretation

The waveform is examined using the simulation time scale specified in the testbench.

Input transitions are applied at defined simulation intervals. The output is observed after each input update.

The waveform represents functional RTL simulation behaviour. It does not provide measured physical propagation delays.

## 7. Evidence

The following evidence is intended to support this analysis:

- Verilog design source screenshot.
- Testbench simulation output screenshot.
- GTKWave waveform screenshot.
- Validation result screenshot.

Actual simulation screenshots and results must be added after verification.

## 8. Limitations

- Waveforms are generated from RTL simulation.
- No physical hardware measurements are performed.
- No gate-level timing analysis is included.
- No setup-time or hold-time verification is performed.
- No physical timing signoff is claimed.

## 9. Conclusion

The waveform analysis describes how the digital controller output responds to changes in reset, enable, input_a and input_b.

The observations support the functional verification and timing documentation of the digital controller.

**Project:** SWYNEX Digital Controller  
**Assignment:** Document Timing and Results  
**Status:** Waveform documentation prepared; evidence verification pending.
