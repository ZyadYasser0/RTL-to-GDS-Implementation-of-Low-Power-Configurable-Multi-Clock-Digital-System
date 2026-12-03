`timescale 1ns/1ps
module FIFO_TOP_tb();

parameter       DATA_WIDTH_tb  = 8;
parameter       DEPTH_width_tb = 8;
parameter       Adrr_width_tb  = 3;
parameter       burst_length_tb =10;
parameter real  W_Clock_period = 10;
parameter real  R_Clock_period = 25;

localparam [DATA_WIDTH_tb - 1:0]  DATA1 = 'b11011110,
                                  DATA2 = 'b11110010,
                                  DATA3 = 'b11010110,
                                  DATA4 = 'b11010100,
                                  DATA5 = 'b11011100,
                                  DATA6 = 'b11011111,
                                  DATA7 = 'b11011011,
                                  DATA8 = 'b11111011,
                                  DATA9 = 'b11000011,
                                  DATA10= 'b11111111;


reg [DATA_WIDTH_tb-1:0] burst_data [burst_length_tb-1:0];

  reg                             W_CLK_tb;
  reg                             W_RST_tb;
  reg                             W_INC_tb;
  reg                             R_CLK_tb;
  reg                             R_RST_tb;
  reg                             R_INC_tb;
  reg     [DATA_WIDTH_tb-1:0]     WR_DATA_tb;
  wire    [DATA_WIDTH_tb-1:0]     RD_DATA_tb;
  wire                            FULL_tb;
  wire                            EMPTY_tb;


always # (W_Clock_period/2) W_CLK_tb = ~W_CLK_tb; 
always # (R_Clock_period/2) R_CLK_tb = ~R_CLK_tb; 

// register full flag to check its previous value in the write task
reg FULL_prev;

always @(posedge W_CLK_tb or negedge W_RST_tb) begin
  if (!W_RST_tb)
    FULL_prev <= 1'b0;
  else
    FULL_prev <= FULL_tb;
end

initial
begin
 W_intialize();
 burst_data_initialize (DATA1,DATA2,DATA3,DATA4,DATA5,DATA6,DATA7,DATA8,DATA9,DATA10);
 write();
end


initial
begin
  R_intialize;
  read();
#(4*R_Clock_period);
$stop;
end


task W_intialize;
begin
  W_CLK_tb    = 1'b0;
  W_RST_tb    = 1'b0;
  WR_DATA_tb  = 'b0;
  W_INC_tb    = 1'b0;
#W_Clock_period
  W_RST_tb    = 1'b1;  
end
endtask

task R_intialize;
begin
  R_CLK_tb    = 1'b0;
  R_RST_tb    = 1'b0;
  R_INC_tb    = 1'b0;
#W_Clock_period
  R_RST_tb    = 1'b1;  
end
endtask

task write;
  integer i;
  integer j;
begin
j=0;
#(2*W_Clock_period)
  W_INC_tb =1'b1;
  
  for (i=0; i<burst_length_tb; i = i + 1)
    begin
      WR_DATA_tb = burst_data[i];
      #W_Clock_period;
      if((~FULL_prev)&&(DUT.DUT_MEM.mem[j] == burst_data[i]))
      begin
      $display ("WR_DATA: %0h Successfully Written at address %0d with Empty = %0b and FULL = %0b at time %0t",WR_DATA_tb,j,EMPTY_tb,FULL_tb,$time);
      $display ("              ");
      if (j<DEPTH_width_tb-1)
      j=j+1;
      else
      j=0;
      end
      else if (FULL_prev)
      begin
      $display ("test case passed WR_DATA: %0h Failed Written at address %0d with Empty = %0b and FULL = %0b at time %0t",WR_DATA_tb,j,EMPTY_tb,FULL_tb,$time);
      $display ("              ");
      end
      else
      begin
      $display ("test case failed WR_DATA: %0h Failed Written at address %0d with Empty = %0b and FULL = %0b at time %0t",WR_DATA_tb,j,EMPTY_tb,FULL_tb,$time);
      $display ("              ");
      end
    end
    W_INC_tb =1'b0;
end
endtask

task read;

  integer k;
begin
#(2*R_Clock_period)
  R_INC_tb = 1;
#(R_Clock_period)
  for (k=0; k<burst_length_tb; k=k+1)
  begin
    if (~EMPTY_tb)
    begin
    if (RD_DATA_tb==burst_data[k]) 
    begin
    $display ("Test case passed Read_DATA: %0h at address %0d with Empty = %0b and FULL = %0b at time %0t",RD_DATA_tb,DUT.DUT_MEM.r_addr,EMPTY_tb,FULL_tb,$time);
    $display ("              ");
    end
    else
    begin
    $display ("Test case failed Read_DATA: %0h at address %0d with Empty = %0b and FULL = %0b at time %0t",RD_DATA_tb,DUT.DUT_MEM.r_addr,EMPTY_tb,FULL_tb,$time);
    $display ("              ");
    end
  end
  else 
  begin
  $display ("Test case passed Empty = %0b and FULL = %0b at time %0t",EMPTY_tb,FULL_tb,$time);
  $display ("              ");
  end
    #R_Clock_period;
  end
  R_INC_tb =0;
end
endtask

task burst_data_initialize;
input [DATA_WIDTH_tb-1:0] DATA1,DATA2,DATA3,DATA4,DATA5,DATA6,DATA7,DATA8,DATA9,DATA10;
begin
  burst_data [0] = DATA1;
  burst_data [1] = DATA2;
  burst_data [2] = DATA3;
  burst_data [3] = DATA4;
  burst_data [4] = DATA5;
  burst_data [5] = DATA6;
  burst_data [6] = DATA7;
  burst_data [7] = DATA8;
  burst_data [8] = DATA9;
  burst_data [9] = DATA10;

end
endtask


  FIFO_TOP #(.DATA_WIDTH(DATA_WIDTH_tb),.DEPTH_width(DEPTH_width_tb),.Adrr_width(Adrr_width_tb)) DUT
  (
    .W_CLK(W_CLK_tb),
    .W_RST(W_RST_tb),
    .W_INC(W_INC_tb),
    .R_CLK(R_CLK_tb),
    .R_RST(R_RST_tb),
    .R_INC(R_INC_tb),
    .WR_DATA(WR_DATA_tb),
    .RD_DATA(RD_DATA_tb),
    .FULL(FULL_tb),
    .EMPTY(EMPTY_tb)
  );

endmodule