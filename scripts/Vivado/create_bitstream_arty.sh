#!/bin/sh
set -e

echo "Running synthesis/implementation/bitstream generation in Vivado"
/opt/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source create_bitstream_arty.tcl || exit 1
