`timescale 1us/1ps
module UART_RX_TOP_tb ();
  reg               TX_CLK_tb;
  reg               CLK_tb;
  reg               RST_tb;
  reg               PAR_TYP_tb;
  reg               PAR_EN_tb;
  reg       [5:0]   Prescale_tb;
  reg               RX_IN_tb;
  wire      [7:0]   P_DATA_tb;
  wire              Data_valid_tb;
  wire              Parity_Error_tb;
  wire              Stop_Error_tb;

localparam  [7:0] data1                 = 8 'b10101110;
localparam  [7:0] data2                 = 8 'b01110111;
localparam  [9:0] frame1_nopar          = 10'b1101011100;
localparam  [10:0]frame1_even           = 11'b11101011100;  
localparam  [10:0]frame1_odd            = 11'b10101011100;  
localparam  [9:0] frame1_nopar_stp_err  = 10'b0101011100;
localparam  [9:0] frame2_nopar          =  10'b1011101110;

  localparam real TX_Clock_Period = 8.680555;
  real RX_Clock_Period;

always @(*) begin
  RX_Clock_Period = TX_Clock_Period / Prescale_tb;
end

   //real RX_Clock_Period ;
  
  always #(TX_Clock_Period/2) TX_CLK_tb = ~TX_CLK_tb;
  always #(RX_Clock_Period/2) CLK_tb    = ~CLK_tb;




initial
 begin
 
intialize();
set_prescale(6'd8);

$display ("test case 1 (start glitch check)");
start_glitch_check (8'b11110110);

$display ("test case 2 (3 consecutive frames odd,noparity,even)");
recive (frame1_odd,data1,1'b1,1'b1,1'b0,1'b0);
recive (frame2_nopar,data2,1'b0,1'b0,1'b0,1'b0);
recive (frame1_even,data1,1'b1,1'b0,1'b0,1'b0);

$display ("test case 3 (odd pariety error)");
recive (frame1_even,data1,1'b1,1'b1,1'b1,1'b0);
$display ("test case 4 (even pariety error)");
recive (frame1_odd,data1,1'b1,1'b0,1'b1,1'b0);

$display ("test case 4 (stop error)");
recive (frame1_nopar_stp_err,data1,1'b0,1'b0,1'b0,1'b1);


set_prescale(6'd16);
$display ("test case 5 (start glitch check)");
start_glitch_check (16'b1111111111110110);

$display ("test case 6 (3 consecutive frames odd,noparity,even)");
recive (frame1_odd,data1,1'b1,1'b1,1'b0,1'b0);
recive (frame2_nopar,data2,1'b0,1'b0,1'b0,1'b0);
recive (frame1_even,data1,1'b1,1'b0,1'b0,1'b0);

$display ("test case 7 (odd pariety error)");
recive (frame1_even,data1,1'b1,1'b1,1'b1,1'b0);
$display ("test case 8 (even pariety error)");
recive (frame1_odd,data1,1'b1,1'b0,1'b1,1'b0);

$display ("test case 9 (stop error)");
recive (frame1_nopar_stp_err,data1,1'b0,1'b0,1'b0,1'b1);

set_prescale(6'd32);
$display ("test case 10 (start glitch check)");
start_glitch_check (18'b111111111111110110);

$display ("test case 11 (3 consecutive frames odd,noparity,even)");
recive (frame1_odd,data1,1'b1,1'b1,1'b0,1'b0);
recive (frame2_nopar,data2,1'b0,1'b0,1'b0,1'b0);
recive (frame1_even,data1,1'b1,1'b0,1'b0,1'b0);

$display ("test case 12 (odd pariety error)");
recive (frame1_even,data1,1'b1,1'b1,1'b1,1'b0);
$display ("test case 13 (even pariety error)");
recive (frame1_odd,data1,1'b1,1'b0,1'b1,1'b0);

$display ("test case 14 (stop error)");
recive (frame1_nopar_stp_err,data1,1'b0,1'b0,1'b0,1'b1);

#RX_Clock_Period
#TX_Clock_Period;
$stop;
  
 end


//tasks
task intialize ;
 begin
    TX_CLK_tb      = 1'b0;
    CLK_tb         = 1'b0;
    RST_tb         = 1'b0;
    PAR_TYP_tb     = 1'b0; 
    PAR_EN_tb      = 1'b0;
    RX_IN_tb       = 1'b1;
    Prescale_tb    = 6'd8;
#RX_Clock_Period
    RST_tb         = 1'b1;
 end
endtask

task set_prescale;
input [5:0] prescale;
begin
     # (2*TX_Clock_Period); 
    Prescale_tb =  prescale; 
    $display ("Current prescale is %0d", Prescale_tb);
   # (6*TX_Clock_Period); 
end
endtask

task start_glitch_check;
  input [31:0] start;  
  integer i;
begin

    RX_IN_tb = start[0]; 
    for (i=1; i<((Prescale_tb>>1)+4); i=i+1)
     begin
        #RX_Clock_Period;
        RX_IN_tb = start[i];  
    end

    RX_IN_tb = 1'b1;

#RX_Clock_Period

    if (Dut_top.DUT_FSM.current_state == Dut_top.DUT_FSM.IDLE)
    begin
        $display("Test case passed current state is IDLE at time %0t",$time);
        $display("---------------------------------------------------");
    end
    else 
    begin
        $display("Test case failed current state is not IDLE at time %t",$time);
        $display("---------------------------------------------------");
        RST_tb = 1'b0;
        #RX_Clock_Period;
        RST_tb = 1'b1;
    end
end
endtask


task recive ;

input  [10:0] frame;
input  [7:0]  expected_output;
input         PAR_EN;
input         PAR_TYP;

input         expected_pariety_error;
input         expected_stop_error;

reg    [3:0]  frame_size;
integer       i;

 begin

PAR_EN_tb    = PAR_EN;
PAR_TYP_tb   = PAR_TYP;  

frame_size   = PAR_EN ? 4'd11 : 4'd10;


    RX_IN_tb = frame [0];
    for (i=1; i<frame_size; i=i+1)
        begin
            #TX_Clock_Period
            RX_IN_tb = frame [i];
        end

    if(~expected_stop_error)
    #((Prescale_tb-1)*RX_Clock_Period);
    else
    #(((Prescale_tb>>1)+3)*RX_Clock_Period);
  

if ((P_DATA_tb ==  expected_output) && (Parity_Error_tb==expected_pariety_error) && (Stop_Error_tb==expected_stop_error))
begin
    $display ("test case passed");
    $display ("parity error = %b while expected pariety error = %b",Parity_Error_tb,expected_pariety_error);
    $display ("stop error = %b while expected stop error = %b",Stop_Error_tb,expected_stop_error);
    $display ("P_Data = %b while expected_output = %b",P_DATA_tb,expected_output);
    $display ("---------------------------------------------------");
end
else
begin
    $display ("test case failed");
    $display ("parity error = %b while expected pariety error = %b",Parity_Error_tb,expected_pariety_error);
    $display ("stop error = %b while expected stop error = %b",Stop_Error_tb,expected_stop_error);
    $display ("P_Data = %b while expected_output = %b",P_DATA_tb,expected_output);
    $display ("time %0t",$time);
    $display ("---------------------------------------------------");
end
if (expected_stop_error)
begin
     RX_IN_tb = 1'b1;
#TX_Clock_Period;
end
 end
endtask

//top module instantiation
UART_RX_TOP Dut_top
(
  .CLK            (CLK_tb),
  .RST            (RST_tb),
  .PAR_TYP        (PAR_TYP_tb),
  .PAR_EN         (PAR_EN_tb),
  .Prescale       (Prescale_tb),
  .RX_IN          (RX_IN_tb),
  .P_DATA         (P_DATA_tb),
  .Data_valid     (Data_valid_tb),
  .Parity_Error   (Parity_Error_tb),
  .Stop_Error     (Stop_Error_tb)
);


endmodule

