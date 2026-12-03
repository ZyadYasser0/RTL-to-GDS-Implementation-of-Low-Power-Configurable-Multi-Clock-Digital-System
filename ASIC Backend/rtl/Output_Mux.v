module Output_Mux
(
  input       [1:0] sel,
  input             Ser_Data,
  input             Par_bit,
  output  reg       TX_OUT
);

	always @(*)
      begin
        case (sel)
          2'b00     :  TX_OUT  =  1'b0;
          2'b01     :  TX_OUT  =  1'b1;
          2'b10     :  TX_OUT  =  Ser_Data;
          2'b11     :  TX_OUT  =  Par_bit;
          default:  TX_OUT  =  1'b1;
        endcase 
  end
endmodule