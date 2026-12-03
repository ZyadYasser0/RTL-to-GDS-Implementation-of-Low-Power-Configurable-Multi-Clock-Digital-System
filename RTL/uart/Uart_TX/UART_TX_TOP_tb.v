`timescale 1ns/1ps
module UART_TX_TOP_tb ();
 
  reg  [7:0] P_Data_tb;
  reg        DATA_VALID_tb;
  reg        PAR_EN_tb;
  reg        PAR_TYP_tb;
  reg        CLK_tb; 
  reg        RST_tb;
  wire       TX_OUT_tb;
  wire       busy_tb;
  
  reg [21:0] consecutive_frames;

  localparam real Clock_PERIOD = 3'd5;

  localparam [7:0]   Data1                      =  8'b10110010,
                     Data2                      =  8'b00110111;
  localparam [9:0]   Expected_Frame1_noPar      = 10'b0010011011;
  localparam [10:0]  Expected_Frame1_even       = 11'b00100110101,
                     Expected_Frame1_odd        = 11'b00100110111,
                     Expected_Frame2_even       = 11'b01110110011;
  localparam[21:0]   Expected_consc_Frame12even = {Expected_Frame1_even,Expected_Frame2_even};
  


 always #(Clock_PERIOD/2) CLK_tb = ~CLK_tb;


initial
begin
 $dumpfile("UART_TX_DUMP.vcd") ;       
 $dumpvars; 

 initialize ();
 $display("Test Case 1 even parity");
 transmit (Data1,1'b1,1'b0,Expected_Frame1_even);
 
 $display("Test Case 2 odd parity");
 transmit (Data1,1'b1,1'b1,Expected_Frame1_odd);
 
 $display("Test Case 3 No parity");
 transmit (Data1,1'b0,1'b1,Expected_Frame1_noPar);

 $display("Test Case 4 conscutive frames with parity");
 consecutive_frames_with_parity(Data1,1'b0,Expected_Frame1_even,Data2,1'b0,Expected_Frame2_even,Expected_consc_Frame12even);


#(5*Clock_PERIOD) 
$stop;
end

task initialize;
begin
  RST_tb        = 1'b0;
  CLK_tb        = 1'b0;
  P_Data_tb     = 1'b0;
  DATA_VALID_tb = 1'b0;
  PAR_EN_tb     = 1'b0;
  PAR_TYP_tb    = 1'b0;
#Clock_PERIOD
  RST_tb        = 1'b1;
end
endtask

task transmit ;
    input [7:0]  Test_Data;
    input PAR_EN;
    input PAR_TYP;
    input [10:0]Expec_Out; 
    reg   [10:0] transmited_frame; //11bits in case of parity EN , 10 in case of no Parity EN lsb will be ignored
    integer i;
	 integer last_bit;
  begin 
    transmited_frame     = 11'b0;
    P_Data_tb            = Test_Data;
    PAR_EN_tb            = PAR_EN;
    PAR_TYP_tb           = PAR_TYP;
    DATA_VALID_tb        = 1'b1;
  #Clock_PERIOD
    DATA_VALID_tb        = 1'b0; 
	 transmited_frame [10] = TX_OUT_tb;
	 
	last_bit = (PAR_EN) ? 0:1;
  for (i=9 ; i  >= last_bit ; i = i-1)
    begin
	
	#Clock_PERIOD;
   transmited_frame [i] = TX_OUT_tb;
	
	//to test thatchange in data in the middle of transmit will be ignored
	 if (i==6)
	 begin
	 DATA_VALID_tb =1'b1;
	 P_Data_tb=8'b11100110;
	 end
	 if (i==5)
	 begin
	 DATA_VALID_tb =1'b0;
	 end
    end
	 consecutive_frames = consecutive_frames<<11;
	 consecutive_frames = consecutive_frames|transmited_frame;
  if (PAR_EN)
    begin
    if (transmited_frame  == Expec_Out)
      $display("Test Case Passed transimited data = %b & Expeced_Output = %b",transmited_frame,Expec_Out);
    else
      $display("Test Case Failed transimited data = %b & Expeced_Output = %b",transmited_frame,Expec_Out);
    end
  else
    begin
    if (transmited_frame[10:1]  == Expec_Out[9:0])
      $display("Test Case Passed transimited data = %b & Expeced_Output = %b",transmited_frame[10:1],Expec_Out[9:0]);
    else
      $display("Test Case Failed transimited data = %b & Expeced_Output = %b",transmited_frame[10:1],Expec_Out[9:0]);
    end
 
 end
endtask

task consecutive_frames_with_parity;
	 input [7:0]  	Data1;
	 input 			PAR_TYP_1;
	 input [10:0]	Expected_Frame1;
	 input [7:0]  	Data2;
	 input 			PAR_TYP_2;
    input [10:0]	Expected_Frame2; 
	 input [21:0]	Expected_consc_Frame12;
begin
	transmit (Data1,1'b1,PAR_TYP_1,Expected_Frame1);
	transmit (Data2,1'b1,PAR_TYP_2,Expected_Frame2);

 if(consecutive_frames == Expected_consc_Frame12)
 begin
 $display("Test Case  conscutive frames passed with consecutive_frames= %b expected= %b",consecutive_frames,Expected_consc_Frame12even);
 end
 else
 $display("Test Case  conscutive frames failed consecutive_frames= %b expected= %b",consecutive_frames,Expected_consc_Frame12even);

end
endtask


 //UART_TX_TOP instantiation
 UART_TX_TOP DUT5
 (
  .P_Data(P_Data_tb), 
  .DATA_VALID(DATA_VALID_tb),
  .PAR_EN(PAR_EN_tb),
  .PAR_TYP(PAR_TYP_tb),
  .CLK(CLK_tb),
  .RST(RST_tb),
  .TX_OUT(TX_OUT_tb),
  .busy(busy_tb)
 );

endmodule