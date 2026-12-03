module Parity_Check # (parameter DATA_WIDTH = 8)
(
  input                            CLK,
  input                            RST,
  input                            sampled_bit,
  input                            par_chk_en,
  input                            PAR_TYP,
  input                            done_flag,
  input       [DATA_WIDTH-1:0]     P_DATA,
  output  reg                      par_err
);
  wire par_chk;
  assign par_chk = (PAR_TYP ? (~^P_DATA):(^P_DATA) );

always @(posedge CLK or negedge RST)
 begin
  if (~RST)
    begin
      par_err <= 1'b0;
    end 
  else if (par_chk_en  & PAR_TYP)
    begin
      par_err <= ~(par_chk  ==  sampled_bit);
    end
  else if (par_chk_en & ~PAR_TYP)
    begin
      par_err <= ~(par_chk  ==  sampled_bit);
    end
  else if (done_flag)
  begin
       par_err <= 1'b0;
  end

 end
endmodule