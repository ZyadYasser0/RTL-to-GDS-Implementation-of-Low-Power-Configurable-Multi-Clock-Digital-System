module edge_bit_coounter
 (
  input               CLK,
  input               RST,
  input               enable,
  input               parr_en,
  input        [5:0]  prescale,
  output  reg  [4:0]  edge_cnt,
  output  reg  [3:0]  bit_cnt,
  output              High
 );
   reg [3:0] frame_size;
// wire High;
 //assign frame_size   = (parr_en ? 10 : 9);
 assign High      = (edge_cnt == prescale-1);

 always @ (posedge CLK or negedge RST)
 begin
  if (~RST)
  begin
    frame_size <= 4'd0;
  end
  else
  begin
    if (~bit_cnt[3]&parr_en)
    frame_size   <= 4'b1010;
    else if (~bit_cnt[3]&~parr_en)
    frame_size   <= 4'b1001;
  end
 end

always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      edge_cnt <= 5'd0;
      bit_cnt  <= 4'd0;
    end
  else if (enable & ~High)
    begin
      edge_cnt <= edge_cnt + 1;
    end
 else if (enable &  High)
    begin
       if (bit_cnt==frame_size)
     begin
      edge_cnt <= 5'd1;
     end
      else
      begin
      edge_cnt <= 5'd0;
      end
      if (bit_cnt < frame_size)
      bit_cnt  <= bit_cnt + 1;
      else
      bit_cnt  <= 0;
    end
  else
    begin
      edge_cnt <= 5'd0;
      bit_cnt  <= 4'd0;
    end
 
end
endmodule