module FIFO_WR # (
  parameter Adrr_width = 3
)
(
  input                       CLK,
  input                       RST,
  input                       w_inc,
  input      [Adrr_width:0]   rptr,
  output     [Adrr_width:0]   wptr,
  output     [Adrr_width-1:0] w_addr,
  output                      w_full
);

reg [Adrr_width:0] bin_adrr;

assign w_addr  = bin_adrr [Adrr_width-1:0];
assign wptr = bin_adrr ^ (bin_adrr >> 1);
assign w_full = (wptr[Adrr_width]!=rptr[Adrr_width] && wptr[Adrr_width-1]!=rptr[Adrr_width-1] && wptr[Adrr_width-2:0]== rptr[Adrr_width-2:0]);

always @(posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      bin_adrr  <= 'b0;
    end
  else if (w_inc && ~w_full)
    begin
      bin_adrr  <= bin_adrr + 1;
    end
end
endmodule