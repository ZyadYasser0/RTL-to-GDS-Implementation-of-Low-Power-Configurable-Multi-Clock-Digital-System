onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -expand -group tb -color {Orange Red} /FIFO_TOP_tb/W_CLK_tb
add wave -noupdate -expand -group tb /FIFO_TOP_tb/W_RST_tb
add wave -noupdate -expand -group tb /FIFO_TOP_tb/W_INC_tb
add wave -noupdate -expand -group tb -color Cyan /FIFO_TOP_tb/R_CLK_tb
add wave -noupdate -expand -group tb /FIFO_TOP_tb/R_RST_tb
add wave -noupdate -expand -group tb /FIFO_TOP_tb/R_INC_tb
add wave -noupdate -expand -group tb -radix hexadecimal /FIFO_TOP_tb/WR_DATA_tb
add wave -noupdate -expand -group tb -radix hexadecimal /FIFO_TOP_tb/RD_DATA_tb
add wave -noupdate -expand -group tb /FIFO_TOP_tb/FULL_tb
add wave -noupdate -expand -group tb /FIFO_TOP_tb/EMPTY_tb
add wave -noupdate -radix hexadecimal -childformat {{{/FIFO_TOP_tb/burst_data[9]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[8]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[7]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[6]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[5]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[4]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[3]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[2]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[1]} -radix hexadecimal} {{/FIFO_TOP_tb/burst_data[0]} -radix hexadecimal}} -subitemconfig {{/FIFO_TOP_tb/burst_data[9]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[8]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[7]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[6]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[5]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[4]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[3]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[2]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[1]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/burst_data[0]} {-height 15 -radix hexadecimal}} /FIFO_TOP_tb/burst_data
add wave -noupdate -expand -group mem /FIFO_TOP_tb/DUT/DUT_MEM/w_addr
add wave -noupdate -expand -group mem /FIFO_TOP_tb/DUT/DUT_MEM/r_addr
add wave -noupdate -expand -group mem /FIFO_TOP_tb/DUT/DUT_MEM/R_DATA
add wave -noupdate -expand -group mem -radix hexadecimal -childformat {{{/FIFO_TOP_tb/DUT/DUT_MEM/mem[7]} -radix hexadecimal} {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[6]} -radix hexadecimal} {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[5]} -radix hexadecimal} {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[4]} -radix hexadecimal} {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[3]} -radix hexadecimal} {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[2]} -radix hexadecimal} {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[1]} -radix hexadecimal} {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[0]} -radix hexadecimal}} -expand -subitemconfig {{/FIFO_TOP_tb/DUT/DUT_MEM/mem[7]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/DUT/DUT_MEM/mem[6]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/DUT/DUT_MEM/mem[5]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/DUT/DUT_MEM/mem[4]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/DUT/DUT_MEM/mem[3]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/DUT/DUT_MEM/mem[2]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/DUT/DUT_MEM/mem[1]} {-height 15 -radix hexadecimal} {/FIFO_TOP_tb/DUT/DUT_MEM/mem[0]} {-height 15 -radix hexadecimal}} /FIFO_TOP_tb/DUT/DUT_MEM/mem
add wave -noupdate -expand -group mem /FIFO_TOP_tb/DUT/DUT_MEM/w_clk_en
add wave -noupdate -expand -group mem /FIFO_TOP_tb/DUT/DUT_MEM/i
add wave -noupdate -group wr /FIFO_TOP_tb/DUT/DUT_FIFO_WR/CLK
add wave -noupdate -group wr /FIFO_TOP_tb/DUT/DUT_FIFO_WR/RST
add wave -noupdate -group wr /FIFO_TOP_tb/DUT/DUT_FIFO_WR/w_inc
add wave -noupdate -group wr /FIFO_TOP_tb/DUT/DUT_FIFO_WR/rptr
add wave -noupdate -group wr /FIFO_TOP_tb/DUT/DUT_FIFO_WR/wptr
add wave -noupdate -group wr /FIFO_TOP_tb/DUT/DUT_FIFO_WR/w_addr
add wave -noupdate -group wr /FIFO_TOP_tb/DUT/DUT_FIFO_WR/w_full
add wave -noupdate -group RD /FIFO_TOP_tb/DUT/DUT_FIFO_RD/CLK
add wave -noupdate -group RD /FIFO_TOP_tb/DUT/DUT_FIFO_RD/RST
add wave -noupdate -group RD /FIFO_TOP_tb/DUT/DUT_FIFO_RD/r_inc
add wave -noupdate -group RD /FIFO_TOP_tb/DUT/DUT_FIFO_RD/wptr
add wave -noupdate -group RD /FIFO_TOP_tb/DUT/DUT_FIFO_RD/rptr
add wave -noupdate -group RD /FIFO_TOP_tb/DUT/DUT_FIFO_RD/r_addr
add wave -noupdate -group RD /FIFO_TOP_tb/DUT/DUT_FIFO_RD/empty
add wave -noupdate -group SYNC_WR /FIFO_TOP_tb/DUT/DUT_SYNC_WR/CLK
add wave -noupdate -group SYNC_WR /FIFO_TOP_tb/DUT/DUT_SYNC_WR/RST
add wave -noupdate -group SYNC_WR /FIFO_TOP_tb/DUT/DUT_SYNC_WR/A_SYNC
add wave -noupdate -group SYNC_WR /FIFO_TOP_tb/DUT/DUT_SYNC_WR/SYNC
add wave -noupdate -group SYNC_WR /FIFO_TOP_tb/DUT/DUT_SYNC_WR/f1
add wave -noupdate -group SYNC_WR /FIFO_TOP_tb/DUT/DUT_SYNC_WR/f2
add wave -noupdate -group SYNC_RD /FIFO_TOP_tb/DUT/DUT_SYNC_RD/CLK
add wave -noupdate -group SYNC_RD /FIFO_TOP_tb/DUT/DUT_SYNC_RD/RST
add wave -noupdate -group SYNC_RD /FIFO_TOP_tb/DUT/DUT_SYNC_RD/A_SYNC
add wave -noupdate -group SYNC_RD /FIFO_TOP_tb/DUT/DUT_SYNC_RD/SYNC
add wave -noupdate -group SYNC_RD /FIFO_TOP_tb/DUT/DUT_SYNC_RD/f1
add wave -noupdate -group SYNC_RD /FIFO_TOP_tb/DUT/DUT_SYNC_RD/f2
TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {12066 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 141
configure wave -valuecolwidth 71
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
WaveRestoreZoom {0 ps} {432057 ps}
