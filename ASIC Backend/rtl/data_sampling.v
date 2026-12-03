module data_sampling
(
  input              CLK,
  input              RST,
  input              RX_IN,
  input              dat_samp_en,
  input       [4:0]  edge_cnt,
  input       [5:0]  prescale,
  output      [4:0]  half_edge_cnt,
  output  reg        sampled_bit
);
  //reg [4:0] half_edge_cnt;
  reg [2:0] samples;

assign half_edge_cnt = prescale>>1; 

always @ (posedge CLK or negedge RST) 
begin
  if (~RST)
    begin
      samples     <= 3'b000;
    end
  else if (dat_samp_en & (edge_cnt > half_edge_cnt-2) & (edge_cnt < half_edge_cnt+2))
    begin
      samples     <= (samples << 1); 
      samples [0] <= RX_IN;
      
    end
end 

always @ (*)
begin

   if (dat_samp_en & (edge_cnt >= half_edge_cnt+2))
    begin
       case (samples)
        3'b11     : sampled_bit = 1'b1;    
        3'b101    : sampled_bit = 1'b1;
        3'b110    : sampled_bit = 1'b1;
        3'b111    : sampled_bit = 1'b1;
        default   : sampled_bit = 1'b0;
       endcase
    end

   else
     sampled_bit = 1'b1;

end
endmodule

