module serializer #(parameter DATA_WIDTH  = 8,
                             Counter_width = $clog2(DATA_WIDTH)
)
(
  input                          CLK,
  input                          RST,
  input                          EN,
  input       [DATA_WIDTH-1:0]   P_Data,
  output  reg                    Serial_Data,
  output  wire                   Done
);

  reg [Counter_width-1:0] serial_counter;
  reg [DATA_WIDTH-1:0]    Parallel_Data;
  reg  		start_flag;
  
assign Done = (serial_counter == (DATA_WIDTH-1));

always @ (posedge CLK or negedge RST)
begin
  if (~RST)
    begin
      Serial_Data     <=  1'b0;
      serial_counter  <=   'b000;
      Parallel_Data   <=   'b0;
	    start_flag      <=  1'b0;
    end
  else if (EN)
    begin
      Serial_Data     <= P_Data[0];
      serial_counter  <=  'b000;
		Parallel_Data 	  <=	P_Data >> 1; 
		start_flag        <=1'b1;
		
    end
  else if (start_flag|serial_counter)
    begin
      Serial_Data    <= Parallel_Data ;   
		Parallel_Data 	 <=	Parallel_Data >> 1;  
      serial_counter <= serial_counter + 1; 
		start_flag<=1'b0;
    end
	 else
	 serial_counter<= 'b0;
end
endmodule
