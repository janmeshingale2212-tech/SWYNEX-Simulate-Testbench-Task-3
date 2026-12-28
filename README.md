# SWYNEX-Simulate-Testbench-Task-3-
## Testbench
A self-checking testbench for the controller developed for Task 1. Output is 1 when reset is 0 and both enable, input_a and input_b are 1. Output is captured on the rising clock edge.

# Files
rtl/controller.v – design to be tested (same as for Task 1)
tb/tb_controller.v – testbench
data/ – original and `synthetic-*.csv` generated test data
results/ – simulation results and waveforms (.vcd) plus validation.csv
run.sh – executes all simulations.

## Process
practice-data.csv is read and checked by the testbench. The controller is then driven and the actual and expected results compared. Both are recorded along with waveforms.

## To run
Icarus Verilog 12.0
sh run.sh
For EDA Playground:Place controller.v in design.sv and tb_controller.v in testbench.sv. Add a practice-data.csv file and modify the default data file reference (data/practice-data.csv) to point to practice-data.csv. Use Icarus Verilog 12.0 and check ‘Open EPWave after run’ before pressing Run.

## Differences from Task 1
Any rows containing invalid or additional information (and those with non-binary information) are identified and rejected (rather than being ignored). The data file may be specified using +DATA=. Additional checks have been introduced to verify both the synchronous reset and enable signals. A PASS/FAIL RESULT is provided (empty file indicates FAIL).

## Results
As mentioned, 22 checks (16 from the practice data and 6 timing related) were made for the practice data – with no errors identified. However, the four synthetic data sets do RESULT in an intentional ‘RESULT: FAIL’ to demonstrate that both invalid data and discrepancies are recognised. See results/validation.csv.

As mentioned earlier I also modified my design (deleting the enable signal) and the testbench recognised 2 errors.

## Assumptions
Single clock (period = 10ns).
Reset is synchronous and takes precedence over enable – both are active high.
Inputs switch on the falling clock edge and output is checked 1 ns after the rising edge.
