onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group {Tb signals} -color Red /UART_TX_TOP_tb/RST_tb
add wave -noupdate -expand -group {Tb signals} -color Blue /UART_TX_TOP_tb/CLK_tb
add wave -noupdate -expand -group {Tb signals} /UART_TX_TOP_tb/P_Data_tb
add wave -noupdate -expand -group {Tb signals} /UART_TX_TOP_tb/DATA_VALID_tb
add wave -noupdate -expand -group {Tb signals} /UART_TX_TOP_tb/PAR_EN_tb
add wave -noupdate -expand -group {Tb signals} /UART_TX_TOP_tb/PAR_TYP_tb
add wave -noupdate -expand -group {Tb signals} /UART_TX_TOP_tb/TX_OUT_tb
add wave -noupdate -expand -group {Tb signals} /UART_TX_TOP_tb/busy_tb
add wave -noupdate -expand -group {Tb signals} /UART_TX_TOP_tb/consecutive_frames
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/PAR_EN
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/Data_valid
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/SER_DONE
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/SER_EN
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/busy
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/sel_mux
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/current_state
add wave -noupdate -expand -group {FSM signals} /UART_TX_TOP_tb/DUT5/DUT3/next_state
add wave -noupdate -expand -group {Serializer signals} /UART_TX_TOP_tb/DUT5/DUT1/EN
add wave -noupdate -expand -group {Serializer signals} /UART_TX_TOP_tb/DUT5/DUT1/P_Data
add wave -noupdate -expand -group {Serializer signals} /UART_TX_TOP_tb/DUT5/DUT1/Serial_Data
add wave -noupdate -expand -group {Serializer signals} /UART_TX_TOP_tb/DUT5/DUT1/Done
add wave -noupdate -expand -group {Serializer signals} /UART_TX_TOP_tb/DUT5/DUT1/serial_counter
add wave -noupdate -expand -group {Serializer signals} /UART_TX_TOP_tb/DUT5/DUT1/Parallel_Data
add wave -noupdate -expand -group {Serializer signals} /UART_TX_TOP_tb/DUT5/DUT1/start_flag
add wave -noupdate -expand -group {Parity signals} /UART_TX_TOP_tb/DUT5/DUT2/EN
add wave -noupdate -expand -group {Parity signals} /UART_TX_TOP_tb/DUT5/DUT2/Parallel_Data
add wave -noupdate -expand -group {Parity signals} /UART_TX_TOP_tb/DUT5/DUT2/PAR_TYP
add wave -noupdate -expand -group {Parity signals} /UART_TX_TOP_tb/DUT5/DUT2/Par_bit
add wave -noupdate -expand -group {Mux Signals} /UART_TX_TOP_tb/DUT5/DUT4/sel
add wave -noupdate -expand -group {Mux Signals} /UART_TX_TOP_tb/DUT5/DUT4/Ser_Data
add wave -noupdate -expand -group {Mux Signals} /UART_TX_TOP_tb/DUT5/DUT4/Par_bit
add wave -noupdate -expand -group {Mux Signals} /UART_TX_TOP_tb/DUT5/DUT4/TX_OUT
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {28481 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 130
configure wave -valuecolwidth 39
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
WaveRestoreZoom {0 ps} {210475 ps}
