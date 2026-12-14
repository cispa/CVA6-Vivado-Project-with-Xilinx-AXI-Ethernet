#!/bin/bash

TOPDIR=$(realpath $(dirname $0)/../..)
echo "Assuming topdir $TOPDIR"

echo "Removing old project"
rm -rf project_arty 2>/dev/null

echo "Generating cva6 source list"

export HAS_ETHERNET=0 
export HAS_ETHERNET_XLNX=0
(cd ../../hardware/include/cva6; pwd; make fpga-source-list; make src/bootrom/bootrom_64.sv BOARD=arty_a7_100)
if [ -d vivado-library ];
then
    echo "Digilent pmod library exists";
else
    echo "Retrieving digilent pmods"
    git clone -b master --depth 1 https://github.com/Digilent/vivado-library.git || exit 1
fi

if [ -d vivado-boards ];
then
    echo "Digilent boards exist!";
else
    echo "Retrieving digilent boards!";
    git clone -b master --depth 1 https://github.com/Digilent/vivado-boards.git || exit 1
fi

echo "Creating Vivado project"
/opt/Xilinx/Vivado/2024.2/bin/vivado -mode batch -source create_project_arty.tcl || exit 1
