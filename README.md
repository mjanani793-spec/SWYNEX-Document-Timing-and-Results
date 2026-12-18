# SWYNEX-Document-Timing-and-Results
Digital Controller – Waveform Analysis, Timing Documentation and Simulation Report | SWYNEX Internship Task 4



# SWYNEX Internship – Task 4: Document Timing and Results

## Project Overview
This project documents the timing behaviour, simulation waveforms, and verification results of a simulated digital controller as part of the SWYNEX Technologies internship.

The project continues the work completed in Tasks 1, 2, and 3. It uses fictional synthetic practice data and Verilog HDL simulation. The purpose is to document waveform behaviour, timing assumptions, and validation results without claiming physical timing signoff.

## Project Objective
- Document digital controller waveform behaviour.
- Explain input and output timing relationships.
- Record simulation timing assumptions.
- Compare expected and observed output values.
- Validate normal, missing/unknown-input, and constraint-violation cases.
- Prepare a reproducible simulation report.

## Digital Controller Logic

The controller implements the following Boolean expression:

`output_y = (~reset) & enable & input_a & input_b`

### Signal Description

| Signal | Direction | Description |
|---|---|---|
| reset | Input | Active-high reset |
| enable | Input | Enables controller operation |
| input_a | Input | First logic input |
| input_b | Input | Second logic input |
| output_y | Output | Controller output |

The output becomes HIGH only when reset is LOW and enable, input_a, and input_b are HIGH.

## Project Workflow

1. Review the supplied practice-data.csv and data-dictionary.csv.
2. Refer to the Verilog design and testbench from previous tasks.
3. Execute the testbench using Icarus Verilog.
4. Inspect and document simulation waveforms.
5. Record timing assumptions and signal transitions.
6. Compare expected and observed results.
7. Prepare the simulation report and validation evidence.

## Tools and Technologies

- Verilog HDL
- Icarus Verilog Simulator
- Visual Studio Code
- GTKWave (waveform inspection)
- GitHub (project documentation and version control)

## Timing Assumptions

- Simulation time unit and precision are defined by the testbench.
- Input signals are applied at documented simulation intervals.
- The design is treated as a combinational logic circuit.
- No clock signal is present in the current controller design.
- RTL simulation results represent logical behaviour, not measured physical propagation delays.
- No physical timing signoff or hardware verification is claimed.

## Validation

The project includes at least three validation categories:

1. Normal input operation.
2. Missing or unknown input simulation case.
3. Constraint violation simulation case.

Each validation case records:
- Test ID
- Test condition
- Expected result
- Observed result
- PASS/FAIL status
- Supporting evidence

Validation status will be updated only after actual simulation results are verified.

## Input Data

The supplied practice dataset contains 16 synthetic records and six fields:

`case_id, reset, enable, input_a, input_b, expected_output`

The original input is preserved. Any formatting corrections or synthetic test cases will be separately documented in the working files.

## Repository Structure

- `README.md` – Project overview and instructions.
- `Documents/` – Timing analysis, waveform analysis, and simulation report.
- `Working/` – Verilog source, testbench, practice data, and validation results.
- `Evidence/` – Simulation output, waveform, and validation screenshots.

## Limitations

- This project uses fictional practice data.
- Results are based on RTL simulation.
- No physical hardware measurements are included.
- No transistor-level analysis, static timing analysis, or physical timing signoff is performed.
- Unknown and high-impedance input cases are synthetic simulation tests.

## Reproducibility

To reproduce the simulation:

1. Install Icarus Verilog.
2. Open the project in Visual Studio Code.
3. Open the Working directory in the terminal.
4. Compile the design and testbench:

   `iverilog -o controller_sim digital_controller.v digital_controller_tb.v`

5. Run the simulation:

   `vvp controller_sim`

6. Review the generated output and compare it with the validation records.

## Project Status

Task 4 – Document Timing and Results: In Progress

The final status will be updated after timing documentation, simulation report, validation, and evidence review are completed.

---

**Internship Project:** SWYNEX Technologies  
**Project:** Simulated Digital Controller  
**Task:** Document Timing and Results
