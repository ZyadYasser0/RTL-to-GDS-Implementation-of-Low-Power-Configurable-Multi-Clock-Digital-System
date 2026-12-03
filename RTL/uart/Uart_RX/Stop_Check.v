module Stop_check 
(
  input          CLK,
  input          RST,
  input          stp_chk_en,
  input          sampled_bit,
  input          done_flag,
  output  reg    stp_err
 );
 wire temp ;
 assign temp = (sampled_bit==1'b0);
 always @(posedge CLK or negedge RST)
 begin
  if (~RST)
    begin
      stp_err <= 1'b0;
    end
  else if (stp_chk_en)
    begin
      stp_err <= temp;
    end
  else if (done_flag)
  begin
       stp_err <= 1'b0;
  end
 end
endmodule