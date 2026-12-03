module ClkDiv #(parameter WIDTH  = 8)
(
  input               I_ref_clk,
  input               I_rst_n,
  input               I_clk_en,
  input   [WIDTH-1:0] I_div_ratio,
  output              o_div_clk
);

  reg   [WIDTH-1:0]    CLK_COUNTER;
  reg                  o_div_clk_temp;
  reg                  temp;
  reg   [WIDTH-1:0]    div_ratio_temp;
  wire                 New_ratio;

  assign  o_div_clk = temp ? o_div_clk_temp : I_ref_clk;
  assign  New_ratio = (div_ratio_temp != I_div_ratio);

always @(posedge I_ref_clk or negedge I_rst_n )
begin
if (~I_rst_n)
  begin
      CLK_COUNTER      <= 'd0;
      o_div_clk_temp   <=  I_ref_clk;
      temp             <=1'b0;
      div_ratio_temp   <='b0;
  end
else if (I_clk_en && (I_div_ratio > 'd1))
  begin
      temp <=1'b1;
      div_ratio_temp <= I_div_ratio;

    if (New_ratio)
    begin
     CLK_COUNTER <= 'd1;
    end
    else if (CLK_COUNTER == I_div_ratio-1)
    begin
      CLK_COUNTER <= 'd0;
    end
    else
    begin
      CLK_COUNTER <= CLK_COUNTER + 1;
    end

     if ((CLK_COUNTER < (I_div_ratio>>1))| New_ratio)
    begin
      o_div_clk_temp   <=  1'b1;
    end
    else
    begin
      o_div_clk_temp   <=  1'b0;
    end
  end
  
else 
    begin
      CLK_COUNTER <= 'd0;
      temp <=1'b0;
    end
end
endmodule