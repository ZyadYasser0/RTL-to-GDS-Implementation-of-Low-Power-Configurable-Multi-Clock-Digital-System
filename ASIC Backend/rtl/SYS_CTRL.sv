module SYS_CTRL
(
  input                  CLK,
  input                  RST,
  input         [15:0]   ALU_OUT,
  input                  OUT_Valid,
  output  reg   [3:0]    ALU_FUN,
  output  reg            EN,
  output  reg            CLK_EN,
  output  reg   [3:0]    Address,
  output  reg            WrEn,
  output  reg            RdEn,
  output  reg   [7:0]    WrData,
  input         [7:0]    RdData,
  input                  RdData_Valid,
  input         [7:0]    RX_P_DATA,
  input                  RX_D_VLD,
  output  reg            clk_div_en,
  input                  FIFO_FULL,           
  output  reg            TX_D_VLD,
  output  reg   [7:0]    TX_P_DATA   
);

reg       Address_en;
reg [3:0] Address_REG;
reg       FIFO_ALU_EN;
reg       FIFO_RD_EN; 
reg       FIFO_ALU_RD_REG;

  typedef enum bit  [3:0] { 
                     IDLE        = 4'b0000,
                     WR_Addr     = 4'b0001,
                     WR_DATA     = 4'b0011,
                     RD_Addr     = 4'b0010,
                     OP_A        = 4'b0110,
                     OP_B        = 4'b0111,
                     FUN         = 4'b0101,
                     FIFO_1      = 4'b0100,
                     FIFO_2      = 4'b1100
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

// registering Address
  always @ (posedge  CLK or negedge RST)
    begin
      if (~RST)
        begin
          Address_REG <= 4'b0;
        end
      else if (Address_en)
        begin
          Address_REG <= RX_P_DATA;
        end
    end

//  FOR Choose between ALU OR RD FOR FIFO
  always @ (posedge  CLK or negedge RST)
    begin
      if (~RST)
        begin
          FIFO_ALU_RD_REG <= 1'b0;
        end
      else if (FIFO_ALU_EN)
        begin
          FIFO_ALU_RD_REG <= 1'b1;
        end
      else if (FIFO_RD_EN)
          FIFO_ALU_RD_REG <= 1'b0;
    end

always @ (*)
begin
  case (current_state)
    IDLE : 
      begin
        if (RX_D_VLD)
        begin
        if (RX_P_DATA == 8'hAA)
          next_state = WR_Addr;
        else if (RX_P_DATA == 8'hBB)
          next_state = RD_Addr;
        else if (RX_P_DATA == 8'hCC)
          next_state = OP_A;
        else if ( RX_P_DATA == 8'hDD)
          next_state = FUN;
        else
          next_state = IDLE;
        end
        else
          next_state = IDLE;
      end
    
    WR_Addr :
      begin
        if (RX_D_VLD)
          begin
            next_state = WR_DATA;
          end
        else
            next_state = WR_Addr;
      end
    
    WR_DATA :
      begin
        if (RX_D_VLD)
          begin
            next_state = IDLE;
          end
        else
            next_state = WR_DATA;
      end

    RD_Addr :
      begin
        if (RdData_Valid)
          begin
            next_state  =  FIFO_1;
          end
        else  
            next_state  =  RD_Addr;
      end
    
    OP_A : 
      begin
        if (RX_D_VLD)
          begin
            next_state  = OP_B;
          end
        else  
            next_state  = OP_A;
      end
     OP_B : 
      begin
        if (RX_D_VLD)
          begin
            next_state  = FUN;
          end
        else  
            next_state  = OP_B;
      end
    
     FUN :
      begin
        if (OUT_Valid)
          begin
            next_state = FIFO_1;
          end
        else
            next_state = FUN;
      end

    FIFO_1 :
      begin
        if (FIFO_ALU_RD_REG & ~FIFO_FULL)
          next_state = FIFO_2;
        else if (FIFO_FULL)
          next_state = FIFO_1;
        else
          next_state = IDLE;
      end
    
   FIFO_2 :
      begin
        if (FIFO_FULL)
          next_state = FIFO_2;
        else
          next_state = IDLE;
      end
  
     default : next_state = IDLE;
  endcase
end

always @(*)
begin
    ALU_FUN       = 4'b0;
    EN            = 1'b0;
    CLK_EN        = 1'b0;
    Address       = 4'b0;
    WrEn          = 1'b0;
    RdEn          = 1'b0;
    WrData        = 8'b0;
    TX_P_DATA     = 8'b0;
    TX_D_VLD      = 1'b0;
    clk_div_en    = 1'b1;
    Address_en    = 1'b0;
    FIFO_ALU_EN   = 1'b0;
    FIFO_RD_EN    = 1'b0;

  case (current_state)

    
    WR_Addr :
      begin
        if (RX_D_VLD)
          begin
            Address_en = 1'b1;
          end
        else
          begin
            Address = 1'b0;
          end
      end

    WR_DATA :
      begin
        if (RX_D_VLD)
          begin
            WrData  = RX_P_DATA;
            Address = Address_REG;
            WrEn    = 1'b1;
          end
        else
          begin
            WrData  = 8'b0;
            WrEn    = 1'b0;
            Address = 4'b0;
          end

      end
    
    RD_Addr :
      begin
        if (RX_D_VLD)
          begin
            Address    = RX_P_DATA;
            RdEn       = 1'b1;
            FIFO_RD_EN = 1'b1;
          end
        else
          begin
            Address    = 4'b0;
            RdEn       = 1'b0;
            FIFO_RD_EN = 1'b0;
          end
      end

    OP_A :
      begin
        if (RX_D_VLD)
          begin
            Address = 4'b0;
            WrEn    = 1'b1;
            WrData  = RX_P_DATA;
          end
        else
          begin
            Address = 4'b0;
            WrEn    = 1'b0;
            WrData  = 8'b0;
          end
      end
    
    OP_B :
      begin
        if (RX_D_VLD)
          begin
            Address = 4'b1;
            WrEn    = 1'b1;
            WrData  = RX_P_DATA;
          end
        else
          begin
            Address = 4'b0;
            WrEn    = 1'b0;
            WrData  = 8'b0;
          end
      end

    FUN :
      begin
        if (RX_D_VLD)
          begin
            ALU_FUN     = RX_P_DATA;
            EN          = 1'b1;
            CLK_EN      = 1'b1; 
            FIFO_ALU_EN = 1'b1;
          end
        else
          begin
            ALU_FUN     = 4'b0;
            EN          = 1'b0;
            CLK_EN      = 1'b0; 
            FIFO_ALU_EN = 1'b0;
          end
      end
    
    FIFO_1 :
      begin
        if (~FIFO_FULL & FIFO_ALU_RD_REG)
         begin
            TX_D_VLD        = 1'b1;
            TX_P_DATA  = ALU_OUT [7:0];
         end
        else if (~FIFO_FULL & ~FIFO_ALU_RD_REG)
          begin
               TX_D_VLD        = 1'b1;
               TX_P_DATA  = RdData;
          end
        else
          begin
               TX_D_VLD        = 1'b0;
               TX_P_DATA  = 8'b0;
          end
      end

        FIFO_2 :
      begin
        if (~FIFO_FULL)
         begin
            TX_D_VLD        = 1'b1;
            TX_P_DATA  = ALU_OUT [15:8];
         end
        else
          begin
               TX_D_VLD        = 1'b0;
               TX_P_DATA       = 8'b0;
          end
      end
  endcase
end
endmodule
