vlib work
vlog "ALU/*.v" "Clock Divider/*.v" "Clock gate/*.v" "Data Synchronizer/*.v" "FIFO/*.v" "Pulse generator/*.v" "Register File/*.v" "Reset Synchronizer/*.v" "System Controller/*.v" "uart/*.v" SYSTEM_TOP.v SYSTEM_TOP_TB.v
vsim -voptargs=+acc work.SYSTEM_TOP_TB
do wave.do
run -all