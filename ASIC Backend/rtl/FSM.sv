module FSM 
(
  input              CLK,
  input              RST,
  input              RX_IN,
  input              PAR_EN,
  input       [4:0]  edge_cnt,
  input       [3:0]  bit_cnt,
  input              par_err,
  input              strt_glitch,
  input              stp_err,

  input              max_edge,
  input       [4:0]  half_edge_cnt,
  input       [5:0]  prescale,

  output  reg        counter_enable,
  output  reg        dat_samp_en,
  output  reg        deser_en,
  output  reg        par_chk_en,
  output  reg        strt_chk_en,
  output  reg        stp_chk_en,
  output  reg        data_valid,
  output  reg        stp_done_flag,
  output  reg        par_done_flag
);

  typedef enum bit  [2:0] { 
                     IDLE        = 3'b000,
                     start       = 3'b001,
                     Data        = 3'b011,
                     parity      = 3'b010,
                     stop        = 3'b110 
                        }state_e ;

  state_e         current_state;
  state_e         next_state;

  wire en;

  assign en = (edge_cnt == half_edge_cnt + 2);

  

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
        if(~RX_IN)
          next_state  =  start;
        else
          next_state  =  IDLE;
      end

    start  : 
      begin
        if (strt_glitch & (edge_cnt == (prescale>>1) +3))
          next_state  =  IDLE;
        else if (max_edge)
          next_state  =  Data;
        else 
          next_state  =  start;
      end
    
    Data  : 
      begin
        if ((bit_cnt == 4'd8) & max_edge)
        begin
          if (PAR_EN)
            next_state  =  parity;
          else
            next_state  =  stop;
        end
        else
            next_state  =  Data;
      end
    
    parity  : 
      begin
        if (~par_err & max_edge)
          next_state  =  stop;
        else if (par_err & max_edge)  
          next_state  =  IDLE;
        else
          next_state  =  parity;
      end

    stop  : 
      begin
        if (stp_err)
          next_state  = IDLE ;
        else if (~RX_IN & max_edge)
          next_state  = start ;
        else if (RX_IN & max_edge)
          next_state  = IDLE ;
        else
          next_state  =  stop;
      end
    default :
      begin
         next_state  = IDLE ;
      end
  endcase
end      


always @(*)
begin

        counter_enable = 1'b0;
        dat_samp_en    = 1'b0;
        deser_en       = 1'b0;
        par_chk_en     = 1'b0;
        strt_chk_en    = 1'b0;
        stp_chk_en     = 1'b0;
        data_valid     = 1'b0;
        stp_done_flag  = 1'b0;
        par_done_flag  = 1'b0;

  case (current_state)
    IDLE  : 
      begin
      if (~RX_IN)
      begin
        counter_enable = 1'b1;
        stp_done_flag  = 1'b1;
        par_done_flag  = 1'b1;
      end
      else
        counter_enable = 1'b0;
        stp_done_flag  = 1'b0;
        par_done_flag  = 1'b0;
      begin
      end
      end
      
    start  : 
       begin
        counter_enable  = 1'b1;
        dat_samp_en     = 1'b1;
        stp_done_flag  = 1'b1;
        par_done_flag  = 1'b1;  
      if (edge_cnt == (prescale>>1) +3)
        strt_chk_en     = 1'b1;
      else
        strt_chk_en     = 1'b0;

      if (strt_glitch)
      begin
         counter_enable  = 1'b0;
      end
      else
        counter_enable  = 1'b1;

      end
         
    Data  : 
      begin
        counter_enable = 1'b1;
        dat_samp_en    = 1'b1;
      if (en)
        deser_en       = 1'b1;
      else
        deser_en       = 1'b0;
      end

    parity  : 
      begin
        counter_enable = 1'b1;
        dat_samp_en    = 1'b1;
      if (en)
        par_chk_en     = 1'b1;
      else
        par_chk_en     = 1'b0;
      end   
      
    stop  : 
      begin
        counter_enable = 1'b1;
        dat_samp_en    = 1'b1;
        data_valid     = ((~stp_err & ~par_err) && max_edge);
      if (en)
      begin
        stp_chk_en     = 1'b1;
      end
      else if (max_edge & ~ RX_IN)
      begin
        stp_done_flag  = 1'b1;
        par_done_flag  = 1'b1;
      end
      else
      begin
        stp_chk_en     = 1'b0;
        //data_valid     = 1'b0;
        stp_done_flag  = 1'b0;
        par_done_flag  = 1'b0;
      end
      end
  endcase
end
endmodule