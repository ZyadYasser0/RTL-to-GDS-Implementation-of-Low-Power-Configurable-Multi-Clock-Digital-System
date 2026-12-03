module DF_SYNC #
(parameter Adrr_width = 3)
(
  input                       CLK,
  input                       RST,
  input       [Adrr_width:0]  A_SYNC,
  output      [Adrr_width:0]  SYNC
);
  reg [Adrr_width:0] f1;
  reg [Adrr_width:0] f2;

assign SYNC = f2 ;

always @ (posedge CLK or negedge RST)
  begin
    if (~RST)
      begin
        f1  <= 'b0;
        f2  <= 'b0;
      end
    else
      begin
        f1  <= A_SYNC;
        f2  <= f1;
      end
  end
endmodule