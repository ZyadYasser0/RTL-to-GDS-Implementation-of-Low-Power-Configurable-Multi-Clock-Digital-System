onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -group tb /UART_RX_TOP_tb/TX_CLK_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/CLK_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/RST_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/PAR_TYP_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/PAR_EN_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/Prescale_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/RX_IN_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/P_DATA_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/Data_valid_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/Parity_Error_tb
add wave -noupdate -group tb /UART_RX_TOP_tb/Stop_Error_tb
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/RX_IN
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/PAR_EN
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/edge_cnt
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/bit_cnt
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/par_err
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/strt_glitch
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/stp_err
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/max_edge
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/half_edge_cnt
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/counter_enable
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/dat_samp_en
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/deser_en
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/par_chk_en
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/strt_chk_en
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/stp_chk_en
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/data_valid
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/current_state
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/next_state
add wave -noupdate -group fsm /UART_RX_TOP_tb/Dut_top/DUT_FSM/en
add wave -noupdate -group sample /UART_RX_TOP_tb/Dut_top/DUT_sampling/RX_IN
add wave -noupdate -group sample /UART_RX_TOP_tb/Dut_top/DUT_sampling/dat_samp_en
add wave -noupdate -group sample /UART_RX_TOP_tb/Dut_top/DUT_sampling/edge_cnt
add wave -noupdate -group sample /UART_RX_TOP_tb/Dut_top/DUT_sampling/prescale
add wave -noupdate -group sample /UART_RX_TOP_tb/Dut_top/DUT_sampling/half_edge_cnt
add wave -noupdate -group sample /UART_RX_TOP_tb/Dut_top/DUT_sampling/sampled_bit
add wave -noupdate -group sample /UART_RX_TOP_tb/Dut_top/DUT_sampling/samples
add wave -noupdate -group deser /UART_RX_TOP_tb/Dut_top/DUT_deserializer/deser_en
add wave -noupdate -group deser /UART_RX_TOP_tb/Dut_top/DUT_deserializer/sampled_bit
add wave -noupdate -group deser /UART_RX_TOP_tb/Dut_top/DUT_deserializer/P_DATA
add wave -noupdate -group counter /UART_RX_TOP_tb/Dut_top/DUT_counter/enable
add wave -noupdate -group counter /UART_RX_TOP_tb/Dut_top/DUT_counter/prescale
add wave -noupdate -group counter /UART_RX_TOP_tb/Dut_top/DUT_counter/edge_cnt
add wave -noupdate -group counter /UART_RX_TOP_tb/Dut_top/DUT_counter/bit_cnt
add wave -noupdate -group counter /UART_RX_TOP_tb/Dut_top/DUT_counter/High
add wave -noupdate -group stop /UART_RX_TOP_tb/Dut_top/DUT_stop/stp_chk_en
add wave -noupdate -group stop /UART_RX_TOP_tb/Dut_top/DUT_stop/sampled_bit
add wave -noupdate -group stop /UART_RX_TOP_tb/Dut_top/DUT_stop/stp_err
add wave -noupdate -group parity /UART_RX_TOP_tb/Dut_top/DUT_parity/sampled_bit
add wave -noupdate -group parity /UART_RX_TOP_tb/Dut_top/DUT_parity/par_chk_en
add wave -noupdate -group parity /UART_RX_TOP_tb/Dut_top/DUT_parity/PAR_TYP
add wave -noupdate -group parity /UART_RX_TOP_tb/Dut_top/DUT_parity/P_DATA
add wave -noupdate -group parity /UART_RX_TOP_tb/Dut_top/DUT_parity/par_err
add wave -noupdate -group parity /UART_RX_TOP_tb/Dut_top/DUT_parity/par_chk
add wave -noupdate -expand -group start /UART_RX_TOP_tb/Dut_top/DUT_start/strt_chk_en
add wave -noupdate -expand -group start /UART_RX_TOP_tb/Dut_top/DUT_start/sampled_bit
add wave -noupdate -expand -group start /UART_RX_TOP_tb/Dut_top/DUT_start/strt_glitch
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {34621 ns} 0}
quietly wave cursor active 1
configure wave -namecolwidth 383
configure wave -valuecolwidth 79
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ns
update
WaveRestoreZoom {0 ns} {144225 ns}
