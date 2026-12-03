module Register_File #( parameter Address_width = 4,
                                  WIDTH         = 8,
                                  DEPTH         = 16
)
(
  input                             CLK,       
  input                             RST,       		
  input                             WrEn,      
  input                             RdEn,      
  input       [WIDTH-1:0]           WrData,    
  input       [Address_width-1:0]   Address,   
  output  reg [WIDTH-1:0]           RdData,
  output  reg                       RdData_Valid,  
  output      [WIDTH-1:0]           REG0,
  output      [WIDTH-1:0]           REG1,
  output      [WIDTH-1:0]           REG2,
  output      [WIDTH-1:0]           REG3
);

integer i;
reg [WIDTH-1:0] Register [DEPTH-1:0];       		

//assign REG
assign REG0 = Register [0];
assign REG1 = Register [1];
assign REG2 = Register [2];
assign REG3 = Register [3];

always @ (posedge CLK or negedge RST)
begin
  if (~RST)										// Asynchronous active-low reset
  begin
    RdData        <=  'b0;
    RdData_Valid  <= 1'b0;

	 for (i=0; i < DEPTH; i=i+1)
      begin
         if(i==2)
            Register [i] <= 'b10000001 ;
		     else if (i==3) 
            Register [i] <= 'b00100000 ;
         else
            Register [i] <= 'b0;
      end
  end
  else
  begin
    if (WrEn & ~RdEn)           			// Write operation (only when write enabled and read disabled)
     begin
      Register[Address] <= WrData;
      RdData_Valid  <= 1'b0;
     end
    else if (RdEn & ~WrEn)      			// Read operation (only when read enabled and write disabled)
     begin
      RdData <= Register[Address];
      RdData_Valid  <= 1'b1;
     end
    else
      RdData_Valid  <= 1'b0;
  end
end

endmodule
