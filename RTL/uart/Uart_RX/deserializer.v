module deserializer # (parameter DATA_WIDTH = 8)
(
  input                         CLK,
  input                         RST,
  input                         deser_en,
  input                         sampled_bit,
  output  reg  [DATA_WIDTH-1:0] P_DATA
);

always @ (posedge CLK or negedge RST) 
begin
  if (~RST)
    begin
      P_DATA  <=  'b0;
    end
  else if (deser_en)
  begin
    P_DATA                <= (P_DATA >> 1);
    P_DATA [DATA_WIDTH-1] <= sampled_bit;
  end
end
endmodule