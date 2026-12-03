module UART_RX_TOP # (parameter DATA_WIDTH = 8)
(
  input                      CLK,
  input                      RST,
  input                      PAR_TYP,
  input                      PAR_EN,
  input    [5:0]             Prescale,
  input                      RX_IN,
  output   [DATA_WIDTH-1:0]  P_DATA,
  output                     Data_valid,
  output                     Parity_Error,
  output                     Stop_Error
);

wire        enable;
wire  [3:0] bit_cnt;
wire  [4:0] edge_cnt;
wire        High;
wire  [4:0] half_edge_cnt;
wire        sampled_bit;
wire        dat_samp_en;
wire        deser_en;
wire        par_chk_en;
wire        stp_chk_en;
wire        strt_chk_en;
wire        strt_glitch;
wire        stp_done;
wire        par_done;

strt_check DUT_start
(
  .strt_chk_en (strt_chk_en),
  .sampled_bit (sampled_bit),
  .strt_glitch (strt_glitch) 
);

Stop_check DUT_stop
(
  .CLK         (CLK),
  .RST         (RST),
  .stp_chk_en  (stp_chk_en),
  .sampled_bit (sampled_bit),
  .stp_err     (Stop_Error),
  .done_flag   (stp_done)
);

Parity_Check #(.DATA_WIDTH(DATA_WIDTH)) DUT_parity
(
 .CLK         (CLK),
 .RST         (RST),
 .par_chk_en  (par_chk_en),
 .PAR_TYP     (PAR_TYP),
 .sampled_bit (sampled_bit),
 .P_DATA      (P_DATA),
 .par_err     (Parity_Error) ,
 .done_flag   (par_done)
);


deserializer #(.DATA_WIDTH(DATA_WIDTH)) DUT_deserializer
(
  .CLK         (CLK),
  .RST         (RST),
  .deser_en    (deser_en),
  .sampled_bit (sampled_bit),
  .P_DATA      (P_DATA)
);

data_sampling DUT_sampling
(
  .CLK           (CLK),
  .RST           (RST),
  .RX_IN         (RX_IN),
  .dat_samp_en   (dat_samp_en),
  .sampled_bit   (sampled_bit),
  .edge_cnt      (edge_cnt),
  .prescale      (Prescale),
  .half_edge_cnt (half_edge_cnt)  
);

edge_bit_coounter DUT_counter
(
  .CLK           (CLK),
  .RST           (RST),
  .enable        (enable),
  .High          (High),
  .edge_cnt      (edge_cnt),
  .prescale      (Prescale),
  .parr_en       (PAR_EN),
  .bit_cnt       (bit_cnt)  
);

FSM DUT_FSM
(
  .CLK           (CLK),
  .RST           (RST),
  .RX_IN         (RX_IN),
  .PAR_EN        (PAR_EN),
  .edge_cnt      (edge_cnt),
  .bit_cnt       (bit_cnt),
  .par_err       (Parity_Error),
  .strt_glitch   (strt_glitch),
  .stp_err       (Stop_Error),
  .prescale      (Prescale),
  .max_edge      (High),
  .half_edge_cnt (half_edge_cnt),

  .counter_enable  (enable),
  .dat_samp_en     (dat_samp_en),
  .deser_en        (deser_en),
  .par_chk_en      (par_chk_en),
  .strt_chk_en     (strt_chk_en),
  .stp_chk_en      (stp_chk_en),
  .data_valid      (Data_valid),
  .stp_done_flag   (stp_done),
  .par_done_flag   (par_done)
);

endmodule