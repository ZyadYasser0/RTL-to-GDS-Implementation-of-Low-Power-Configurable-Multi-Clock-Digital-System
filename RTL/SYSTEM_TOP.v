module SYS_TOP #(parameter DATA_WIDTH = 8,
                           NUM_STAGES = 2
                           NUM_OF_CHAINS = 3)
(
  input                         scan_clk,
  input                         scan_rst,
  input                         test_mode,
  input   [NUM_OF_CHAINS-1:0]   SI,
  input                         SE,
  output  [NUM_OF_CHAINS-1:0]   SO,
  input                         REF_CLK,
  input                         UART_CLK,
  input                         RST_N,
  input                         UART_RX_IN,
  output                        UART_TX_O,
  output                        parity_error,
  output                        framing_error      
);
  
  wire  [DATA_WIDTH-1:0]    RX_SYNC_D_IN;
  wire                      RX_SYNC_V_IN;
  wire  [DATA_WIDTH-1:0]    RX_SYNC_D_OUT;
  wire                      RX_SYNC_V_OUT;
  wire                      WrEn;
  wire                      RdEn;
  wire  [3:0]               Addr;
  wire  [DATA_WIDTH-1:0]    Wr_D;
  wire  [DATA_WIDTH-1:0]    Rd_D;
  wire                      Rd_V;
  wire  [DATA_WIDTH-1:0]    Op_A;
  wire  [DATA_WIDTH-1:0]    Op_B;
  wire                      Gate_En;
  wire  [3:0]               FUN;
  wire                      EN;
  wire  [15:0]              ALU_OUT;
  wire                      OUT_VALID;
  wire                      FIFO_FULL;
  wire [DATA_WIDTH-1:0]     WR_DATA; //FIFO
  wire                      WR_INC;
  wire                      RX_CLK;
  wire                      TX_CLK;
  wire                      SYNC_RST_UART;
  wire                      SYNC_RST_REF;
  wire                      F_EMPTY;
  wire [DATA_WIDTH-1:0]     RD_DATA;//FIFO
  wire                      busy;
  wire                      RD_INC;
  wire                      CLKDIV_EN;
  wire [DATA_WIDTH-1:0]     UART_Config;
  wire [DATA_WIDTH-1:0]     DIV_RATIO;
  wire [DATA_WIDTH-1:0]     RX_DIV_RATIO;
  wire                      ALU_CLK;
  wire [5:0]                Prescale;

  wire                      SCAN_RST_N ;
  wire                      SCAN_REF_CLK ;
  wire                      SCAN_UART_CLK ;
  wire                      SCAN_TX_CLK ;
  wire                      SCAN_RX_CLK ;
  wire                      SCAN_ALU_CLK;
  wire                      SCAN_SYNC_RST_REF;
  wire                      SCAN_SYNC_RST_UART;




//DFT_Muxes
mux2X1 U0_REF_CLK_MUX (
  .IN_0(REF_CLK),
  .IN_1(scan_clk),
  .SEL(test_mode),
  .OUT(SCAN_REF_CLK)
  );


 mux2X1 U1_UART_CLK_MUX (
  .IN_0(UART_CLK),
  .IN_1(scan_clk),
  .SEL(test_mode),
  .OUT(SCAN_UART_CLK)
  );

  mux2X1 U2_TX_CLK_MUX (
  .IN_0(TX_CLK),
  .IN_1(scan_clk),
  .SEL(test_mode),
  .OUT(SCAN_TX_CLK)
  );

  mux2X1 U3_RX_CLK_MUX (
  .IN_0(RX_CLK),
  .IN_1(scan_clk),
  .SEL(test_mode),
  .OUT(SCAN_RX_CLK)
  );

  mux2X1 U4_ALU_CLK_MUX (
  .IN_0(ALU_CLK),
  .IN_1(scan_clk),
  .SEL(test_mode),
  .OUT(SCAN_ALU_CLK)
  );

  mux2X1 U5_RST_N_MUX (
 .IN_0(RST_N),
 .IN_1(scan_rst),
 .SEL(test_mode),
 .OUT(SCAN_RST_N)
 );

  mux2X1 U6_SYNC_REF_RST_MUX (
 .IN_0(SYNC_RST_REF),
 .IN_1(scan_rst),
 .SEL(test_mode),
 .OUT(SCAN_SYNC_RST_REF)
 );

 mux2X1 U7_SYNC_UART_RST_MUX (
 .IN_0(SYNC_RST_UART),
 .IN_1(scan_rst),
 .SEL(test_mode),
 .OUT(SCAN_SYNC_RST_UART)
 );



RST_SYNC #(.NUM_STAGES(NUM_STAGES)) REF_RST_SYNC
(
  .RST(SCAN_RST_N),
  .CLK(SCAN_REF_CLK),
  .SYNC_RST(SYNC_RST_REF)
);

RST_SYNC #(.NUM_STAGES(NUM_STAGES)) UART_RST_SYNC
(
  .RST(SCAN_RST_N),
  .CLK(SCAN_UART_CLK),
  .SYNC_RST(SYNC_RST_UART)
);

