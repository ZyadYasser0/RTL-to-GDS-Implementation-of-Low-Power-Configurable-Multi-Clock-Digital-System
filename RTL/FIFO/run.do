vlib work
vlog *.*v
vsim -voptargs=+acc work.FIFO_TOP_tb
do wave.do
run -all