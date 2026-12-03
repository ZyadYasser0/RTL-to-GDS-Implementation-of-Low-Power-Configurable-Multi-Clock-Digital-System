module DATA_SYNC
#(
    parameter BUS_WIDTH   = 8 ,
    parameter NUM_STAGES  = 2
)(
    input       [BUS_WIDTH-1:0]   Unsync_bus,
    input                         bus_enable,
    input                         CLK,
    input                         RST,
    output  reg [BUS_WIDTH-1:0]   sync_bus,
    output  reg                   enable_pulse
);

reg [NUM_STAGES-1:0]  sync;
reg                   pulse_reg;
wire                  pulse_out;

//Synchronizer
always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      sync <= 'b0;
    end
  else
    begin
      sync     <= sync << 1;
      sync [0] <= bus_enable;
    end
end

//pulse generator
always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      pulse_reg <= 'b0;
    end
  else
    begin
       pulse_reg <= sync[NUM_STAGES-1];
    end
end

assign pulse_out = ~pulse_reg & sync[NUM_STAGES-1];

//pulse enable
always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      enable_pulse <= 'b0;
    end
  else
    begin
       enable_pulse <= pulse_out;
    end
end

//sync data bus
always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      sync_bus <= 'b0;
    end
  else
    begin
      if (pulse_out)
      sync_bus  <=  Unsync_bus;
      else
      sync_bus  <=  sync_bus;
    end
end

endmodule