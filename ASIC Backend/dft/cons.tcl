
# Constraints
# ----------------------------------------------------------------------------
#
# 1. Master Clock Definitions
#
# 2. Generated Clock Definitions
#
# 3. Clock Uncertainties
#
# 4. Clock Latencies 
#
# 5. Clock Relationships
#
# 6. set input/output delay on ports
#
# 7. Driving cells
#
# 8. Output load
####################################################################################
           #########################################################
                  #### Section 0 : DC Variables ####
           #########################################################
#################################################################################### 

# Prevent assign statements in the generated netlist (must be applied before compile command)
set_fix_multiple_port_nets -all -buffer_constants -feedthroughs
####################################################################################
           #########################################################
                  #### Section 1 : Clock Definition ####
           #########################################################
#################################################################################### 
# 1. Master Clock Definitions 
# 2. Generated Clock Definitions
# 3. Clock Latencies
# 4. Clock Uncertainties
# 4. Clock Transitions
####################################################################################
set REF_CLK_NAME MASTER_REF_CLK
set REF_CLK_PER 10

set UART_CLK_NAME MASTER_UART_CLK
set UART_CLK_PER 271.267

set TX_CLK_PER [expr $UART_CLK_PER * 32]

set CLK_SETUP_SKEW 0.2
set CLK_HOLD_SKEW 0.1
set CLK_LAT 0
set CLK_RISE 0.05
set CLK_FALL 0.05

create_clock -name $REF_CLK_NAME  -period $REF_CLK_PER -waveform "0 [expr $REF_CLK_PER/2]" [get_ports REF_CLK]
create_clock -name $UART_CLK_NAME -period $UART_CLK_PER -waveform "0 [expr $UART_CLK_PER/2]" [get_ports UART_CLK]

create_generated_clock -master_clock $REF_CLK_NAME -source [get_ports REF_CLK] \
                       -name "ALU_CLK" [get_port CLK_GATE_DUT/GATED_CLK] \
                       -divide_by 1

create_generated_clock -master_clock $UART_CLK_NAME -source [get_ports UART_CLK] \
                       -name "RX_CLK" [get_port RX_ClkDiv_dut/o_div_clk] \
                       -divide_by 1

create_generated_clock -master_clock $UART_CLK_NAME -source [get_ports UART_CLK] \
                       -name "TX_CLK" [get_port TX_ClkDiv_dut/o_div_clk] \
                       -divide_by 32

set_clock_uncertainty -setup $CLK_SETUP_SKEW [get_clocks "$REF_CLK_NAME $UART_CLK_NAME ALU_CLK RX_CLK TX_CLK"]
set_clock_uncertainty -hold $CLK_HOLD_SKEW   [get_clocks "$REF_CLK_NAME $UART_CLK_NAME ALU_CLK RX_CLK TX_CLK"]
set_clock_transition -rise $CLK_RISE  [get_clocks "$REF_CLK_NAME $UART_CLK_NAME"]
set_clock_transition -fall $CLK_FALL  [get_clocks "$REF_CLK_NAME $UART_CLK_NAME"]
set_clock_latency $CLK_LAT [get_clocks "$REF_CLK_NAME $UART_CLK_NAME"]

	   
set_dont_touch_network [get_clocks "$REF_CLK_NAME $UART_CLK_NAME ALU_CLK RX_CLK TX_CLK"]



####################################################################################

set DFT_CLK_NAME DFTCLK
set DFT_CLK_PER 10
set DFT_CLK_SETUP_SKEW 0.2
set DFT_CLK_HOLD_SKEW 0.1
set DFT_CLK_LAT 0
set DFT_CLK_RISE 0.05
set DFT_CLK_FALL 0.05

create_clock -name $DFT_CLK_NAME -period $DFT_CLK_PER -waveform "0 [expr $DFT_CLK_PER/2]" [get_ports scan_clk]
set_clock_uncertainty -setup $DFT_CLK_SETUP_SKEW [get_clocks $DFT_CLK_NAME]
set_clock_uncertainty -hold $CLK_HOLD_SKEW  [get_clocks $DFT_CLK_NAME]
set_clock_transition -rise $DFT_CLK_RISE  [get_clocks $DFT_CLK_NAME]
set_clock_transition -fall $DFT_CLK_FALL  [get_clocks $DFT_CLK_NAME]
set_clock_latency $DFT_CLK_LAT [get_clocks $DFT_CLK_NAME]

set_dont_touch_network "$DFT_CLK_NAME"
		  

####################################################################################
           #########################################################
                  #### Section 2 : Clocks Relationships ####
           #########################################################
####################################################################################

set_clock_groups -asynchronous \
    -group [get_clocks "$REF_CLK_NAME ALU_CLK"] \
    -group [get_clocks "$UART_CLK_NAME RX_CLK TX_CLK"]\
    -group [get_clocks "$DFT_CLK_NAME"]
   


####################################################################################
           #########################################################
             #### Section 3 : set input/output delay on ports ####
           #########################################################
####################################################################################
set REF_in_delay   [expr 0.2*$REF_CLK_PER]
set REF_out_delay  [expr 0.2*$REF_CLK_PER]

set RX_in_delay    [expr 0.2*$UART_CLK_PER]
set RX_out_delay   [expr 0.2*$UART_CLK_PER]
set TX_in_delay    [expr 0.2*$TX_CLK_PER]
set TX_out_delay   [expr 0.2*$TX_CLK_PER]
set Scan_in_delay  [expr 0.2*$DFT_CLK_PER]
set Scan_out_delay [expr 0.2*$DFT_CLK_PER]


#Constrain Input Paths
set_input_delay $RX_in_delay    -clock $UART_CLK_NAME [get_port UART_RX_IN]
set_input_delay $Scan_in_delay  -clock $DFT_CLK_NAME  [get_ports {SI SE}]


#Constrain Output Paths
set_output_delay $TX_out_delay    -clock TX_CLK [get_port  UART_TX_O]
set_output_delay $RX_out_delay    -clock $UART_CLK_NAME [get_ports {parity_error framing_error}]
set_output_delay $Scan_out_delay  -clock $DFT_CLK_NAME  [get_port SO]
####################################################################################
           #########################################################
                  #### Section 4 : Driving cells ####
           #########################################################
####################################################################################
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port UART_RX_IN]

set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port test_mode]
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port SI]
set_driving_cell -library scmetro_tsmc_cl013g_rvt_ss_1p08v_125c -lib_cell BUFX2M -pin Y [get_port SE]
####################################################################################
           #########################################################
                  #### Section 5 : Output load ####
           #########################################################
####################################################################################

set_load 0.1  [get_port parity_error]
set_load 0.1  [get_port framing_error]

set_load 0.1  [get_port SO]

####################################################################################
           #########################################################
                 #### Section 6 : Operating Condition ####
           #########################################################
####################################################################################

set_operating_conditions -min_library "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" \
                         -min "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c" \
			 -max_library "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c" \
			 -max "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c"


####################################################################################
set_case_analysis 1 [get_port test_mode]

