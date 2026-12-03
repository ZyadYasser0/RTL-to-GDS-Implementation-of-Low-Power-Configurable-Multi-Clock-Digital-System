module PULSE_GEN
(
  input      CLK,
  input      RST,
  input      LVL_SIG,
  output     PULSE_SIG
);

reg pulse_reg;
reg in_reg;

//pulse generator
always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      pulse_reg <= 1'b0;
      in_reg    <= 1'b0;
    end
  else
    begin
       in_reg    <= LVL_SIG;
       pulse_reg <= in_reg;
    end
end

assign PULSE_SIG = (~pulse_reg & in_reg);

endmodule
