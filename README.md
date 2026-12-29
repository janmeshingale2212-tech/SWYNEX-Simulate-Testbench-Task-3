# SWYNEX Task 3: Simulate testbench

A self-checking testbench for the controller from Task 1. The output is 1 only when reset is 0 and enable, input_a and input_b are all 1. It updates on the rising clock edge.

## Files
- `rtl/controller.v`: design under test (same as Task 1)
- `tb/tb_controller.v`: testbench
- `data/`: supplied CSV files and `synthetic-*.csv` test inputs
- `results/`: logs, waveforms, screenshots and `validation.csv`
- `run.sh`: runs all simulations

## Process
The testbench reads and validates each CSV row, drives the controller, compares expected and observed outputs, and records a log and waveform.

## How to run
With Icarus Verilog 12.0:

```
sh run.sh
```

On EDA Playground, put `controller.v` in design.sv and `tb_controller.v` in testbench.sv, and add `practice-data.csv`. Change the default path from `data/practice-data.csv` to `practice-data.csv`, tick "Open EPWave after run" and click Run.

## Changes from Task 1
- Rows with missing, extra or non-binary values are reported and rejected.
- The data file can be chosen with `+DATA=`.
- Added synchronous reset and enable timing checks.
- Added a final PASS/FAIL result (an empty file is a FAIL).

## Results
The practice data passed all 22 checks (16 data rows and 6 timing checks). The four synthetic files end in `RESULT: FAIL` on purpose, showing that bad input and mismatches are detected. See `results/validation.csv`.

With `enable` temporarily removed from the design, the testbench reported 2 errors.

## Assumptions
- Single clock with a 10 ns period.
- Reset is synchronous, active high, and has priority over enable.
- Inputs change on the falling edge; the output is checked 1 ns after the rising edge.
- The data does not specify clock or reset behaviour, so these are design choices.

## Limitations
- RTL simulation only, with no synthesis or hardware test.
- No setup/hold timing analysis.
- No code coverage measured.
- Case IDs are read as 3 characters.
