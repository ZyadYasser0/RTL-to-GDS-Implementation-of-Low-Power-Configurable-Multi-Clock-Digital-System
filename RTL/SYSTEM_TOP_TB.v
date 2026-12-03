`timescale 1ns/1ps
module  SYSTEM_TOP_TB #(parameter DATA_WIDTH_tb = 8,
                                  NUM_STAGES_tb = 2
)();

  reg      REF_CLK_tb;
  reg      UART_CLK_tb;
  reg      RST_tb;
  reg      RX_IN_tb;
  wire     TX_OUT_tb;
  wire     Parity_Error_tb;
  wire     Stop_Error_tb;

  localparam  real UART_CLOCK_PERIOD = 271.267;
  localparam  real REF_CLOCK_PERIOD  = 10;

  always #(REF_CLOCK_PERIOD/2)      REF_CLK_tb  = ~REF_CLK_tb;
  always #(UART_CLOCK_PERIOD/2)      UART_CLK_tb = ~UART_CLK_tb;

  SYSTEM_TOP #(.DATA_WIDTH(DATA_WIDTH_tb),.NUM_STAGES(NUM_STAGES_tb)) SYSTEM_TOP_DUT
  (
    .REF_CLK(REF_CLK_tb),
    .UART_CLK(UART_CLK_tb),
    .RST(RST_tb),
    .RX_IN(RX_IN_tb),
    .TX_OUT(TX_OUT_tb),
    .Parity_Error(Parity_Error_tb),
    .Stop_Error(Stop_Error_tb)    
  );

  initial 
  begin
  intialize();

  $display ("Test Case 1 : Write");
    RX(8'hAA,1'b0);
    RX(8'd5,1'b0);
    RX(8'd6,1'b0);
    Write_check (8'd5,8'd6);

   $display ("Test Case 2 : Read");
    RX(8'hBB,1'b0);
    RX(8'd5,1'b0);
   wait(TX_OUT_tb==1'b0);
    TX(16'd6,1'b0,1'b0,1'b0); //first input is expected date 2nd is parity_1 3rd is pariety_2 in case of alu operation 4th is ALU_OPEREATION_EN

     $display ("Test Case 3 : ALU");
    RX(8'hCC,1'b0);
    RX(8'd5,1'b0); //Operand A
    RX(8'd4,1'b1); //Operand B
    RX(8'd0,1'b0); //Fun
  wait(TX_OUT_tb==1'b0);
    TX(16'd9,1'b0,1'b0,1'b1);

    $display ("Test Case 4 : ALU_No_OP");
    RX(8'hDD,1'b0);
    RX(8'd1,1'b1); //Fun
  wait(TX_OUT_tb==1'b0);
    TX(8'd1,1'b1,1'b0,1'b1);

    $display ("Test Case 5 : ALU");
     RX(8'hCC,1'b0);
     RX(8'hFF,1'b0); //Operand A
     RX(8'hFF,1'b0); //Operand B
     RX(8'd2,1'b1); //Fun
     wait(TX_OUT_tb==1'b0);
     TX(16'hFE01,1'b1,1'b1,1'b1);

    $display ("set prescale to 8");

    RX(8'hAA,1'b0);
    RX(8'd2,1'b1);
    RX(8'b001000_01,1'b0); //prscale 8
#(32*UART_CLOCK_PERIOD);

     $display ("Test Case 6 : Read");
    RX(8'hBB,1'b0);
    RX(8'd5,1'b0);
    wait(TX_OUT_tb==1'b0);
    TX(16'd6,1'b0,1'b0,1'b0);

    $display ("Test Case 7 : ALU");
    RX(8'hCC,1'b0);
    RX(8'd5,1'b0); //Operand A
    RX(8'd4,1'b1); //Operand B
    RX(8'd0,1'b0); //Fun
  wait(TX_OUT_tb==1'b0);
    TX(16'd9,1'b0,1'b0,1'b1);

$stop;

  end

  task intialize;
  begin
    REF_CLK_tb  = 1'b0;
    UART_CLK_tb = 1'b0;
    RST_tb      = 1'b0;
#UART_CLOCK_PERIOD
    RST_tb      = 1'b1;    
#UART_CLOCK_PERIOD;
  end
  endtask

  task RX;
  input [7:0]  DATA;
  input        par;
  reg   [10:0] FRAME;
  integer i;
  begin
    FRAME = {1'b1,par,DATA,1'b0};
    for (i=0; i<11; i=i+1)
      begin
        RX_IN_tb = FRAME [i];
        #(32*UART_CLOCK_PERIOD);
      end
  end
  endtask

  task  TX;
  input [15:0]     Expected_Data;
  input            Expected_Pariety_1;
  input            Expected_Pariety_2;
  input            ALU_FRAME; // 1 in case of read 0 in case of ALU to be call in TX_ALU task
  reg   [21:0]     TX_FRAME;
  integer i;
  begin
      $display ("start bit detected at time %0t",$time);
      #(16*UART_CLOCK_PERIOD);
   //intialize by zero
     for (i=1; i<22; i=i+1)
      begin
        TX_FRAME [i] = 1'b0;
      end 

     for (i=0; i<11; i=i+1)
      begin
        TX_FRAME [i] = TX_OUT_tb;
        #(32*UART_CLOCK_PERIOD);
      end
    if(ALU_FRAME)
    begin
      #(32*UART_CLOCK_PERIOD); 
     for (i=11; i<22; i=i+1)
      begin
        TX_FRAME [i] = TX_OUT_tb;
        #(32*UART_CLOCK_PERIOD);      
      end

   if ({TX_FRAME[19:12],TX_FRAME[8:1]}==Expected_Data && TX_FRAME[9]== Expected_Pariety_1 && TX_FRAME[20]== Expected_Pariety_2 && TX_FRAME[21]== 1'b1)
    begin
    $display ("Test Case Passed");
    $display ("DATA = %0h while Expected Data = %0h",{TX_FRAME[19:12],TX_FRAME[8:1]},Expected_Data);
    $display ("Pariety_1 = %0b while Expected Pariety_1 = %0b",TX_FRAME[9],Expected_Pariety_1);
    $display ("Pariety_2 = %0b while Expected Pariety_2 = %0b",TX_FRAME[20],Expected_Pariety_2);
    $display ("stop bit is",TX_FRAME[21]);
    $display ("                 ");
    end
    else
    begin
    $display ("Test Case Failed");
    $display ("DATA = %0h while Expected Data = %0h",TX_FRAME[8:1],Expected_Data);
    $display ("Pariety_1 = %0b while Expected Pariety_1 = %0b",TX_FRAME[9],Expected_Pariety_1);
    $display ("Pariety_2 = %0b while Expected Pariety_2 = %0b",TX_FRAME[20],Expected_Pariety_2);
    $display ("stop bit is",TX_FRAME[21]);
    $display ("                 ");
    end
    end
    
  else
    begin
    if (TX_FRAME[8:1]==Expected_Data && TX_FRAME[9]== Expected_Pariety_1 && TX_FRAME[10]== 1'b1)
    begin
    $display ("Test Case Passed");
    $display ("DATA = %0h while Expected Data = %0h",TX_FRAME[8:1],Expected_Data);
    $display ("Pariety = %0b while Expected Pariety = %0b",TX_FRAME[9],Expected_Pariety_1);
    $display ("stop bit detected");
    $display ("                 ");
    end
    else
    begin
    $display ("Test Case Failed");
    $display ("DATA = %0h while Expected Data = %0h",TX_FRAME[8:1],Expected_Data);
    $display ("Pariety = %0b while Expected Pariety = %0b",TX_FRAME[9],Expected_Pariety_1);
    $display ("stop bit is",TX_FRAME[10]);
    $display ("                 ");
    end
    end
    #(16*UART_CLOCK_PERIOD);
  end
  endtask



  task Write_check;
  input [3:0] Address;
  input [7:0] Expected_Data;
  begin
    if (SYSTEM_TOP_DUT.Register_File_DUT.Register[Address]==Expected_Data)
      begin
        $display("Test Case Passed");
        $display ("Data : %0h successfully written at address : %0h",Expected_Data,Address);
        $display ("                 ");
      end
    else
      begin
        $display("Test Case Failed");
        $display ("Data : %0h Failed to written at address : %0h",Expected_Data,Address);
        $display ("                 ");
      end

  end
  endtask

endmodule