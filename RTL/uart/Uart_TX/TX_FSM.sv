module TX_FSM
 (
  input                RST,
  input                CLK,
  input                PAR_EN,
  input                Data_valid,
  input                SER_DONE,
  output  reg          SER_EN,
  output  reg          busy,
  output  reg   [1:0]  sel_mux
 );

typedef enum bit  [2:0] { 
                     IDLE        = 3'b000,
                     start       = 3'b001,
                     serializing = 3'b011,
                     parity      = 3'b010,
                     stop        = 3'b110 
                        }state_e ;

state_e         current_state;
state_e         next_state;

always @ (posedge CLK or negedge RST)
begin
  if(~RST)
    current_state   <=  IDLE;
  else
    current_state   <=  next_state;
end

always @(*)
begin
  case (current_state)
    IDLE  : 
      begin
        if(Data_valid)
          next_state  =  start;
        else
          next_state  =  IDLE;
      end

    start  : 
      begin
          next_state  =  serializing;
      end

    serializing  : 
      begin
        if(SER_DONE & PAR_EN)
          next_state  =  parity;
        else if (SER_DONE)
          next_state  =  stop;
        else
          next_state  =  serializing;
      end

    parity  : 
      begin
          next_state  =  stop;
      end  

    stop  : 
      begin
          next_state  =  IDLE;
      end
    default :
      begin
          next_state  =  IDLE;
      end
  endcase
  end

always_comb
begin
  case (current_state)
    IDLE  : 
      begin
        busy    = 1'b0;
        SER_EN  = 1'b0;
        sel_mux = 2'b01;
      end
      
    start  : 
       begin
        busy    = 1'b1;
        SER_EN  = 1'b1;
        sel_mux = 2'b00;
      end
         
    serializing  : 
      begin
        busy    = 1'b1;
        SER_EN  = 1'b0;
        sel_mux = 2'b10;
      end

    parity  : 
      begin
        busy    = 1'b1;
        SER_EN  = 1'b0;
        sel_mux = 2'b11;
      end   
      
    stop  : 
      begin
        busy    = 1'b1;
        SER_EN  = 1'b0;
        sel_mux = 2'b01;
      end      
    default :
      begin
        busy    = 1'b0;
        SER_EN  = 1'b0;
        sel_mux = 2'b01;
      end
  endcase
end
endmodule
