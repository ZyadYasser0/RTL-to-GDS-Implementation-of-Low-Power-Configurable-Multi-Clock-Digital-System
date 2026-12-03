module CLK_DIV_MUX #(parameter WIDTH=8)
(
  input        [5:0]           Prescale,
  output  reg  [WIDTH-1:0]     div_ratio
);

always @(*)
begin
  case (Prescale)
    6'b100000  : div_ratio = 'd1;
    6'b010000  : div_ratio = 'd2;
    6'b001000  : div_ratio = 'd4;
    default    : div_ratio = 'd1;
  endcase
end
endmodule