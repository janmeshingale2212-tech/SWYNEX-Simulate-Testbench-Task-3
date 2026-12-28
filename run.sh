#!/bin/sh
# Run from the repository root: sh run.sh
set -e
mkdir -p results
iverilog -g2012 -o results/sim.vvp rtl/controller.v tb/tb_controller.v
for name in practice-data synthetic-missing synthetic-empty synthetic-invalid synthetic-wrong-expected; do
    vvp results/sim.vvp +DATA=data/$name.csv > results/log-$name.txt
    cp waves.vcd results/waves-$name.vcd
    echo "$name: $(grep RESULT results/log-$name.txt)"
done
rm waves.vcd results/sim.vvp
