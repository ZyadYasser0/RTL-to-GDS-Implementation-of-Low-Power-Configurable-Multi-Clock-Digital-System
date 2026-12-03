
########################### Define Top Module ############################
                                                   
set top_module SYS_TOP

##################### Define Working Library Directory ######################
                                                   
define_design_lib work -path ./work

################## Design Compiler Library Files #setup ######################

lappend search_path /home/IC/Projects/System/std_cells
lappend search_path /home/IC/Projects/System/rtl

set SSLIB "scmetro_tsmc_cl013g_rvt_ss_1p08v_125c.db"
set TTLIB "scmetro_tsmc_cl013g_rvt_tt_1p2v_25c.db"
set FFLIB "scmetro_tsmc_cl013g_rvt_ff_1p32v_m40c.db"

## Standard Cell libraries 
set target_library [list $SSLIB $TTLIB $FFLIB]

## Standard Cell & Hard Macros libraries 
set link_library [list * $SSLIB $TTLIB $FFLIB]  

#echo "###############################################"
#echo "############# Reading RTL Files  ##############"
#echo "###############################################"


analyze -format verilog ALU.v
analyze -format verilog ClkDiv.v
analyze -format verilog CLK_DIV_MUX.V
analyze -format verilog CLK_GATE.v
analyze -format verilog data_sampling.v
analyze -format verilog DATA_SYNC.v
analyze -format verilog DF_SYNC.v
analyze -format verilog edge_bit_counter.v
analyze -format verilog FIFO_Mem.v
analyze -format verilog FIFO_RD.v
analyze -format verilog FIFO_TOP.v
analyze -format verilog FIFO_WR.v
analyze -format verilog Output_Mux.v
analyze -format verilog parity_calc.v
analyze -format verilog Parity_Check.v
analyze -format verilog PULSE_GEN.V
analyze -format verilog Register_File.v
analyze -format verilog RST_SYNC.v
analyze -format verilog serializer.v
analyze -format verilog deserializer.v
analyze -format verilog Stop_Check.v
analyze -format verilog strt_check.v
analyze -format verilog SYS_TOP.v
analyze -format verilog UART_RX_TOP.v
analyze -format verilog UART_TOP.v
analyze -format verilog UART_TX_TOP.v
analyze -format sverilog FSM.sv
analyze -format sverilog SYS_CTRL.sv
analyze -format sverilog TX_FSM.sv

elaborate -lib work SYS_TOP

###################### Defining toplevel ###################################

current_design $top_module

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## Liniking All The Design Parts ########"
puts "###############################################"

link 

#################### Liniking All The Design Parts #########################
puts "###############################################"
puts "######## checking design consistency ##########"
puts "###############################################"

check_design

############################### Path groups ################################
puts "###############################################"
puts "################ Path groups ##################"
puts "###############################################"

group_path -name INREG -from [all_inputs]
group_path -name REGOUT -to [all_outputs]
group_path -name INOUT -from [all_inputs] -to [all_outputs]

#################### Define Design Constraints #########################
puts "###############################################"
puts "############ Design Constraints #### ##########"
puts "###############################################"

source -echo ./cons.tcl

###################### Mapping and optimization ########################
puts "###############################################"
puts "########## Mapping & Optimization #############"
puts "###############################################"

compile -map_effort high

#
#############################################################################
# Write out Design after initial compile
#############################################################################

write_file -format verilog -hierarchy -output SYS_TOP.v
write_file -format ddc -hierarchy -output SYS_TOP.ddc
write_sdc  -nosplit SYS_TOP.sdc
write_sdf           SYS_TOP.sdf

################# reporting #######################

report_area -hierarchy > reports/area.rpt
report_power -hierarchy > reports/power.rpt
report_timing -delay_type min > reports/hold.rpt
report_timing -delay_type max > reports/setup.rpt
report_clock -attributes > reports/clocks.rpt
report_constraint -all_violators -nosplit > reports/constraints.rpt

################# starting graphical user interface #######################

#gui_start

exit
