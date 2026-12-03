module parity_calc #(parameter DATA_WIDTH = 8)
(
  input                        CLK,
  input                        RST,   
  input                        EN,
  input       [DATA_WIDTH-1:0] Parallel_Data,
  input                        PAR_TYP,
  output  reg                  Par_bit
);
always @(posedge CLK or negedge RST)
 begin
  if (~RST)
   Par_bit <= 1'b0;
  else
  begin
  case ({EN, PAR_TYP})
    2'b10:   Par_bit <=  ^Parallel_Data;   
    2'b11:   Par_bit <= ~^Parallel_Data;
    default: Par_bit <=   Par_bit;
  endcase
  end
end
endmodule