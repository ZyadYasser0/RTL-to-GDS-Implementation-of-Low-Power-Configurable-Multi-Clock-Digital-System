onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/REF_CLK_tb
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/UART_CLK_tb
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/RST_tb
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/RX_IN_tb
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/TX_OUT_tb
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/Parity_Error_tb
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/Stop_Error_tb
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/TX_CLK
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/TX/TX_FRAME
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/TX/i
add wave -noupdate -expand -group tb /SYSTEM_TOP_TB/TX/Expected_Data
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/CLK
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/RST
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/current_state
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/next_state
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/ALU_OUT
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/OUT_Valid
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/ALU_FUN
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/EN
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/CLK_EN
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/Address
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/WrEn
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/RdEn
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/WrData
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/RdData
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/RdData_Valid
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/RX_P_DATA
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/RX_D_VLD
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/clk_div_en
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/FIFO_FULL
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/TX_D_VLD
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/TX_P_DATA
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/Address_en
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/Address_REG
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/FIFO_ALU_EN
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/FIFO_RD_EN
add wave -noupdate -group SYS_CTRL /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/SYS_CTRL_DUT/FIFO_ALU_RD_REG
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/CLK
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/RST
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/WrEn
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/RdEn
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/WrData
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/Address
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/RdData
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/RdData_Valid
add wave -noupdate -group reg -radix hexadecimal /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/REG0
add wave -noupdate -group reg -radix hexadecimal /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/REG1
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/REG2
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/REG3
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/i
add wave -noupdate -group reg /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/Register_File_DUT/Register
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/W_CLK
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/W_RST
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/W_INC
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/R_CLK
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/R_RST
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/R_INC
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/WR_DATA
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/RD_DATA
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/FULL
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/EMPTY
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/wptr
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/waddr
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/rq2_wptr
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/rptr
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/raddr
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/rq2_rptr
add wave -noupdate -group FIFO /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/FIFO_DUT/DUT_MEM/mem
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/DATA_WIDTH
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/TX_CLK
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/RX_CLK
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/RST
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/PAR_TYP
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/PAR_EN
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/Prescale
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/TX_IN_P
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/TX_IN_V
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/RX_IN_S
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/TX_OUT_S
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/TX_OUT_V
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/RX_OUT_P
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/RX_OUT_V
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/Parity_Error
add wave -noupdate -group UART /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/UART_DUT/Stop_Error
add wave -noupdate -group {PULSE GEN} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/pulse_gen_dut/CLK
add wave -noupdate -group {PULSE GEN} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/pulse_gen_dut/RST
add wave -noupdate -group {PULSE GEN} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/pulse_gen_dut/LVL_SIG
add wave -noupdate -group {PULSE GEN} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/pulse_gen_dut/PULSE_SIG
add wave -noupdate -group {PULSE GEN} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/pulse_gen_dut/pulse_reg
add wave -noupdate -group {PULSE GEN} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/pulse_gen_dut/in_reg
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/Unsync_bus
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/bus_enable
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/CLK
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/RST
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/sync_bus
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/enable_pulse
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/sync
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/pulse_reg
add wave -noupdate -group {DATA SYNC} /SYSTEM_TOP_TB/SYSTEM_TOP_DUT/DATA_SYNC_DUT/pulse_out
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {511403406 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {192129860 ps}
