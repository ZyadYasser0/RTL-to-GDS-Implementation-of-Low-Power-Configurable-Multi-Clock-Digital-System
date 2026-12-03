module FIFO_Mem #(  
    parameter   DATA_WIDTH  = 8 ,
    parameter   DEPTH_width = 8 ,
    parameter   Adrr_width  = 3)
  (
    input                     CLK,
    input                     RST,
    input   [DATA_WIDTH-1:0]  WR_DATA,
    input                     w_inc,
    input                     w_full,
    input   [Adrr_width-1  : 0]  w_addr,   
    input   [Adrr_width -1 : 0]  r_addr,  
    output  [DATA_WIDTH-1:0]  R_DATA  
  );

  
  wire                      w_clk_en ;
  reg   [DATA_WIDTH-1:0]    mem [DEPTH_width-1:0];

assign w_clk_en = w_inc & ~w_full ;

integer i;

always @ (posedge CLK , negedge RST)
 begin
    if (~RST)
      begin
        for (i=0; i<DEPTH_width; i=i+1)
        begin
          mem [i] <= 'b0;
        end
      end
    else if (w_clk_en)
      begin
        mem [w_addr] <= WR_DATA;
      end
 end

assign  R_DATA  =  mem [r_addr];


endmodule