UART_TOP #(.DATA_WIDTH(DATA_WIDTH))UART_DUT
(
  .TX_CLK(SCAN_TX_CLK),
  .RX_CLK(SCAN_RX_CLK),
  .RST(SCAN_SYNC_RST_UART),
  .PAR_TYP(UART_Config[1]),
  .PAR_EN(UART_Config[0]),
  .Prescale(UART_Config[7:2]),
  .TX_IN_P(RD_DATA),
  .TX_IN_V(~F_EMPTY),
  .RX_IN_S(UART_RX_IN),
  .TX_OUT_S(UART_TX_O),
  .TX_OUT_V(busy),
  .RX_OUT_P(RX_SYNC_D_IN),
  .RX_OUT_V(RX_SYNC_V_IN),
  .Parity_Error(parity_error),
  .Stop_Error(framing_error)
);

DATA_SYNC #(.BUS_WIDTH(DATA_WIDTH),.NUM_STAGES(NUM_STAGES)) DATA_SYNC_DUT
(
  .Unsync_bus(RX_SYNC_D_IN),
  .bus_enable(RX_SYNC_V_IN),
  .CLK(SCAN_REF_CLK),
  .RST(SCAN_SYNC_RST_REF),
  .sync_bus(RX_SYNC_D_OUT),
  .enable_pulse(RX_SYNC_V_OUT)
);

SYS_CTRL SYS_CTRL_DUT 
(
  .CLK(SCAN_REF_CLK),
  .RST(SCAN_SYNC_RST_REF),
  .ALU_OUT(ALU_OUT),
  .OUT_Valid(OUT_VALID),
  .ALU_FUN(FUN),
  .EN(EN),
  .CLK_EN(Gate_En),
  .Address(Addr),
  .WrEn(WrEn),
  .RdEn(RdEn),
  .WrData(Wr_D),
  .RdData(Rd_D),
  .RdData_Valid(Rd_V),
  .RX_P_DATA(RX_SYNC_D_OUT),
  .RX_D_VLD(RX_SYNC_V_OUT),
  .clk_div_en(CLKDIV_EN),
  .FIFO_FULL(FIFO_FULL),           
  .TX_D_VLD(WR_INC),
  .TX_P_DATA(WR_DATA)   
);

Register_File #(.WIDTH(DATA_WIDTH)) Register_File_DUT
(
  .CLK(SCAN_REF_CLK),       
  .RST(SCAN_SYNC_RST_REF),       		
  .WrEn(WrEn),      
  .RdEn(RdEn),      
  .WrData(Wr_D),    
  .Address(Addr),   
  .RdData(Rd_D),
  .RdData_Valid(Rd_V),  
  .REG0(Op_A),
  .REG1(Op_B),
  .REG2(UART_Config),
  .REG3(DIV_RATIO)
);


CLK_GATE CLK_GATE_DUT
(
  .CLK_EN(Gate_En),
  .CLK(SCAN_REF_CLK),
  .GATED_CLK(ALU_CLK)
);

ALU #(.DATA_WIDTH(DATA_WIDTH)) ALU_DUT
(
  .CLK(SCAN_ALU_CLK),
  .RST(SCAN_SYNC_RST_REF),
  .ALU_FUN(FUN),
  .Enable(EN),
  .A(Op_A),
  .B(Op_B),
  .ALU_OUT(ALU_OUT),
  .OUT_VALID(OUT_VALID)
);

FIFO_TOP #(.DATA_WIDTH(DATA_WIDTH)) FIFO_DUT
(
  .W_CLK(SCAN_REF_CLK),
  .W_RST(SCAN_SYNC_RST_REF),
  .W_INC(WR_INC),
  .R_CLK(SCAN_TX_CLK),
  .R_RST(SCAN_SYNC_RST_UART),
  .R_INC(RD_INC),
  .WR_DATA(WR_DATA),
  .RD_DATA(RD_DATA),
  .FULL(FIFO_FULL),
  .EMPTY(F_EMPTY)
);

PULSE_GEN pulse_gen_dut
(
  .CLK(SCAN_TX_CLK),
  .RST(SCAN_SYNC_RST_UART),
  .LVL_SIG(busy),
  .PULSE_SIG(RD_INC)
);

CLK_DIV_MUX #(.WIDTH(8)) CLK_DIV_MUX_dut
(
  .Prescale(UART_Config[7:2]),
  .div_ratio(RX_DIV_RATIO)
);

ClkDiv #(.WIDTH(8)) RX_ClkDiv_dut
(
  .I_ref_clk(SCAN_UART_CLK),
  .I_rst_n(SCAN_SYNC_RST_UART),
  .I_clk_en(1'b1),
  .I_div_ratio(RX_DIV_RATIO),
  .o_div_clk(RX_CLK)
);

ClkDiv #(.WIDTH(8)) TX_ClkDiv_dut
(
  .I_ref_clk(SCAN_UART_CLK),
  .I_rst_n(SCAN_SYNC_RST_UART),
  .I_clk_en(1'b1),
  .I_div_ratio(DIV_RATIO),
  .o_div_clk(TX_CLK)
);

endmodule