module UART_TOP # (parameter DATA_WIDTH = 8)
(
  input                        TX_CLK,
  input                        RX_CLK,
  input                        RST,
  input                        PAR_TYP,
  input                        PAR_EN,
  input  [5:0]                 Prescale,
  input  [DATA_WIDTH-1:0]      TX_IN_P,
  input                        TX_IN_V,
  input                        RX_IN_S,
  output                       TX_OUT_S,
  output                       TX_OUT_V,
  output [DATA_WIDTH-1:0]      RX_OUT_P,
  output                       RX_OUT_V,
  output                       Parity_Error,
  output                       Stop_Error
);

  UART_TX_TOP #(.DATA_WIDTH(DATA_WIDTH)) DUT_TX
  (
    .P_Data(TX_IN_P),
    .DATA_VALID(TX_IN_V),
    .PAR_EN(PAR_EN),
    .PAR_TYP(PAR_TYP),
    .CLK(TX_CLK),
    .RST(RST),
    .TX_OUT(TX_OUT_S),
    .busy(TX_OUT_V)
  );

  UART_RX_TOP #(.DATA_WIDTH(DATA_WIDTH)) DUT_RX
  (
    .CLK(RX_CLK),
    .RST(RST),
    .PAR_TYP(PAR_TYP),
    .PAR_EN(PAR_EN),
    .Prescale(Prescale),
    .RX_IN(RX_IN_S),
    .P_DATA(RX_OUT_P),
    .Data_valid(RX_OUT_V),
    .Parity_Error(Parity_Error),
    .Stop_Error(Stop_Error)
  );


endmodule