module RST_SYNC #(
parameter NUM_STAGES = 2
)
(
  input      RST,
  input      CLK,
  output     SYNC_RST
);

reg [NUM_STAGES-1:0] SYNC;

always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      SYNC      <=  'b0;
    end
  else
    begin
      SYNC                <=  SYNC>>1;
      SYNC [NUM_STAGES-1] <= 1'b1;
    end
end

assign SYNC_RST = SYNC [0];

endmodule