module FIFO_RD # (
  parameter Adrr_width = 3
)
(
  input                       CLK,
  input                       RST,
  input                       r_inc,
  input      [Adrr_width:0]   wptr,
  output     [Adrr_width:0]   rptr,
  output     [Adrr_width-1:0] r_addr,
  output                      empty
);
reg [Adrr_width:0] bin_adrr;

assign r_addr = bin_adrr [Adrr_width-1:0];
assign rptr  = bin_adrr ^ (bin_adrr >> 1);
assign empty = (rptr == wptr);

always @(posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      bin_adrr  <= 'b0;
    end
  else if (r_inc && ~empty)
    begin
      bin_adrr  <= bin_adrr + 1;
    end
end
endmodule