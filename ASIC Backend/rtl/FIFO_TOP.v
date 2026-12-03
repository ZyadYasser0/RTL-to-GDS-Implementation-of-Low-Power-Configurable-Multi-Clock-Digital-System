module FIFO_TOP  #
(  
   parameter   DATA_WIDTH  = 8 ,
   parameter   DEPTH_width = 8 ,
   parameter   Adrr_width  = $clog2(DEPTH_width))
(
  input                          W_CLK,
  input                          W_RST,
  input                          W_INC,
  input                          R_CLK,
  input                          R_RST,
  input                          R_INC,
  input     [DATA_WIDTH-1:0]     WR_DATA,
  output    [DATA_WIDTH-1:0]     RD_DATA,
  output                         FULL,
  output                         EMPTY
);

  wire [Adrr_width:0] wptr;
  wire [Adrr_width-1:0] waddr;
  wire [Adrr_width:0] rq2_wptr;
  wire [Adrr_width:0] rptr;
  wire [Adrr_width-1:0] raddr;
  wire [Adrr_width:0] rq2_rptr;

FIFO_Mem #(.DATA_WIDTH(DATA_WIDTH),.DEPTH_width(DEPTH_width),.Adrr_width(Adrr_width)) DUT_MEM 
(
    .CLK(W_CLK),
    .RST(W_RST),
    .WR_DATA(WR_DATA),
    .w_inc(W_INC),
    .w_full(FULL),
    .w_addr(waddr),   
    .r_addr(raddr),  
    .R_DATA(RD_DATA)    
);

DF_SYNC #(.Adrr_width(Adrr_width)) DUT_SYNC_WR
(
  .CLK(R_CLK),
  .RST(R_RST),
  .A_SYNC(wptr),
  .SYNC(rq2_wptr)
);

DF_SYNC #(.Adrr_width (Adrr_width)) DUT_SYNC_RD
(
  .CLK(W_CLK),
  .RST(W_RST),
  .A_SYNC(rptr),
  .SYNC(rq2_rptr)
);

FIFO_WR #(.Adrr_width (Adrr_width)) DUT_FIFO_WR
(
  .CLK(W_CLK),
  .RST(W_RST),
  .w_inc(W_INC),
  .rptr(rq2_rptr),
  .wptr(wptr),
  .w_addr(waddr),
  .w_full(FULL)
);

FIFO_RD #(.Adrr_width (Adrr_width)) DUT_FIFO_RD
(
  .CLK(R_CLK),
  .RST(R_RST),
  .r_inc(R_INC),
  .rptr(rptr),
  .wptr(rq2_wptr),
  .r_addr(raddr),
  .empty(EMPTY)
);
endmodule