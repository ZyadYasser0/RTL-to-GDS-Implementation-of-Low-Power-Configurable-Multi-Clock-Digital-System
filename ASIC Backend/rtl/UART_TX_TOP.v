module UART_TX_TOP # (parameter DATA_WIDTH = 8)
 (
  input  [DATA_WIDTH-1:0]  P_Data,
  input                    DATA_VALID,
  input                    PAR_EN,
  input                    PAR_TYP,
  input                    CLK,
  input                    RST,
  output   	               TX_OUT,
  output   	               busy
 );

 wire 		  SER_EN;
 wire 		  SER_DATA;
 wire 		  SER_DONE;
 wire 		  PAR_BIT;
 wire [1:0]	mux_sel;
//Serializer instanciation
  serializer #(.DATA_WIDTH(DATA_WIDTH))DUT1 
  (
    .CLK(CLK),
    .RST(RST),
    .EN(SER_EN),
    .P_Data(P_Data),
    .Serial_Data(SER_DATA),
    .Done(SER_DONE)
  );

//parity calc instantiation
  parity_calc #(.DATA_WIDTH(DATA_WIDTH)) DUT2
  (
    .CLK(CLK),
    .RST(RST),
    .EN(SER_EN),
    .Parallel_Data(P_Data),
    .PAR_TYP(PAR_TYP),
    .Par_bit(PAR_BIT)
);

//FSM Instantiation
 TX_FSM  DUT3
 (
    .RST(RST),
    .CLK(CLK),
    .PAR_EN(PAR_EN),
    .Data_valid(DATA_VALID),
    .SER_DONE(SER_DONE),
    .SER_EN(SER_EN),
    .busy(busy),
    .sel_mux(mux_sel)
 );
  
//Output Mux instantiation
  Output_Mux  DUT4
  (
    .sel(mux_sel),
    .Ser_Data(SER_DATA),
    .Par_bit(PAR_BIT),
    .TX_OUT(TX_OUT)
  );
endmodule
