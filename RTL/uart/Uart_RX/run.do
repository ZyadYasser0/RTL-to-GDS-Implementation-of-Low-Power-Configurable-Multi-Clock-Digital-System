vlib work
vlog *.*v
vsim -voptargs=+acc work.UART_RX_TOP_tb
do wave.do
run -all