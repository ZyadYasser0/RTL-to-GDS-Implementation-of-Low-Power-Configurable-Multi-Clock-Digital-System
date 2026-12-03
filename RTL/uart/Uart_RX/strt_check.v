module strt_check 
(
  input          strt_chk_en,
  input          sampled_bit,
  output  reg    strt_glitch
 );

 always @(*)
 begin
  if (strt_chk_en)
    begin
      strt_glitch = (sampled_bit==1'b1);
    end
  else
    begin
      strt_glitch = 1'b0;
    end
 end
endmodule