/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Thu Oct  2 21:53:55 2025
/////////////////////////////////////////////////////////////


module RST_SYNC_NUM_STAGES2_0 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;
  wire   \SYNC[1] ;

  DFFRQX2M \SYNC_reg[0]  ( .D(\SYNC[1] ), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
  DFFRQX2M \SYNC_reg[1]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\SYNC[1] ) );
endmodule


module RST_SYNC_NUM_STAGES2_1 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;
  wire   \SYNC[1] ;

  DFFRQX2M \SYNC_reg[0]  ( .D(\SYNC[1] ), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
  DFFRQX2M \SYNC_reg[1]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(\SYNC[1] ) );
endmodule


module serializer_DATA_WIDTH8 ( CLK, RST, EN, P_Data, Serial_Data, Done );
  input [7:0] P_Data;
  input CLK, RST, EN;
  output Serial_Data, Done;
  wire   start_flag, N12, N13, N14, N25, n6, n7, n8, n9, n10, n11, n12, n13,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n1, n2, n3, n4, n5;
  wire   [2:0] serial_counter;
  wire   [7:0] Parallel_Data;
  assign Done = N25;

  DFFRQX2M \Parallel_Data_reg[6]  ( .D(n21), .CK(CLK), .RN(RST), .Q(
        Parallel_Data[6]) );
  DFFRQX2M \Parallel_Data_reg[5]  ( .D(n22), .CK(CLK), .RN(RST), .Q(
        Parallel_Data[5]) );
  DFFRQX2M \Parallel_Data_reg[4]  ( .D(n23), .CK(CLK), .RN(RST), .Q(
        Parallel_Data[4]) );
  DFFRQX2M \Parallel_Data_reg[3]  ( .D(n24), .CK(CLK), .RN(RST), .Q(
        Parallel_Data[3]) );
  DFFRQX2M \Parallel_Data_reg[2]  ( .D(n25), .CK(CLK), .RN(RST), .Q(
        Parallel_Data[2]) );
  DFFRQX2M \Parallel_Data_reg[1]  ( .D(n26), .CK(CLK), .RN(RST), .Q(
        Parallel_Data[1]) );
  DFFRQX2M \Parallel_Data_reg[0]  ( .D(n27), .CK(CLK), .RN(RST), .Q(
        Parallel_Data[0]) );
  DFFRQX2M start_flag_reg ( .D(EN), .CK(CLK), .RN(RST), .Q(start_flag) );
  DFFRQX2M \serial_counter_reg[2]  ( .D(N14), .CK(CLK), .RN(RST), .Q(
        serial_counter[2]) );
  DFFRQX2M \serial_counter_reg[1]  ( .D(N13), .CK(CLK), .RN(RST), .Q(
        serial_counter[1]) );
  DFFRQX2M \serial_counter_reg[0]  ( .D(N12), .CK(CLK), .RN(RST), .Q(
        serial_counter[0]) );
  DFFRQX2M Serial_Data_reg ( .D(n20), .CK(CLK), .RN(RST), .Q(Serial_Data) );
  OAI31X1M U3 ( .A0(n19), .A1(start_flag), .A2(serial_counter[2]), .B0(n2), 
        .Y(n18) );
  INVX2M U4 ( .A(n18), .Y(n1) );
  NOR2X2M U5 ( .A(EN), .B(n1), .Y(n6) );
  NOR3X2M U6 ( .A(n4), .B(n3), .C(n5), .Y(N25) );
  NOR2X2M U7 ( .A(n18), .B(serial_counter[0]), .Y(N12) );
  NOR2X2M U8 ( .A(n17), .B(n18), .Y(N13) );
  XNOR2X2M U9 ( .A(serial_counter[0]), .B(serial_counter[1]), .Y(n17) );
  OAI21X2M U10 ( .A0(n15), .A1(n4), .B0(n16), .Y(N14) );
  NAND4X2M U11 ( .A(serial_counter[1]), .B(serial_counter[0]), .C(n1), .D(n4), 
        .Y(n16) );
  AOI21X2M U12 ( .A0(n1), .A1(n5), .B0(N12), .Y(n15) );
  INVX2M U13 ( .A(serial_counter[1]), .Y(n5) );
  INVX2M U14 ( .A(serial_counter[0]), .Y(n3) );
  OAI2BB1X2M U15 ( .A0N(Serial_Data), .A1N(n6), .B0(n7), .Y(n20) );
  AOI22X1M U16 ( .A0(Parallel_Data[0]), .A1(n1), .B0(P_Data[0]), .B1(EN), .Y(
        n7) );
  OAI2BB1X2M U17 ( .A0N(n6), .A1N(Parallel_Data[0]), .B0(n14), .Y(n27) );
  AOI22X1M U18 ( .A0(Parallel_Data[1]), .A1(n1), .B0(P_Data[1]), .B1(EN), .Y(
        n14) );
  OAI2BB1X2M U19 ( .A0N(n6), .A1N(Parallel_Data[1]), .B0(n13), .Y(n26) );
  AOI22X1M U20 ( .A0(Parallel_Data[2]), .A1(n1), .B0(P_Data[2]), .B1(EN), .Y(
        n13) );
  OAI2BB1X2M U21 ( .A0N(n6), .A1N(Parallel_Data[2]), .B0(n12), .Y(n25) );
  AOI22X1M U22 ( .A0(Parallel_Data[3]), .A1(n1), .B0(P_Data[3]), .B1(EN), .Y(
        n12) );
  OAI2BB1X2M U23 ( .A0N(n6), .A1N(Parallel_Data[3]), .B0(n11), .Y(n24) );
  AOI22X1M U24 ( .A0(Parallel_Data[4]), .A1(n1), .B0(P_Data[4]), .B1(EN), .Y(
        n11) );
  OAI2BB1X2M U25 ( .A0N(n6), .A1N(Parallel_Data[4]), .B0(n10), .Y(n23) );
  AOI22X1M U26 ( .A0(Parallel_Data[5]), .A1(n1), .B0(P_Data[5]), .B1(EN), .Y(
        n10) );
  OAI2BB1X2M U27 ( .A0N(n6), .A1N(Parallel_Data[5]), .B0(n9), .Y(n22) );
  AOI22X1M U28 ( .A0(Parallel_Data[6]), .A1(n1), .B0(P_Data[6]), .B1(EN), .Y(
        n9) );
  OAI2BB1X2M U29 ( .A0N(n6), .A1N(Parallel_Data[6]), .B0(n8), .Y(n21) );
  NAND2X2M U30 ( .A(P_Data[7]), .B(EN), .Y(n8) );
  NAND2X2M U31 ( .A(n3), .B(n5), .Y(n19) );
  INVX2M U32 ( .A(EN), .Y(n2) );
  INVX2M U33 ( .A(serial_counter[2]), .Y(n4) );
endmodule


module parity_calc_DATA_WIDTH8 ( CLK, RST, EN, Parallel_Data, PAR_TYP, Par_bit
 );
  input [7:0] Parallel_Data;
  input CLK, RST, EN, PAR_TYP;
  output Par_bit;
  wire   n1, n3, n4, n5, n6, n7, n2;

  DFFRQX2M Par_bit_reg ( .D(n7), .CK(CLK), .RN(RST), .Q(Par_bit) );
  XNOR2X2M U2 ( .A(Parallel_Data[3]), .B(Parallel_Data[2]), .Y(n5) );
  XOR3XLM U3 ( .A(Parallel_Data[5]), .B(Parallel_Data[4]), .C(n6), .Y(n3) );
  CLKXOR2X2M U4 ( .A(Parallel_Data[7]), .B(Parallel_Data[6]), .Y(n6) );
  OAI2BB2X1M U5 ( .B0(n1), .B1(n2), .A0N(Par_bit), .A1N(n2), .Y(n7) );
  INVX2M U6 ( .A(EN), .Y(n2) );
  XOR3XLM U7 ( .A(n3), .B(PAR_TYP), .C(n4), .Y(n1) );
  XOR3XLM U8 ( .A(Parallel_Data[1]), .B(Parallel_Data[0]), .C(n5), .Y(n4) );
endmodule


module TX_FSM ( RST, CLK, PAR_EN, Data_valid, SER_DONE, SER_EN, busy, sel_mux
 );
  output [1:0] sel_mux;
  input RST, CLK, PAR_EN, Data_valid, SER_DONE;
  output SER_EN, busy;
  wire   n5, n6, n1, n2, n3, n4;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        current_state[1]) );
  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        current_state[2]) );
  DFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        current_state[0]) );
  INVX2M U3 ( .A(sel_mux[1]), .Y(n3) );
  NOR2X2M U4 ( .A(n4), .B(current_state[2]), .Y(sel_mux[1]) );
  NAND2BX2M U5 ( .AN(current_state[2]), .B(current_state[0]), .Y(sel_mux[0])
         );
  INVX2M U6 ( .A(current_state[1]), .Y(n4) );
  NOR2X2M U7 ( .A(sel_mux[0]), .B(current_state[1]), .Y(SER_EN) );
  OAI211X2M U8 ( .A0(SER_DONE), .A1(sel_mux[0]), .B0(n6), .C0(n2), .Y(
        next_state[0]) );
  INVX2M U9 ( .A(SER_EN), .Y(n2) );
  NAND3BX2M U10 ( .AN(current_state[2]), .B(n4), .C(Data_valid), .Y(n6) );
  OAI21X2M U11 ( .A0(current_state[0]), .A1(n4), .B0(sel_mux[0]), .Y(busy) );
  OAI21X2M U12 ( .A0(current_state[2]), .A1(n1), .B0(n3), .Y(next_state[1]) );
  NOR2X2M U13 ( .A(n5), .B(n3), .Y(next_state[2]) );
  AOI2B1X1M U14 ( .A1N(PAR_EN), .A0(SER_DONE), .B0(n1), .Y(n5) );
  INVX2M U15 ( .A(current_state[0]), .Y(n1) );
endmodule


module Output_Mux ( sel, Ser_Data, Par_bit, TX_OUT );
  input [1:0] sel;
  input Ser_Data, Par_bit;
  output TX_OUT;
  wire   n2, n3, n1;

  OAI21X2M U3 ( .A0(n2), .A1(n1), .B0(n3), .Y(TX_OUT) );
  NAND3X2M U4 ( .A(Ser_Data), .B(n1), .C(sel[1]), .Y(n3) );
  NOR2BX2M U5 ( .AN(sel[1]), .B(Par_bit), .Y(n2) );
  INVX2M U6 ( .A(sel[0]), .Y(n1) );
endmodule


module UART_TX_TOP_DATA_WIDTH8 ( P_Data, DATA_VALID, PAR_EN, PAR_TYP, CLK, RST, 
        TX_OUT, busy );
  input [7:0] P_Data;
  input DATA_VALID, PAR_EN, PAR_TYP, CLK, RST;
  output TX_OUT, busy;
  wire   SER_EN, SER_DATA, SER_DONE, PAR_BIT;
  wire   [1:0] mux_sel;

  serializer_DATA_WIDTH8 DUT1 ( .CLK(CLK), .RST(RST), .EN(SER_EN), .P_Data(
        P_Data), .Serial_Data(SER_DATA), .Done(SER_DONE) );
  parity_calc_DATA_WIDTH8 DUT2 ( .CLK(CLK), .RST(RST), .EN(SER_EN), 
        .Parallel_Data(P_Data), .PAR_TYP(PAR_TYP), .Par_bit(PAR_BIT) );
  TX_FSM DUT3 ( .RST(RST), .CLK(CLK), .PAR_EN(PAR_EN), .Data_valid(DATA_VALID), 
        .SER_DONE(SER_DONE), .SER_EN(SER_EN), .busy(busy), .sel_mux(mux_sel)
         );
  Output_Mux DUT4 ( .sel(mux_sel), .Ser_Data(SER_DATA), .Par_bit(PAR_BIT), 
        .TX_OUT(TX_OUT) );
endmodule


module strt_check ( strt_chk_en, sampled_bit, strt_glitch );
  input strt_chk_en, sampled_bit;
  output strt_glitch;


  AND2X2M U2 ( .A(strt_chk_en), .B(sampled_bit), .Y(strt_glitch) );
endmodule


module Stop_check ( CLK, RST, stp_chk_en, sampled_bit, done_flag, stp_err );
  input CLK, RST, stp_chk_en, sampled_bit, done_flag;
  output stp_err;
  wire   n1, n3, n2;

  DFFRX2M stp_err_reg ( .D(n3), .CK(CLK), .RN(RST), .Q(stp_err), .QN(n1) );
  OAI32X1M U3 ( .A0(n1), .A1(stp_chk_en), .A2(done_flag), .B0(sampled_bit), 
        .B1(n2), .Y(n3) );
  INVX2M U4 ( .A(stp_chk_en), .Y(n2) );
endmodule


module Parity_Check_DATA_WIDTH8 ( CLK, RST, sampled_bit, par_chk_en, PAR_TYP, 
        done_flag, P_DATA, par_err );
  input [7:0] P_DATA;
  input CLK, RST, sampled_bit, par_chk_en, PAR_TYP, done_flag;
  output par_err;
  wire   n1, n3, n4, n5, n6, n7, n8, n9, n2;

  DFFRX2M par_err_reg ( .D(n9), .CK(CLK), .RN(RST), .Q(par_err), .QN(n1) );
  OAI32X1M U3 ( .A0(n1), .A1(par_chk_en), .A2(done_flag), .B0(n3), .B1(n2), 
        .Y(n9) );
  INVX2M U4 ( .A(par_chk_en), .Y(n2) );
  XOR3XLM U5 ( .A(n4), .B(n5), .C(n6), .Y(n3) );
  XNOR2X2M U6 ( .A(sampled_bit), .B(PAR_TYP), .Y(n6) );
  XOR3XLM U7 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n7), .Y(n5) );
  XNOR2X2M U8 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n7) );
  XOR3XLM U9 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n8), .Y(n4) );
  XNOR2X2M U10 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n8) );
endmodule


module deserializer_DATA_WIDTH8 ( CLK, RST, deser_en, sampled_bit, P_DATA );
  output [7:0] P_DATA;
  input CLK, RST, deser_en, sampled_bit;
  wire   n9, n10, n11, n12, n13, n14, n15, n16, n1, n2, n3, n4, n5, n6, n7, n8,
         n17;

  DFFRQX2M \P_DATA_reg[0]  ( .D(n9), .CK(CLK), .RN(RST), .Q(P_DATA[0]) );
  DFFRQX2M \P_DATA_reg[5]  ( .D(n14), .CK(CLK), .RN(RST), .Q(P_DATA[5]) );
  DFFRQX2M \P_DATA_reg[1]  ( .D(n10), .CK(CLK), .RN(RST), .Q(P_DATA[1]) );
  DFFRQX2M \P_DATA_reg[4]  ( .D(n13), .CK(CLK), .RN(RST), .Q(P_DATA[4]) );
  DFFRQX2M \P_DATA_reg[7]  ( .D(n16), .CK(CLK), .RN(RST), .Q(P_DATA[7]) );
  DFFRQX2M \P_DATA_reg[3]  ( .D(n12), .CK(CLK), .RN(RST), .Q(P_DATA[3]) );
  DFFRQX2M \P_DATA_reg[6]  ( .D(n15), .CK(CLK), .RN(RST), .Q(P_DATA[6]) );
  DFFRQX2M \P_DATA_reg[2]  ( .D(n11), .CK(CLK), .RN(RST), .Q(P_DATA[2]) );
  INVX2M U2 ( .A(n1), .Y(n2) );
  OAI22X1M U3 ( .A0(n2), .A1(n8), .B0(n1), .B1(n17), .Y(n10) );
  OAI22X1M U4 ( .A0(n2), .A1(n7), .B0(n1), .B1(n8), .Y(n11) );
  OAI22X1M U5 ( .A0(n2), .A1(n6), .B0(n1), .B1(n7), .Y(n12) );
  OAI22X1M U6 ( .A0(n2), .A1(n5), .B0(n1), .B1(n6), .Y(n13) );
  OAI22X1M U7 ( .A0(n2), .A1(n4), .B0(n1), .B1(n5), .Y(n14) );
  OAI22X1M U8 ( .A0(n2), .A1(n3), .B0(n1), .B1(n4), .Y(n15) );
  OAI2BB2X1M U9 ( .B0(n1), .B1(n3), .A0N(sampled_bit), .A1N(n1), .Y(n16) );
  BUFX2M U10 ( .A(deser_en), .Y(n1) );
  OAI2BB2X1M U11 ( .B0(n17), .B1(n2), .A0N(P_DATA[0]), .A1N(n2), .Y(n9) );
  INVX2M U12 ( .A(P_DATA[2]), .Y(n8) );
  INVX2M U13 ( .A(P_DATA[6]), .Y(n4) );
  INVX2M U14 ( .A(P_DATA[7]), .Y(n3) );
  INVX2M U15 ( .A(P_DATA[3]), .Y(n7) );
  INVX2M U16 ( .A(P_DATA[1]), .Y(n17) );
  INVX2M U17 ( .A(P_DATA[4]), .Y(n6) );
  INVX2M U18 ( .A(P_DATA[5]), .Y(n5) );
endmodule


module data_sampling ( CLK, RST, RX_IN, dat_samp_en, edge_cnt, prescale, 
        half_edge_cnt, sampled_bit );
  input [4:0] edge_cnt;
  input [5:0] prescale;
  output [4:0] half_edge_cnt;
  input CLK, RST, RX_IN, dat_samp_en;
  output sampled_bit;
  wire   N8, N9, N10, N11, N13, N14, N16, N17, N19, N20, N28, n12, n13, n15,
         n18, n19, n20, \sub_23/carry[4] , \sub_23/carry[3] , \r65/carry[4] ,
         \r65/carry[3] , n1, n2, n8, n9, n10, n11, n14, n16, n17, n21, n22,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35;
  wire   [2:0] samples;
  assign N14 = prescale[1];

  DFFRQX2M \samples_reg[2]  ( .D(n18), .CK(CLK), .RN(RST), .Q(samples[2]) );
  DFFRQX2M \samples_reg[1]  ( .D(n19), .CK(CLK), .RN(RST), .Q(samples[1]) );
  DFFRX1M \samples_reg[0]  ( .D(n20), .CK(CLK), .RN(RST), .Q(samples[0]), .QN(
        n34) );
  NOR2X2M U3 ( .A(prescale[5]), .B(\sub_23/carry[4] ), .Y(n1) );
  OAI2BB2X1M U4 ( .B0(n33), .B1(n34), .A0N(RX_IN), .A1N(n33), .Y(n20) );
  OAI22X1M U5 ( .A0(n33), .A1(n35), .B0(n34), .B1(n15), .Y(n19) );
  INVX2M U6 ( .A(n15), .Y(n33) );
  INVX2M U7 ( .A(N10), .Y(n32) );
  INVX2M U8 ( .A(N9), .Y(n31) );
  INVX2M U9 ( .A(N16), .Y(n22) );
  INVX2M U10 ( .A(N17), .Y(n23) );
  INVX2M U11 ( .A(edge_cnt[3]), .Y(n21) );
  INVX2M U12 ( .A(edge_cnt[2]), .Y(n17) );
  NAND4X2M U13 ( .A(dat_samp_en), .B(N28), .C(n12), .D(n13), .Y(sampled_bit)
         );
  NAND2X2M U14 ( .A(samples[1]), .B(samples[0]), .Y(n12) );
  OAI21X2M U15 ( .A0(samples[0]), .A1(samples[1]), .B0(samples[2]), .Y(n13) );
  OA21X2M U16 ( .A0(n9), .A1(edge_cnt[1]), .B0(prescale[2]), .Y(n8) );
  INVX2M U17 ( .A(edge_cnt[4]), .Y(n30) );
  INVX2M U18 ( .A(prescale[2]), .Y(N8) );
  NAND3X2M U19 ( .A(N13), .B(dat_samp_en), .C(N20), .Y(n15) );
  OAI2BB2X1M U20 ( .B0(n35), .B1(n15), .A0N(n15), .A1N(samples[2]), .Y(n18) );
  INVX2M U21 ( .A(samples[1]), .Y(n35) );
  XNOR2X2M U22 ( .A(prescale[5]), .B(\r65/carry[4] ), .Y(n2) );
  BUFX2M U23 ( .A(prescale[5]), .Y(half_edge_cnt[4]) );
  BUFX2M U24 ( .A(prescale[4]), .Y(half_edge_cnt[3]) );
  BUFX2M U25 ( .A(prescale[3]), .Y(half_edge_cnt[2]) );
  BUFX2M U26 ( .A(prescale[2]), .Y(half_edge_cnt[1]) );
  BUFX2M U27 ( .A(N14), .Y(half_edge_cnt[0]) );
  XNOR2X1M U28 ( .A(\sub_23/carry[4] ), .B(prescale[5]), .Y(N11) );
  OR2X1M U29 ( .A(prescale[4]), .B(\sub_23/carry[3] ), .Y(\sub_23/carry[4] )
         );
  XNOR2X1M U30 ( .A(\sub_23/carry[3] ), .B(prescale[4]), .Y(N10) );
  OR2X1M U31 ( .A(prescale[3]), .B(prescale[2]), .Y(\sub_23/carry[3] ) );
  XNOR2X1M U32 ( .A(prescale[2]), .B(prescale[3]), .Y(N9) );
  AND2X1M U33 ( .A(\r65/carry[4] ), .B(prescale[5]), .Y(N19) );
  AND2X1M U34 ( .A(\r65/carry[3] ), .B(prescale[4]), .Y(\r65/carry[4] ) );
  CLKXOR2X2M U35 ( .A(prescale[4]), .B(\r65/carry[3] ), .Y(N17) );
  AND2X1M U36 ( .A(prescale[2]), .B(prescale[3]), .Y(\r65/carry[3] ) );
  CLKXOR2X2M U37 ( .A(prescale[3]), .B(prescale[2]), .Y(N16) );
  NAND2BX1M U38 ( .AN(edge_cnt[0]), .B(N14), .Y(n9) );
  AOI221XLM U39 ( .A0(edge_cnt[2]), .A1(n22), .B0(edge_cnt[1]), .B1(n9), .C0(
        n8), .Y(n10) );
  AOI221XLM U40 ( .A0(N17), .A1(n21), .B0(N16), .B1(n17), .C0(n10), .Y(n11) );
  AOI221XLM U41 ( .A0(edge_cnt[4]), .A1(n2), .B0(edge_cnt[3]), .B1(n23), .C0(
        n11), .Y(n14) );
  NOR2X1M U42 ( .A(N19), .B(n14), .Y(n16) );
  OAI21X1M U43 ( .A0(edge_cnt[4]), .A1(n2), .B0(n16), .Y(N20) );
  CLKINVX1M U44 ( .A(N20), .Y(N28) );
  NAND2BX1M U45 ( .AN(N14), .B(edge_cnt[0]), .Y(n25) );
  AOI2BB1X1M U46 ( .A0N(n25), .A1N(N8), .B0(edge_cnt[1]), .Y(n24) );
  AOI221XLM U47 ( .A0(N9), .A1(n17), .B0(N8), .B1(n25), .C0(n24), .Y(n26) );
  AOI221XLM U48 ( .A0(edge_cnt[3]), .A1(n32), .B0(edge_cnt[2]), .B1(n31), .C0(
        n26), .Y(n27) );
  AOI221XLM U49 ( .A0(N11), .A1(n30), .B0(N10), .B1(n21), .C0(n27), .Y(n28) );
  AOI2B1X1M U50 ( .A1N(N11), .A0(edge_cnt[4]), .B0(n28), .Y(n29) );
  NOR2X1M U51 ( .A(n1), .B(n29), .Y(N13) );
endmodule


module edge_bit_coounter ( CLK, RST, enable, parr_en, prescale, edge_cnt, 
        bit_cnt, High );
  input [5:0] prescale;
  output [4:0] edge_cnt;
  output [3:0] bit_cnt;
  input CLK, RST, enable, parr_en;
  output High;
  wire   N5, N6, N7, N8, N9, N10, N11, N24, N25, N26, N27, N41, N42, N43, N44,
         N45, n11, n12, n13, n17, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n30, n31, n32, n33, n34, n35, \add_41/carry[4] ,
         \add_41/carry[3] , \add_41/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n14, n15, n16, n18, n29, n36, n37, n38, n39, n40, n41;
  wire   [3:0] frame_size;

  DFFRQX2M \frame_size_reg[1]  ( .D(n30), .CK(CLK), .RN(RST), .Q(frame_size[1]) );
  DFFRQX2M \frame_size_reg[3]  ( .D(n39), .CK(CLK), .RN(RST), .Q(frame_size[3]) );
  DFFRQX2M \frame_size_reg[0]  ( .D(n31), .CK(CLK), .RN(RST), .Q(frame_size[0]) );
  DFFRX1M \edge_cnt_reg[0]  ( .D(N41), .CK(CLK), .RN(RST), .Q(edge_cnt[0]), 
        .QN(N24) );
  DFFRX1M \bit_cnt_reg[0]  ( .D(n35), .CK(CLK), .RN(RST), .Q(bit_cnt[0]), .QN(
        n36) );
  DFFRX1M \bit_cnt_reg[1]  ( .D(n34), .CK(CLK), .RN(RST), .Q(bit_cnt[1]), .QN(
        n37) );
  DFFRX1M \bit_cnt_reg[2]  ( .D(n33), .CK(CLK), .RN(RST), .Q(bit_cnt[2]), .QN(
        n38) );
  DFFRX1M \bit_cnt_reg[3]  ( .D(n32), .CK(CLK), .RN(RST), .Q(bit_cnt[3]), .QN(
        n40) );
  DFFRQX1M \edge_cnt_reg[3]  ( .D(N44), .CK(CLK), .RN(RST), .Q(edge_cnt[3]) );
  DFFRQX1M \edge_cnt_reg[2]  ( .D(N43), .CK(CLK), .RN(RST), .Q(edge_cnt[2]) );
  DFFRQX1M \edge_cnt_reg[1]  ( .D(N42), .CK(CLK), .RN(RST), .Q(edge_cnt[1]) );
  DFFRQX1M \edge_cnt_reg[4]  ( .D(N45), .CK(CLK), .RN(RST), .Q(edge_cnt[4]) );
  INVX2M U3 ( .A(n19), .Y(n29) );
  OAI32X1M U4 ( .A0(n38), .A1(n11), .A2(n12), .B0(n13), .B1(n40), .Y(n32) );
  NAND2BX2M U5 ( .AN(High), .B(enable), .Y(n19) );
  INVX2M U6 ( .A(n11), .Y(n18) );
  AOI21X2M U7 ( .A0(n12), .A1(n18), .B0(n29), .Y(n13) );
  NOR2BX2M U8 ( .AN(N25), .B(n19), .Y(N42) );
  NOR2BX2M U9 ( .AN(N26), .B(n19), .Y(N43) );
  NOR2BX2M U10 ( .AN(N27), .B(n19), .Y(N44) );
  INVX2M U11 ( .A(n21), .Y(n39) );
  OR2X2M U12 ( .A(prescale[1]), .B(prescale[0]), .Y(n2) );
  NAND4X1M U13 ( .A(enable), .B(High), .C(n20), .D(n39), .Y(n11) );
  OAI2BB1X2M U14 ( .A0N(n40), .A1N(frame_size[3]), .B0(n22), .Y(n20) );
  OAI32X1M U15 ( .A0(n11), .A1(bit_cnt[1]), .A2(n36), .B0(n17), .B1(n37), .Y(
        n34) );
  AOI21X2M U16 ( .A0(n18), .A1(n36), .B0(n29), .Y(n17) );
  OAI32X1M U17 ( .A0(n12), .A1(bit_cnt[2]), .A2(n11), .B0(n13), .B1(n38), .Y(
        n33) );
  OAI22X1M U18 ( .A0(n36), .A1(n19), .B0(bit_cnt[0]), .B1(n11), .Y(n35) );
  OAI2BB2X1M U19 ( .B0(n23), .B1(n24), .A0N(N24), .A1N(n29), .Y(N41) );
  OAI211X2M U20 ( .A0(frame_size[0]), .A1(n36), .B0(n22), .C0(n26), .Y(n23) );
  NAND3XLM U21 ( .A(enable), .B(High), .C(n25), .Y(n24) );
  NOR2X2M U22 ( .A(n1), .B(n19), .Y(N45) );
  XNOR2X2M U23 ( .A(\add_41/carry[4] ), .B(edge_cnt[4]), .Y(n1) );
  AOI22X1M U24 ( .A0(bit_cnt[1]), .A1(n41), .B0(frame_size[3]), .B1(n40), .Y(
        n25) );
  NOR2X2M U25 ( .A(n40), .B(frame_size[3]), .Y(n21) );
  OAI2B11X2M U26 ( .A1N(n27), .A0(n37), .B0(n28), .C0(n38), .Y(n22) );
  OAI21X2M U27 ( .A0(bit_cnt[1]), .A1(n27), .B0(n41), .Y(n28) );
  NAND2X2M U28 ( .A(frame_size[0]), .B(n36), .Y(n27) );
  NAND2X2M U29 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .Y(n12) );
  ADDHX1M U30 ( .A(edge_cnt[2]), .B(\add_41/carry[2] ), .CO(\add_41/carry[3] ), 
        .S(N26) );
  ADDHX1M U31 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_41/carry[2] ), .S(
        N25) );
  INVX2M U32 ( .A(frame_size[1]), .Y(n41) );
  ADDHX1M U33 ( .A(edge_cnt[3]), .B(\add_41/carry[3] ), .CO(\add_41/carry[4] ), 
        .S(N27) );
  OAI2BB2X1M U34 ( .B0(n40), .B1(n41), .A0N(n40), .A1N(parr_en), .Y(n30) );
  OAI2BB2X1M U35 ( .B0(parr_en), .B1(bit_cnt[3]), .A0N(bit_cnt[3]), .A1N(
        frame_size[0]), .Y(n31) );
  NOR2X2M U36 ( .A(bit_cnt[2]), .B(n21), .Y(n26) );
  CLKINVX1M U37 ( .A(prescale[0]), .Y(N5) );
  OAI2BB1X1M U38 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n2), .Y(N6) );
  OR2X1M U39 ( .A(n2), .B(prescale[2]), .Y(n3) );
  OAI2BB1X1M U40 ( .A0N(n2), .A1N(prescale[2]), .B0(n3), .Y(N7) );
  OR2X1M U41 ( .A(n3), .B(prescale[3]), .Y(n4) );
  OAI2BB1X1M U42 ( .A0N(n3), .A1N(prescale[3]), .B0(n4), .Y(N8) );
  OR2X1M U43 ( .A(n4), .B(prescale[4]), .Y(n5) );
  OAI2BB1X1M U44 ( .A0N(n4), .A1N(prescale[4]), .B0(n5), .Y(N9) );
  NOR2X1M U45 ( .A(n5), .B(prescale[5]), .Y(N11) );
  AO21XLM U46 ( .A0(n5), .A1(prescale[5]), .B0(N11), .Y(N10) );
  NOR2BX1M U47 ( .AN(edge_cnt[0]), .B(N5), .Y(n6) );
  OAI2B2X1M U48 ( .A1N(N6), .A0(n6), .B0(edge_cnt[1]), .B1(n6), .Y(n9) );
  NOR2BX1M U49 ( .AN(N5), .B(edge_cnt[0]), .Y(n7) );
  OAI2B2X1M U50 ( .A1N(edge_cnt[1]), .A0(n7), .B0(N6), .B1(n7), .Y(n8) );
  NAND4BBX1M U51 ( .AN(N11), .BN(N10), .C(n9), .D(n8), .Y(n16) );
  CLKXOR2X2M U52 ( .A(N9), .B(edge_cnt[4]), .Y(n15) );
  CLKXOR2X2M U53 ( .A(N7), .B(edge_cnt[2]), .Y(n14) );
  CLKXOR2X2M U54 ( .A(N8), .B(edge_cnt[3]), .Y(n10) );
  NOR4X1M U55 ( .A(n16), .B(n15), .C(n14), .D(n10), .Y(High) );
endmodule


module FSM ( CLK, RST, RX_IN, PAR_EN, edge_cnt, bit_cnt, par_err, strt_glitch, 
        stp_err, max_edge, half_edge_cnt, prescale, counter_enable, 
        dat_samp_en, deser_en, par_chk_en, strt_chk_en, stp_chk_en, data_valid, 
        stp_done_flag, par_done_flag );
  input [4:0] edge_cnt;
  input [3:0] bit_cnt;
  input [4:0] half_edge_cnt;
  input [5:0] prescale;
  input CLK, RST, RX_IN, PAR_EN, par_err, strt_glitch, stp_err, max_edge;
  output counter_enable, dat_samp_en, deser_en, par_chk_en, strt_chk_en,
         stp_chk_en, data_valid, stp_done_flag, par_done_flag;
  wire   N18, N19, N20, N21, N22, N23, N45, N46, N47, N48, N49, N50, N51, n23,
         n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37,
         n38, \add_41/carry[4] , \add_41/carry[3] , \r79/carry[2] ,
         \r79/carry[3] , \r79/carry[4] , n1, n3, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n39, n40,
         n41, n42, n43, n44, n45;
  wire   [2:0] current_state;
  wire   [2:0] next_state;
  assign N18 = half_edge_cnt[0];

  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        current_state[2]) );
  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        current_state[1]) );
  DFFRX1M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        current_state[0]), .QN(n21) );
  NOR2X2M U3 ( .A(n20), .B(n40), .Y(n38) );
  NAND3X2M U4 ( .A(n20), .B(n45), .C(max_edge), .Y(n34) );
  OAI211X2M U5 ( .A0(strt_glitch), .A1(n23), .B0(n22), .C0(n38), .Y(
        counter_enable) );
  INVX2M U6 ( .A(n36), .Y(n22) );
  NAND2BX2M U7 ( .AN(RX_IN), .B(n1), .Y(n25) );
  INVXLM U8 ( .A(max_edge), .Y(n42) );
  NOR2BX2M U9 ( .AN(N51), .B(n23), .Y(strt_chk_en) );
  NAND2X2M U10 ( .A(strt_glitch), .B(N51), .Y(n33) );
  NAND2X2M U11 ( .A(n38), .B(n23), .Y(dat_samp_en) );
  NOR3X2M U12 ( .A(n26), .B(n21), .C(n1), .Y(deser_en) );
  INVX2M U13 ( .A(n24), .Y(n20) );
  INVX2M U14 ( .A(n26), .Y(n40) );
  INVX2M U15 ( .A(half_edge_cnt[1]), .Y(N19) );
  NOR2X2M U16 ( .A(par_err), .B(n34), .Y(data_valid) );
  NOR3X2M U17 ( .A(n26), .B(current_state[0]), .C(n1), .Y(par_chk_en) );
  NOR2X2M U18 ( .A(n24), .B(n1), .Y(stp_chk_en) );
  NOR3X2M U19 ( .A(current_state[0]), .B(current_state[2]), .C(RX_IN), .Y(n36)
         );
  OAI221X1M U20 ( .A0(RX_IN), .A1(n34), .B0(n19), .B1(n23), .C0(n35), .Y(
        next_state[0]) );
  INVX2M U21 ( .A(n33), .Y(n19) );
  AOI32X1M U22 ( .A0(current_state[0]), .A1(n29), .A2(n40), .B0(n36), .B1(n39), 
        .Y(n35) );
  OAI32XLM U23 ( .A0(n24), .A1(stp_err), .A2(max_edge), .B0(n27), .B1(n26), 
        .Y(next_state[2]) );
  AOI32XLM U24 ( .A0(n21), .A1(n44), .A2(max_edge), .B0(n28), .B1(n43), .Y(n27) );
  NOR2X2M U25 ( .A(PAR_EN), .B(n21), .Y(n28) );
  INVX2M U26 ( .A(n29), .Y(n43) );
  NAND3XLM U27 ( .A(bit_cnt[3]), .B(max_edge), .C(n37), .Y(n29) );
  NOR3X2M U28 ( .A(bit_cnt[0]), .B(bit_cnt[2]), .C(bit_cnt[1]), .Y(n37) );
  OAI211X2M U29 ( .A0(n30), .A1(n26), .B0(n31), .C0(n32), .Y(next_state[1]) );
  NAND4XLM U30 ( .A(max_edge), .B(current_state[0]), .C(n33), .D(n41), .Y(n32)
         );
  NAND4X2M U31 ( .A(current_state[1]), .B(n21), .C(n42), .D(n45), .Y(n31) );
  NOR3X2M U32 ( .A(n44), .B(current_state[0]), .C(n42), .Y(n30) );
  OR4X1M U33 ( .A(n18), .B(n17), .C(n16), .D(n15), .Y(n1) );
  NAND2X2M U34 ( .A(current_state[1]), .B(n41), .Y(n26) );
  NAND3X2M U35 ( .A(n39), .B(n41), .C(current_state[0]), .Y(n23) );
  NAND3X2M U36 ( .A(current_state[1]), .B(n21), .C(current_state[2]), .Y(n24)
         );
  INVX2M U37 ( .A(current_state[2]), .Y(n41) );
  INVX2M U38 ( .A(current_state[1]), .Y(n39) );
  INVX2M U39 ( .A(stp_err), .Y(n45) );
  INVX2M U40 ( .A(par_err), .Y(n44) );
  BUFX2M U41 ( .A(stp_done_flag), .Y(par_done_flag) );
  OAI31X1M U42 ( .A0(n25), .A1(n24), .A2(n42), .B0(n23), .Y(stp_done_flag) );
  AND2X1M U43 ( .A(\r79/carry[4] ), .B(prescale[5]), .Y(N50) );
  CLKXOR2X2M U44 ( .A(prescale[5]), .B(\r79/carry[4] ), .Y(N49) );
  AND2X1M U45 ( .A(\r79/carry[3] ), .B(prescale[4]), .Y(\r79/carry[4] ) );
  CLKXOR2X2M U46 ( .A(prescale[4]), .B(\r79/carry[3] ), .Y(N48) );
  AND2X1M U47 ( .A(\r79/carry[2] ), .B(prescale[3]), .Y(\r79/carry[3] ) );
  CLKXOR2X2M U48 ( .A(prescale[3]), .B(\r79/carry[2] ), .Y(N47) );
  OR2X1M U49 ( .A(prescale[2]), .B(prescale[1]), .Y(\r79/carry[2] ) );
  XNOR2X1M U50 ( .A(prescale[1]), .B(prescale[2]), .Y(N46) );
  AND2X1M U51 ( .A(\add_41/carry[4] ), .B(half_edge_cnt[4]), .Y(N23) );
  CLKXOR2X2M U52 ( .A(half_edge_cnt[4]), .B(\add_41/carry[4] ), .Y(N22) );
  AND2X1M U53 ( .A(\add_41/carry[3] ), .B(half_edge_cnt[3]), .Y(
        \add_41/carry[4] ) );
  CLKXOR2X2M U54 ( .A(half_edge_cnt[3]), .B(\add_41/carry[3] ), .Y(N21) );
  AND2X1M U55 ( .A(half_edge_cnt[1]), .B(half_edge_cnt[2]), .Y(
        \add_41/carry[3] ) );
  CLKXOR2X2M U56 ( .A(half_edge_cnt[2]), .B(half_edge_cnt[1]), .Y(N20) );
  CLKINVX1M U57 ( .A(prescale[1]), .Y(N45) );
  NOR2BX1M U58 ( .AN(N45), .B(edge_cnt[0]), .Y(n3) );
  OAI2B2X1M U59 ( .A1N(edge_cnt[1]), .A0(n3), .B0(N46), .B1(n3), .Y(n6) );
  NOR2BX1M U60 ( .AN(edge_cnt[0]), .B(N45), .Y(n4) );
  OAI2B2X1M U61 ( .A1N(N46), .A0(n4), .B0(edge_cnt[1]), .B1(n4), .Y(n5) );
  NAND3BX1M U62 ( .AN(N50), .B(n6), .C(n5), .Y(n10) );
  CLKXOR2X2M U63 ( .A(N49), .B(edge_cnt[4]), .Y(n9) );
  CLKXOR2X2M U64 ( .A(N47), .B(edge_cnt[2]), .Y(n8) );
  CLKXOR2X2M U65 ( .A(N48), .B(edge_cnt[3]), .Y(n7) );
  NOR4X1M U66 ( .A(n10), .B(n9), .C(n8), .D(n7), .Y(N51) );
  NOR2BX1M U67 ( .AN(N18), .B(edge_cnt[0]), .Y(n11) );
  OAI2B2X1M U68 ( .A1N(edge_cnt[1]), .A0(n11), .B0(N19), .B1(n11), .Y(n14) );
  NOR2BX1M U69 ( .AN(edge_cnt[0]), .B(N18), .Y(n12) );
  OAI2B2X1M U70 ( .A1N(N19), .A0(n12), .B0(edge_cnt[1]), .B1(n12), .Y(n13) );
  NAND3BX1M U71 ( .AN(N23), .B(n14), .C(n13), .Y(n18) );
  CLKXOR2X2M U72 ( .A(N22), .B(edge_cnt[4]), .Y(n17) );
  CLKXOR2X2M U73 ( .A(N20), .B(edge_cnt[2]), .Y(n16) );
  CLKXOR2X2M U74 ( .A(N21), .B(edge_cnt[3]), .Y(n15) );
endmodule


module UART_RX_TOP_DATA_WIDTH8 ( CLK, RST, PAR_TYP, PAR_EN, Prescale, RX_IN, 
        P_DATA, Data_valid, Parity_Error, Stop_Error );
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input CLK, RST, PAR_TYP, PAR_EN, RX_IN;
  output Data_valid, Parity_Error, Stop_Error;
  wire   strt_chk_en, sampled_bit, strt_glitch, stp_chk_en, stp_done,
         par_chk_en, par_done, deser_en, dat_samp_en, enable, High, n1, n2;
  wire   [4:0] edge_cnt;
  wire   [4:0] half_edge_cnt;
  wire   [3:0] bit_cnt;

  strt_check DUT_start ( .strt_chk_en(strt_chk_en), .sampled_bit(sampled_bit), 
        .strt_glitch(strt_glitch) );
  Stop_check DUT_stop ( .CLK(CLK), .RST(n1), .stp_chk_en(stp_chk_en), 
        .sampled_bit(sampled_bit), .done_flag(stp_done), .stp_err(Stop_Error)
         );
  Parity_Check_DATA_WIDTH8 DUT_parity ( .CLK(CLK), .RST(n1), .sampled_bit(
        sampled_bit), .par_chk_en(par_chk_en), .PAR_TYP(PAR_TYP), .done_flag(
        par_done), .P_DATA(P_DATA), .par_err(Parity_Error) );
  deserializer_DATA_WIDTH8 DUT_deserializer ( .CLK(CLK), .RST(n1), .deser_en(
        deser_en), .sampled_bit(sampled_bit), .P_DATA(P_DATA) );
  data_sampling DUT_sampling ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), 
        .dat_samp_en(dat_samp_en), .edge_cnt(edge_cnt), .prescale(Prescale), 
        .half_edge_cnt(half_edge_cnt), .sampled_bit(sampled_bit) );
  edge_bit_coounter DUT_counter ( .CLK(CLK), .RST(n1), .enable(enable), 
        .parr_en(PAR_EN), .prescale(Prescale), .edge_cnt(edge_cnt), .bit_cnt(
        bit_cnt), .High(High) );
  FSM DUT_FSM ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), .PAR_EN(PAR_EN), 
        .edge_cnt(edge_cnt), .bit_cnt(bit_cnt), .par_err(Parity_Error), 
        .strt_glitch(strt_glitch), .stp_err(Stop_Error), .max_edge(High), 
        .half_edge_cnt(half_edge_cnt), .prescale(Prescale), .counter_enable(
        enable), .dat_samp_en(dat_samp_en), .deser_en(deser_en), .par_chk_en(
        par_chk_en), .strt_chk_en(strt_chk_en), .stp_chk_en(stp_chk_en), 
        .data_valid(Data_valid), .stp_done_flag(stp_done), .par_done_flag(
        par_done) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module UART_TOP_DATA_WIDTH8 ( TX_CLK, RX_CLK, RST, PAR_TYP, PAR_EN, Prescale, 
        TX_IN_P, TX_IN_V, RX_IN_S, TX_OUT_S, TX_OUT_V, RX_OUT_P, RX_OUT_V, 
        Parity_Error, Stop_Error );
  input [5:0] Prescale;
  input [7:0] TX_IN_P;
  output [7:0] RX_OUT_P;
  input TX_CLK, RX_CLK, RST, PAR_TYP, PAR_EN, TX_IN_V, RX_IN_S;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, Parity_Error, Stop_Error;
  wire   n1, n2;

  UART_TX_TOP_DATA_WIDTH8 DUT_TX ( .P_Data(TX_IN_P), .DATA_VALID(TX_IN_V), 
        .PAR_EN(PAR_EN), .PAR_TYP(PAR_TYP), .CLK(TX_CLK), .RST(n1), .TX_OUT(
        TX_OUT_S), .busy(TX_OUT_V) );
  UART_RX_TOP_DATA_WIDTH8 DUT_RX ( .CLK(RX_CLK), .RST(n1), .PAR_TYP(PAR_TYP), 
        .PAR_EN(PAR_EN), .Prescale(Prescale), .RX_IN(RX_IN_S), .P_DATA(
        RX_OUT_P), .Data_valid(RX_OUT_V), .Parity_Error(Parity_Error), 
        .Stop_Error(Stop_Error) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module DATA_SYNC_BUS_WIDTH8_NUM_STAGES2 ( Unsync_bus, bus_enable, CLK, RST, 
        sync_bus, enable_pulse );
  input [7:0] Unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST;
  output enable_pulse;
  wire   pulse_reg, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10;
  wire   [1:0] sync;

  DFFRQX2M pulse_reg_reg ( .D(sync[1]), .CK(CLK), .RN(RST), .Q(pulse_reg) );
  DFFRQX2M \sync_reg[1]  ( .D(sync[0]), .CK(CLK), .RN(RST), .Q(sync[1]) );
  DFFRQX2M \sync_bus_reg[7]  ( .D(n9), .CK(CLK), .RN(RST), .Q(sync_bus[7]) );
  DFFRQX2M \sync_bus_reg[4]  ( .D(n6), .CK(CLK), .RN(RST), .Q(sync_bus[4]) );
  DFFRQX2M \sync_bus_reg[5]  ( .D(n7), .CK(CLK), .RN(RST), .Q(sync_bus[5]) );
  DFFRQX2M \sync_bus_reg[6]  ( .D(n8), .CK(CLK), .RN(RST), .Q(sync_bus[6]) );
  DFFRQX2M \sync_bus_reg[3]  ( .D(n5), .CK(CLK), .RN(RST), .Q(sync_bus[3]) );
  DFFRQX2M \sync_bus_reg[0]  ( .D(n2), .CK(CLK), .RN(RST), .Q(sync_bus[0]) );
  DFFRQX2M \sync_bus_reg[1]  ( .D(n3), .CK(CLK), .RN(RST), .Q(sync_bus[1]) );
  DFFRQX2M \sync_bus_reg[2]  ( .D(n4), .CK(CLK), .RN(RST), .Q(sync_bus[2]) );
  DFFRQX2M enable_pulse_reg ( .D(n10), .CK(CLK), .RN(RST), .Q(enable_pulse) );
  DFFRQX2M \sync_reg[0]  ( .D(bus_enable), .CK(CLK), .RN(RST), .Q(sync[0]) );
  INVX2M U3 ( .A(n1), .Y(n10) );
  NAND2BX2M U4 ( .AN(pulse_reg), .B(sync[1]), .Y(n1) );
  AO22X1M U5 ( .A0(Unsync_bus[0]), .A1(n10), .B0(sync_bus[0]), .B1(n1), .Y(n2)
         );
  AO22X1M U6 ( .A0(Unsync_bus[1]), .A1(n10), .B0(sync_bus[1]), .B1(n1), .Y(n3)
         );
  AO22X1M U7 ( .A0(Unsync_bus[2]), .A1(n10), .B0(sync_bus[2]), .B1(n1), .Y(n4)
         );
  AO22X1M U8 ( .A0(Unsync_bus[3]), .A1(n10), .B0(sync_bus[3]), .B1(n1), .Y(n5)
         );
  AO22X1M U9 ( .A0(Unsync_bus[4]), .A1(n10), .B0(sync_bus[4]), .B1(n1), .Y(n6)
         );
  AO22X1M U10 ( .A0(Unsync_bus[5]), .A1(n10), .B0(sync_bus[5]), .B1(n1), .Y(n7) );
  AO22X1M U11 ( .A0(Unsync_bus[6]), .A1(n10), .B0(sync_bus[6]), .B1(n1), .Y(n8) );
  AO22X1M U12 ( .A0(Unsync_bus[7]), .A1(n10), .B0(sync_bus[7]), .B1(n1), .Y(n9) );
endmodule


module SYS_CTRL ( CLK, RST, ALU_OUT, OUT_Valid, ALU_FUN, EN, CLK_EN, Address, 
        WrEn, RdEn, WrData, RdData, RdData_Valid, RX_P_DATA, RX_D_VLD, 
        clk_div_en, FIFO_FULL, TX_D_VLD, TX_P_DATA );
  input [15:0] ALU_OUT;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  input [7:0] RdData;
  input [7:0] RX_P_DATA;
  output [7:0] TX_P_DATA;
  input CLK, RST, OUT_Valid, RdData_Valid, RX_D_VLD, FIFO_FULL;
  output EN, CLK_EN, WrEn, RdEn, clk_div_en, TX_D_VLD;
  wire   FIFO_ALU_RD_REG, n12, n13, n14, n15, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n4, n5, n6, n7, n8, n9, n10, n11, n16, n17, n18, n19,
         n20, n21, n22, n74, n75, n76;
  wire   [3:0] current_state;
  wire   [3:0] next_state;

  DFFRQX2M FIFO_ALU_RD_REG_reg ( .D(n73), .CK(CLK), .RN(RST), .Q(
        FIFO_ALU_RD_REG) );
  DFFRX1M \Address_REG_reg[0]  ( .D(n72), .CK(CLK), .RN(RST), .QN(n15) );
  DFFRX1M \Address_REG_reg[2]  ( .D(n70), .CK(CLK), .RN(RST), .QN(n13) );
  DFFRX1M \Address_REG_reg[3]  ( .D(n69), .CK(CLK), .RN(RST), .QN(n12) );
  DFFRX1M \Address_REG_reg[1]  ( .D(n71), .CK(CLK), .RN(RST), .QN(n14) );
  DFFRQX2M \current_state_reg[3]  ( .D(next_state[3]), .CK(CLK), .RN(RST), .Q(
        current_state[3]) );
  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        current_state[2]) );
  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        current_state[1]) );
  DFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        current_state[0]) );
  INVX2M U3 ( .A(1'b0), .Y(clk_div_en) );
  NOR2X2M U5 ( .A(n41), .B(n29), .Y(ALU_FUN[3]) );
  NOR2X2M U6 ( .A(n29), .B(n50), .Y(ALU_FUN[2]) );
  OAI22X2M U7 ( .A0(n26), .A1(n50), .B0(n13), .B1(n68), .Y(Address[2]) );
  INVX2M U8 ( .A(WrEn), .Y(n10) );
  INVX2M U9 ( .A(FIFO_FULL), .Y(n7) );
  INVX2M U10 ( .A(n64), .Y(n4) );
  INVX2M U11 ( .A(n65), .Y(n5) );
  NOR2X2M U12 ( .A(n29), .B(n51), .Y(ALU_FUN[1]) );
  NOR2X2M U13 ( .A(n29), .B(n52), .Y(ALU_FUN[0]) );
  NAND3X2M U14 ( .A(n20), .B(n18), .C(n53), .Y(n26) );
  NOR2X2M U15 ( .A(n21), .B(n49), .Y(WrEn) );
  AND2X2M U16 ( .A(n30), .B(n35), .Y(n49) );
  OR2X2M U17 ( .A(n54), .B(n21), .Y(n68) );
  AND2X2M U18 ( .A(n54), .B(n45), .Y(n30) );
  NOR2X2M U19 ( .A(n26), .B(n21), .Y(RdEn) );
  NAND2X2M U20 ( .A(n47), .B(n20), .Y(n34) );
  NOR2X2M U21 ( .A(n49), .B(n41), .Y(WrData[3]) );
  NOR2X2M U22 ( .A(n49), .B(n50), .Y(WrData[2]) );
  NOR2X2M U23 ( .A(n49), .B(n51), .Y(WrData[1]) );
  NOR2X2M U24 ( .A(n74), .B(n10), .Y(WrData[4]) );
  NOR2X2M U25 ( .A(n22), .B(n10), .Y(WrData[7]) );
  NOR2X2M U26 ( .A(n49), .B(n52), .Y(WrData[0]) );
  OAI21BX1M U27 ( .A0(RdEn), .A1(n8), .B0N(EN), .Y(n73) );
  NAND3X2M U28 ( .A(n8), .B(n7), .C(n66), .Y(n64) );
  NAND2X2M U29 ( .A(n23), .B(n7), .Y(n65) );
  NAND3X2M U30 ( .A(n63), .B(n65), .C(n64), .Y(TX_D_VLD) );
  INVX2M U31 ( .A(n63), .Y(n6) );
  AO21XLM U32 ( .A0(n23), .A1(FIFO_FULL), .B0(n6), .Y(next_state[3]) );
  OAI31X1M U33 ( .A0(n33), .A1(n34), .A2(n21), .B0(n35), .Y(n24) );
  NAND3X2M U34 ( .A(n76), .B(n74), .C(n36), .Y(n33) );
  INVX2M U35 ( .A(n48), .Y(n16) );
  OAI22X4M U36 ( .A0(n26), .A1(n41), .B0(n12), .B1(n68), .Y(Address[3]) );
  OAI222X1M U37 ( .A0(n21), .A1(n45), .B0(n15), .B1(n68), .C0(n26), .C1(n52), 
        .Y(Address[0]) );
  NOR3X2M U38 ( .A(current_state[1]), .B(current_state[3]), .C(n18), .Y(n67)
         );
  NOR2X2M U39 ( .A(n19), .B(current_state[3]), .Y(n53) );
  NAND2X2M U40 ( .A(current_state[0]), .B(n67), .Y(n29) );
  NAND2X2M U41 ( .A(RX_D_VLD), .B(RX_P_DATA[3]), .Y(n41) );
  INVX2M U42 ( .A(RX_D_VLD), .Y(n21) );
  NAND2X2M U43 ( .A(RX_D_VLD), .B(RX_P_DATA[2]), .Y(n50) );
  NAND2X2M U44 ( .A(RX_P_DATA[1]), .B(RX_D_VLD), .Y(n51) );
  NAND2X2M U45 ( .A(RX_P_DATA[0]), .B(RX_D_VLD), .Y(n52) );
  INVX2M U46 ( .A(current_state[2]), .Y(n18) );
  NAND3X2M U47 ( .A(current_state[0]), .B(current_state[2]), .C(n53), .Y(n45)
         );
  NAND3X2M U48 ( .A(current_state[0]), .B(n18), .C(n53), .Y(n54) );
  INVX2M U49 ( .A(current_state[1]), .Y(n19) );
  NOR3X2M U50 ( .A(current_state[2]), .B(current_state[3]), .C(
        current_state[1]), .Y(n47) );
  NOR4X1M U51 ( .A(n9), .B(n18), .C(current_state[0]), .D(current_state[1]), 
        .Y(n23) );
  NOR2BX2M U52 ( .AN(n67), .B(current_state[0]), .Y(n66) );
  NOR2BX2M U53 ( .AN(RX_P_DATA[5]), .B(n10), .Y(WrData[5]) );
  NOR2BX2M U54 ( .AN(RX_P_DATA[6]), .B(n10), .Y(WrData[6]) );
  OAI211X2M U55 ( .A0(RX_D_VLD), .A1(n30), .B0(n31), .C0(n32), .Y(
        next_state[1]) );
  AOI2BB1X2M U56 ( .A0N(n26), .A1N(RdData_Valid), .B0(n24), .Y(n32) );
  AOI31X2M U57 ( .A0(RX_P_DATA[4]), .A1(RX_P_DATA[0]), .A2(n17), .B0(n16), .Y(
        n31) );
  OAI211X2M U58 ( .A0(n21), .A1(n35), .B0(n11), .C0(n37), .Y(next_state[0]) );
  AOI33X2M U59 ( .A0(n76), .A1(n74), .A2(n17), .B0(n38), .B1(n9), .B2(
        current_state[0]), .Y(n37) );
  OAI22X1M U60 ( .A0(current_state[1]), .A1(OUT_Valid), .B0(current_state[2]), 
        .B1(n39), .Y(n38) );
  NOR2X2M U61 ( .A(n21), .B(n19), .Y(n39) );
  INVX2M U62 ( .A(current_state[0]), .Y(n20) );
  OAI2BB1X2M U63 ( .A0N(ALU_OUT[8]), .A1N(n5), .B0(n62), .Y(TX_P_DATA[0]) );
  OAI2BB1X2M U64 ( .A0N(ALU_OUT[9]), .A1N(n5), .B0(n61), .Y(TX_P_DATA[1]) );
  AOI22X1M U65 ( .A0(RdData[1]), .A1(n4), .B0(ALU_OUT[1]), .B1(n6), .Y(n61) );
  OAI2BB1X2M U66 ( .A0N(ALU_OUT[10]), .A1N(n5), .B0(n60), .Y(TX_P_DATA[2]) );
  AOI22X1M U67 ( .A0(RdData[2]), .A1(n4), .B0(ALU_OUT[2]), .B1(n6), .Y(n60) );
  OAI2BB1X2M U68 ( .A0N(ALU_OUT[11]), .A1N(n5), .B0(n59), .Y(TX_P_DATA[3]) );
  AOI22X1M U69 ( .A0(RdData[3]), .A1(n4), .B0(ALU_OUT[3]), .B1(n6), .Y(n59) );
  OAI2BB1X2M U70 ( .A0N(ALU_OUT[12]), .A1N(n5), .B0(n58), .Y(TX_P_DATA[4]) );
  AOI22X1M U71 ( .A0(RdData[4]), .A1(n4), .B0(ALU_OUT[4]), .B1(n6), .Y(n58) );
  OAI2BB1X2M U72 ( .A0N(ALU_OUT[13]), .A1N(n5), .B0(n57), .Y(TX_P_DATA[5]) );
  AOI22X1M U73 ( .A0(RdData[5]), .A1(n4), .B0(ALU_OUT[5]), .B1(n6), .Y(n57) );
  OAI2BB1X2M U74 ( .A0N(ALU_OUT[14]), .A1N(n5), .B0(n56), .Y(TX_P_DATA[6]) );
  AOI22X1M U75 ( .A0(RdData[6]), .A1(n4), .B0(ALU_OUT[6]), .B1(n6), .Y(n56) );
  OAI2BB1X2M U76 ( .A0N(ALU_OUT[15]), .A1N(n5), .B0(n55), .Y(TX_P_DATA[7]) );
  AOI22X1M U77 ( .A0(RdData[7]), .A1(n4), .B0(ALU_OUT[7]), .B1(n6), .Y(n55) );
  NAND3X2M U78 ( .A(n66), .B(n7), .C(FIFO_ALU_RD_REG), .Y(n63) );
  NAND3X2M U79 ( .A(current_state[2]), .B(n20), .C(n53), .Y(n35) );
  INVX2M U80 ( .A(n43), .Y(n11) );
  OAI31X1M U81 ( .A0(n44), .A1(n76), .A2(n74), .B0(n45), .Y(n43) );
  NAND3BX2M U82 ( .AN(n34), .B(n36), .C(RX_D_VLD), .Y(n44) );
  INVX2M U83 ( .A(current_state[3]), .Y(n9) );
  NAND3BX2M U84 ( .AN(n24), .B(n11), .C(n25), .Y(next_state[2]) );
  AOI2B1X1M U85 ( .A1N(n26), .A0(RdData_Valid), .B0(n27), .Y(n25) );
  OAI31X1M U86 ( .A0(n18), .A1(current_state[1]), .A2(n28), .B0(n29), .Y(n27)
         );
  AOI22X1M U87 ( .A0(FIFO_ALU_RD_REG), .A1(n9), .B0(FIFO_FULL), .B1(n20), .Y(
        n28) );
  INVX2M U88 ( .A(n40), .Y(n17) );
  NAND4BX1M U89 ( .AN(n41), .B(RX_P_DATA[1]), .C(RX_P_DATA[5]), .D(n42), .Y(
        n40) );
  NOR4X1M U90 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[2]), .C(n22), .D(n34), .Y(n42)
         );
  OAI22X1M U91 ( .A0(n26), .A1(n51), .B0(n14), .B1(n68), .Y(Address[1]) );
  OAI22X1M U92 ( .A0(n76), .A1(n48), .B0(n16), .B1(n15), .Y(n72) );
  OAI22X1M U93 ( .A0(n75), .A1(n48), .B0(n16), .B1(n13), .Y(n70) );
  NAND3X2M U94 ( .A(n47), .B(current_state[0]), .C(RX_D_VLD), .Y(n48) );
  OAI2BB2X1M U95 ( .B0(n16), .B1(n14), .A0N(RX_P_DATA[1]), .A1N(n16), .Y(n71)
         );
  OAI2BB2X1M U96 ( .B0(n16), .B1(n12), .A0N(RX_P_DATA[3]), .A1N(n16), .Y(n69)
         );
  AND4X2M U97 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[3]), .C(RX_P_DATA[7]), .D(n46), 
        .Y(n36) );
  NOR3X2M U98 ( .A(n75), .B(RX_P_DATA[5]), .C(RX_P_DATA[1]), .Y(n46) );
  INVX2M U99 ( .A(RX_P_DATA[2]), .Y(n75) );
  INVX2M U100 ( .A(RX_P_DATA[0]), .Y(n76) );
  INVX2M U101 ( .A(RX_P_DATA[7]), .Y(n22) );
  INVX2M U102 ( .A(RX_P_DATA[4]), .Y(n74) );
  INVX2M U103 ( .A(FIFO_ALU_RD_REG), .Y(n8) );
  AOI22X1M U104 ( .A0(RdData[0]), .A1(n4), .B0(ALU_OUT[0]), .B1(n6), .Y(n62)
         );
  BUFX2M U105 ( .A(EN), .Y(CLK_EN) );
  NOR2X2M U106 ( .A(n29), .B(n21), .Y(EN) );
endmodule


module Register_File_WIDTH8 ( CLK, RST, WrEn, RdEn, WrData, Address, RdData, 
        RdData_Valid, REG0, REG1, REG2, REG3 );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input CLK, RST, WrEn, RdEn;
  output RdData_Valid;
  wire   N11, N12, N13, N14, \Register[15][7] , \Register[15][6] ,
         \Register[15][5] , \Register[15][4] , \Register[15][3] ,
         \Register[15][2] , \Register[15][1] , \Register[15][0] ,
         \Register[14][7] , \Register[14][6] , \Register[14][5] ,
         \Register[14][4] , \Register[14][3] , \Register[14][2] ,
         \Register[14][1] , \Register[14][0] , \Register[13][7] ,
         \Register[13][6] , \Register[13][5] , \Register[13][4] ,
         \Register[13][3] , \Register[13][2] , \Register[13][1] ,
         \Register[13][0] , \Register[12][7] , \Register[12][6] ,
         \Register[12][5] , \Register[12][4] , \Register[12][3] ,
         \Register[12][2] , \Register[12][1] , \Register[12][0] ,
         \Register[11][7] , \Register[11][6] , \Register[11][5] ,
         \Register[11][4] , \Register[11][3] , \Register[11][2] ,
         \Register[11][1] , \Register[11][0] , \Register[10][7] ,
         \Register[10][6] , \Register[10][5] , \Register[10][4] ,
         \Register[10][3] , \Register[10][2] , \Register[10][1] ,
         \Register[10][0] , \Register[9][7] , \Register[9][6] ,
         \Register[9][5] , \Register[9][4] , \Register[9][3] ,
         \Register[9][2] , \Register[9][1] , \Register[9][0] ,
         \Register[8][7] , \Register[8][6] , \Register[8][5] ,
         \Register[8][4] , \Register[8][3] , \Register[8][2] ,
         \Register[8][1] , \Register[8][0] , \Register[7][7] ,
         \Register[7][6] , \Register[7][5] , \Register[7][4] ,
         \Register[7][3] , \Register[7][2] , \Register[7][1] ,
         \Register[7][0] , \Register[6][7] , \Register[6][6] ,
         \Register[6][5] , \Register[6][4] , \Register[6][3] ,
         \Register[6][2] , \Register[6][1] , \Register[6][0] ,
         \Register[5][7] , \Register[5][6] , \Register[5][5] ,
         \Register[5][4] , \Register[5][3] , \Register[5][2] ,
         \Register[5][1] , \Register[5][0] , \Register[4][7] ,
         \Register[4][6] , \Register[4][5] , \Register[4][4] ,
         \Register[4][3] , \Register[4][2] , \Register[4][1] ,
         \Register[4][0] , N36, N37, N38, N39, N40, N41, N42, N43, n12, n13,
         n14, n15, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84,
         n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98,
         n99, n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124, n125, n126, n127, n128, n129, n130, n131, n132,
         n133, n134, n135, n136, n137, n138, n139, n140, n141, n142, n143,
         n144, n145, n146, n147, n148, n149, n150, n151, n152, n153, n154,
         n155, n156, n157, n158, n159, n160, n161, n162, n163, n164, n165,
         n166, n167, n168, n169, n170, n171, n172, n173, n174, n175, n1, n2,
         n3, n4, n5, n6, n7, n8, n9, n10, n11, n16, n176, n177, n178, n179,
         n180, n181, n182, n183, n184, n185, n186, n187, n188, n189, n190,
         n191, n192, n193, n194, n195, n196, n197, n198, n199, n200, n201,
         n202, n203, n204, n205, n206, n207, n208, n209, n210, n211, n212,
         n213, n214, n215, n216, n217, n218, n219, n220, n221, n222, n223,
         n224, n225, n226, n227, n228;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign N14 = Address[3];

  DFFRHQX8M \Register_reg[1][7]  ( .D(n63), .CK(CLK), .RN(n202), .Q(REG1[7])
         );
  DFFRQX2M RdData_Valid_reg ( .D(n224), .CK(CLK), .RN(n206), .Q(RdData_Valid)
         );
  DFFSQX2M \Register_reg[3][5]  ( .D(n77), .CK(CLK), .SN(n202), .Q(REG3[5]) );
  DFFRQX2M \RdData_reg[0]  ( .D(n40), .CK(CLK), .RN(n202), .Q(RdData[0]) );
  DFFRQX2M \Register_reg[13][7]  ( .D(n159), .CK(CLK), .RN(n210), .Q(
        \Register[13][7] ) );
  DFFRQX2M \Register_reg[13][6]  ( .D(n158), .CK(CLK), .RN(n210), .Q(
        \Register[13][6] ) );
  DFFRQX2M \Register_reg[13][5]  ( .D(n157), .CK(CLK), .RN(n209), .Q(
        \Register[13][5] ) );
  DFFRQX2M \Register_reg[13][4]  ( .D(n156), .CK(CLK), .RN(n209), .Q(
        \Register[13][4] ) );
  DFFRQX2M \Register_reg[13][3]  ( .D(n155), .CK(CLK), .RN(n209), .Q(
        \Register[13][3] ) );
  DFFRQX2M \Register_reg[13][2]  ( .D(n154), .CK(CLK), .RN(n209), .Q(
        \Register[13][2] ) );
  DFFRQX2M \Register_reg[13][1]  ( .D(n153), .CK(CLK), .RN(n209), .Q(
        \Register[13][1] ) );
  DFFRQX2M \Register_reg[13][0]  ( .D(n152), .CK(CLK), .RN(n209), .Q(
        \Register[13][0] ) );
  DFFRQX2M \Register_reg[9][7]  ( .D(n127), .CK(CLK), .RN(n207), .Q(
        \Register[9][7] ) );
  DFFRQX2M \Register_reg[9][6]  ( .D(n126), .CK(CLK), .RN(n207), .Q(
        \Register[9][6] ) );
  DFFRQX2M \Register_reg[9][5]  ( .D(n125), .CK(CLK), .RN(n207), .Q(
        \Register[9][5] ) );
  DFFRQX2M \Register_reg[9][4]  ( .D(n124), .CK(CLK), .RN(n207), .Q(
        \Register[9][4] ) );
  DFFRQX2M \Register_reg[9][3]  ( .D(n123), .CK(CLK), .RN(n207), .Q(
        \Register[9][3] ) );
  DFFRQX2M \Register_reg[9][2]  ( .D(n122), .CK(CLK), .RN(n207), .Q(
        \Register[9][2] ) );
  DFFRQX2M \Register_reg[9][1]  ( .D(n121), .CK(CLK), .RN(n207), .Q(
        \Register[9][1] ) );
  DFFRQX2M \Register_reg[9][0]  ( .D(n120), .CK(CLK), .RN(n207), .Q(
        \Register[9][0] ) );
  DFFRQX2M \Register_reg[5][7]  ( .D(n95), .CK(CLK), .RN(n205), .Q(
        \Register[5][7] ) );
  DFFRQX2M \Register_reg[5][6]  ( .D(n94), .CK(CLK), .RN(n205), .Q(
        \Register[5][6] ) );
  DFFRQX2M \Register_reg[5][5]  ( .D(n93), .CK(CLK), .RN(n205), .Q(
        \Register[5][5] ) );
  DFFRQX2M \Register_reg[5][4]  ( .D(n92), .CK(CLK), .RN(n205), .Q(
        \Register[5][4] ) );
  DFFRQX2M \Register_reg[5][3]  ( .D(n91), .CK(CLK), .RN(n205), .Q(
        \Register[5][3] ) );
  DFFRQX2M \Register_reg[5][2]  ( .D(n90), .CK(CLK), .RN(n205), .Q(
        \Register[5][2] ) );
  DFFRQX2M \Register_reg[5][1]  ( .D(n89), .CK(CLK), .RN(n205), .Q(
        \Register[5][1] ) );
  DFFRQX2M \Register_reg[5][0]  ( .D(n88), .CK(CLK), .RN(n205), .Q(
        \Register[5][0] ) );
  DFFRQX2M \Register_reg[15][7]  ( .D(n175), .CK(CLK), .RN(n202), .Q(
        \Register[15][7] ) );
  DFFRQX2M \Register_reg[15][6]  ( .D(n174), .CK(CLK), .RN(n211), .Q(
        \Register[15][6] ) );
  DFFRQX2M \Register_reg[15][5]  ( .D(n173), .CK(CLK), .RN(n211), .Q(
        \Register[15][5] ) );
  DFFRQX2M \Register_reg[15][4]  ( .D(n172), .CK(CLK), .RN(n210), .Q(
        \Register[15][4] ) );
  DFFRQX2M \Register_reg[15][3]  ( .D(n171), .CK(CLK), .RN(n210), .Q(
        \Register[15][3] ) );
  DFFRQX2M \Register_reg[15][2]  ( .D(n170), .CK(CLK), .RN(n210), .Q(
        \Register[15][2] ) );
  DFFRQX2M \Register_reg[15][1]  ( .D(n169), .CK(CLK), .RN(n210), .Q(
        \Register[15][1] ) );
  DFFRQX2M \Register_reg[15][0]  ( .D(n168), .CK(CLK), .RN(n210), .Q(
        \Register[15][0] ) );
  DFFRQX2M \Register_reg[11][7]  ( .D(n143), .CK(CLK), .RN(n209), .Q(
        \Register[11][7] ) );
  DFFRQX2M \Register_reg[11][6]  ( .D(n142), .CK(CLK), .RN(n208), .Q(
        \Register[11][6] ) );
  DFFRQX2M \Register_reg[11][5]  ( .D(n141), .CK(CLK), .RN(n208), .Q(
        \Register[11][5] ) );
  DFFRQX2M \Register_reg[11][4]  ( .D(n140), .CK(CLK), .RN(n208), .Q(
        \Register[11][4] ) );
  DFFRQX2M \Register_reg[11][3]  ( .D(n139), .CK(CLK), .RN(n208), .Q(
        \Register[11][3] ) );
  DFFRQX2M \Register_reg[11][2]  ( .D(n138), .CK(CLK), .RN(n208), .Q(
        \Register[11][2] ) );
  DFFRQX2M \Register_reg[11][1]  ( .D(n137), .CK(CLK), .RN(n208), .Q(
        \Register[11][1] ) );
  DFFRQX2M \Register_reg[11][0]  ( .D(n136), .CK(CLK), .RN(n208), .Q(
        \Register[11][0] ) );
  DFFRQX2M \Register_reg[7][7]  ( .D(n111), .CK(CLK), .RN(n206), .Q(
        \Register[7][7] ) );
  DFFRQX2M \Register_reg[7][6]  ( .D(n110), .CK(CLK), .RN(n206), .Q(
        \Register[7][6] ) );
  DFFRQX2M \Register_reg[7][5]  ( .D(n109), .CK(CLK), .RN(n206), .Q(
        \Register[7][5] ) );
  DFFRQX2M \Register_reg[7][4]  ( .D(n108), .CK(CLK), .RN(n206), .Q(
        \Register[7][4] ) );
  DFFRQX2M \Register_reg[7][3]  ( .D(n107), .CK(CLK), .RN(n206), .Q(
        \Register[7][3] ) );
  DFFRQX2M \Register_reg[7][2]  ( .D(n106), .CK(CLK), .RN(n206), .Q(
        \Register[7][2] ) );
  DFFRQX2M \Register_reg[7][1]  ( .D(n105), .CK(CLK), .RN(n206), .Q(
        \Register[7][1] ) );
  DFFRQX2M \Register_reg[7][0]  ( .D(n104), .CK(CLK), .RN(n206), .Q(
        \Register[7][0] ) );
  DFFRQX2M \Register_reg[14][7]  ( .D(n167), .CK(CLK), .RN(n210), .Q(
        \Register[14][7] ) );
  DFFRQX2M \Register_reg[14][6]  ( .D(n166), .CK(CLK), .RN(n210), .Q(
        \Register[14][6] ) );
  DFFRQX2M \Register_reg[14][5]  ( .D(n165), .CK(CLK), .RN(n210), .Q(
        \Register[14][5] ) );
  DFFRQX2M \Register_reg[14][4]  ( .D(n164), .CK(CLK), .RN(n210), .Q(
        \Register[14][4] ) );
  DFFRQX2M \Register_reg[14][3]  ( .D(n163), .CK(CLK), .RN(n210), .Q(
        \Register[14][3] ) );
  DFFRQX2M \Register_reg[14][2]  ( .D(n162), .CK(CLK), .RN(n210), .Q(
        \Register[14][2] ) );
  DFFRQX2M \Register_reg[14][1]  ( .D(n161), .CK(CLK), .RN(n210), .Q(
        \Register[14][1] ) );
  DFFRQX2M \Register_reg[14][0]  ( .D(n160), .CK(CLK), .RN(n210), .Q(
        \Register[14][0] ) );
  DFFRQX2M \Register_reg[10][7]  ( .D(n135), .CK(CLK), .RN(n208), .Q(
        \Register[10][7] ) );
  DFFRQX2M \Register_reg[10][6]  ( .D(n134), .CK(CLK), .RN(n208), .Q(
        \Register[10][6] ) );
  DFFRQX2M \Register_reg[10][5]  ( .D(n133), .CK(CLK), .RN(n208), .Q(
        \Register[10][5] ) );
  DFFRQX2M \Register_reg[10][4]  ( .D(n132), .CK(CLK), .RN(n208), .Q(
        \Register[10][4] ) );
  DFFRQX2M \Register_reg[10][3]  ( .D(n131), .CK(CLK), .RN(n208), .Q(
        \Register[10][3] ) );
  DFFRQX2M \Register_reg[10][2]  ( .D(n130), .CK(CLK), .RN(n208), .Q(
        \Register[10][2] ) );
  DFFRQX2M \Register_reg[10][1]  ( .D(n129), .CK(CLK), .RN(n208), .Q(
        \Register[10][1] ) );
  DFFRQX2M \Register_reg[10][0]  ( .D(n128), .CK(CLK), .RN(n208), .Q(
        \Register[10][0] ) );
  DFFRQX2M \Register_reg[6][7]  ( .D(n103), .CK(CLK), .RN(n206), .Q(
        \Register[6][7] ) );
  DFFRQX2M \Register_reg[6][6]  ( .D(n102), .CK(CLK), .RN(n206), .Q(
        \Register[6][6] ) );
  DFFRQX2M \Register_reg[6][5]  ( .D(n101), .CK(CLK), .RN(n206), .Q(
        \Register[6][5] ) );
  DFFRQX2M \Register_reg[6][4]  ( .D(n100), .CK(CLK), .RN(n206), .Q(
        \Register[6][4] ) );
  DFFRQX2M \Register_reg[6][3]  ( .D(n99), .CK(CLK), .RN(n206), .Q(
        \Register[6][3] ) );
  DFFRQX2M \Register_reg[6][2]  ( .D(n98), .CK(CLK), .RN(n205), .Q(
        \Register[6][2] ) );
  DFFRQX2M \Register_reg[6][1]  ( .D(n97), .CK(CLK), .RN(n205), .Q(
        \Register[6][1] ) );
  DFFRQX2M \Register_reg[6][0]  ( .D(n96), .CK(CLK), .RN(n205), .Q(
        \Register[6][0] ) );
  DFFRQX2M \Register_reg[12][7]  ( .D(n151), .CK(CLK), .RN(n209), .Q(
        \Register[12][7] ) );
  DFFRQX2M \Register_reg[12][6]  ( .D(n150), .CK(CLK), .RN(n209), .Q(
        \Register[12][6] ) );
  DFFRQX2M \Register_reg[12][5]  ( .D(n149), .CK(CLK), .RN(n209), .Q(
        \Register[12][5] ) );
  DFFRQX2M \Register_reg[12][4]  ( .D(n148), .CK(CLK), .RN(n209), .Q(
        \Register[12][4] ) );
  DFFRQX2M \Register_reg[12][3]  ( .D(n147), .CK(CLK), .RN(n209), .Q(
        \Register[12][3] ) );
  DFFRQX2M \Register_reg[12][2]  ( .D(n146), .CK(CLK), .RN(n209), .Q(
        \Register[12][2] ) );
  DFFRQX2M \Register_reg[12][1]  ( .D(n145), .CK(CLK), .RN(n209), .Q(
        \Register[12][1] ) );
  DFFRQX2M \Register_reg[12][0]  ( .D(n144), .CK(CLK), .RN(n209), .Q(
        \Register[12][0] ) );
  DFFRQX2M \Register_reg[8][7]  ( .D(n119), .CK(CLK), .RN(n207), .Q(
        \Register[8][7] ) );
  DFFRQX2M \Register_reg[8][6]  ( .D(n118), .CK(CLK), .RN(n207), .Q(
        \Register[8][6] ) );
  DFFRQX2M \Register_reg[8][5]  ( .D(n117), .CK(CLK), .RN(n207), .Q(
        \Register[8][5] ) );
  DFFRQX2M \Register_reg[8][4]  ( .D(n116), .CK(CLK), .RN(n207), .Q(
        \Register[8][4] ) );
  DFFRQX2M \Register_reg[8][3]  ( .D(n115), .CK(CLK), .RN(n207), .Q(
        \Register[8][3] ) );
  DFFRQX2M \Register_reg[8][2]  ( .D(n114), .CK(CLK), .RN(n207), .Q(
        \Register[8][2] ) );
  DFFRQX2M \Register_reg[8][1]  ( .D(n113), .CK(CLK), .RN(n207), .Q(
        \Register[8][1] ) );
  DFFRQX2M \Register_reg[8][0]  ( .D(n112), .CK(CLK), .RN(n206), .Q(
        \Register[8][0] ) );
  DFFRQX2M \Register_reg[4][7]  ( .D(n87), .CK(CLK), .RN(n205), .Q(
        \Register[4][7] ) );
  DFFRQX2M \Register_reg[4][6]  ( .D(n86), .CK(CLK), .RN(n205), .Q(
        \Register[4][6] ) );
  DFFRQX2M \Register_reg[4][5]  ( .D(n85), .CK(CLK), .RN(n205), .Q(
        \Register[4][5] ) );
  DFFRQX2M \Register_reg[4][4]  ( .D(n84), .CK(CLK), .RN(n205), .Q(
        \Register[4][4] ) );
  DFFRQX2M \Register_reg[4][3]  ( .D(n83), .CK(CLK), .RN(n204), .Q(
        \Register[4][3] ) );
  DFFRQX2M \Register_reg[4][2]  ( .D(n82), .CK(CLK), .RN(n204), .Q(
        \Register[4][2] ) );
  DFFRQX2M \Register_reg[4][1]  ( .D(n81), .CK(CLK), .RN(n204), .Q(
        \Register[4][1] ) );
  DFFRQX2M \Register_reg[4][0]  ( .D(n80), .CK(CLK), .RN(n204), .Q(
        \Register[4][0] ) );
  DFFRQX2M \RdData_reg[7]  ( .D(n47), .CK(CLK), .RN(n202), .Q(RdData[7]) );
  DFFRQX2M \RdData_reg[6]  ( .D(n46), .CK(CLK), .RN(n202), .Q(RdData[6]) );
  DFFRQX2M \RdData_reg[5]  ( .D(n45), .CK(CLK), .RN(n202), .Q(RdData[5]) );
  DFFRQX2M \RdData_reg[4]  ( .D(n44), .CK(CLK), .RN(n202), .Q(RdData[4]) );
  DFFRQX2M \RdData_reg[3]  ( .D(n43), .CK(CLK), .RN(n204), .Q(RdData[3]) );
  DFFRQX2M \RdData_reg[2]  ( .D(n42), .CK(CLK), .RN(n202), .Q(RdData[2]) );
  DFFRQX2M \RdData_reg[1]  ( .D(n41), .CK(CLK), .RN(n202), .Q(RdData[1]) );
  DFFRQX2M \Register_reg[3][7]  ( .D(n79), .CK(CLK), .RN(n204), .Q(REG3[7]) );
  DFFRQX2M \Register_reg[3][6]  ( .D(n78), .CK(CLK), .RN(n204), .Q(REG3[6]) );
  DFFRQX2M \Register_reg[3][4]  ( .D(n76), .CK(CLK), .RN(n204), .Q(REG3[4]) );
  DFFRQX2M \Register_reg[3][3]  ( .D(n75), .CK(CLK), .RN(n204), .Q(REG3[3]) );
  DFFRQX2M \Register_reg[3][2]  ( .D(n74), .CK(CLK), .RN(n204), .Q(REG3[2]) );
  DFFRQX2M \Register_reg[3][1]  ( .D(n73), .CK(CLK), .RN(n204), .Q(REG3[1]) );
  DFFRQX2M \Register_reg[2][1]  ( .D(n65), .CK(CLK), .RN(n203), .Q(REG2[1]) );
  DFFRQX2M \Register_reg[3][0]  ( .D(n72), .CK(CLK), .RN(n204), .Q(REG3[0]) );
  DFFSQX2M \Register_reg[2][0]  ( .D(n64), .CK(CLK), .SN(n202), .Q(REG2[0]) );
  DFFSQX2M \Register_reg[2][7]  ( .D(n71), .CK(CLK), .SN(n202), .Q(REG2[7]) );
  DFFRQX2M \Register_reg[2][6]  ( .D(n70), .CK(CLK), .RN(n204), .Q(REG2[6]) );
  DFFRQX2M \Register_reg[2][5]  ( .D(n69), .CK(CLK), .RN(n204), .Q(REG2[5]) );
  DFFRQX2M \Register_reg[2][3]  ( .D(n67), .CK(CLK), .RN(n203), .Q(REG2[3]) );
  DFFRQX2M \Register_reg[2][2]  ( .D(n66), .CK(CLK), .RN(n203), .Q(REG2[2]) );
  DFFRQX2M \Register_reg[2][4]  ( .D(n68), .CK(CLK), .RN(n204), .Q(REG2[4]) );
  DFFRQX2M \Register_reg[0][2]  ( .D(n50), .CK(CLK), .RN(n203), .Q(REG0[2]) );
  DFFRQX2M \Register_reg[0][1]  ( .D(n49), .CK(CLK), .RN(n203), .Q(REG0[1]) );
  DFFRQX2M \Register_reg[0][0]  ( .D(n48), .CK(CLK), .RN(n202), .Q(REG0[0]) );
  DFFRQX2M \Register_reg[0][3]  ( .D(n51), .CK(CLK), .RN(n203), .Q(REG0[3]) );
  DFFRQX2M \Register_reg[0][4]  ( .D(n52), .CK(CLK), .RN(n203), .Q(REG0[4]) );
  DFFRHQX4M \Register_reg[1][0]  ( .D(n56), .CK(CLK), .RN(n202), .Q(REG1[0])
         );
  DFFRHQX2M \Register_reg[0][6]  ( .D(n54), .CK(CLK), .RN(n203), .Q(REG0[6])
         );
  DFFRQX1M \Register_reg[0][5]  ( .D(n53), .CK(CLK), .RN(RST), .Q(REG0[5]) );
  DFFRHQX1M \Register_reg[0][7]  ( .D(n55), .CK(CLK), .RN(RST), .Q(REG0[7]) );
  DFFRHQX2M \Register_reg[1][5]  ( .D(n61), .CK(CLK), .RN(n203), .Q(REG1[5])
         );
  DFFRHQX2M \Register_reg[1][4]  ( .D(n60), .CK(CLK), .RN(n203), .Q(REG1[4])
         );
  DFFRHQX2M \Register_reg[1][1]  ( .D(n57), .CK(CLK), .RN(n203), .Q(REG1[1])
         );
  DFFRHQX2M \Register_reg[1][6]  ( .D(n62), .CK(CLK), .RN(n202), .Q(REG1[6])
         );
  DFFRHQX1M \Register_reg[1][2]  ( .D(n58), .CK(CLK), .RN(n203), .Q(REG1[2])
         );
  DFFRHQX2M \Register_reg[1][3]  ( .D(n59), .CK(CLK), .RN(n203), .Q(REG1[3])
         );
  NOR2X2M U3 ( .A(n219), .B(n218), .Y(n1) );
  NOR2BX2M U4 ( .AN(n38), .B(n200), .Y(n32) );
  NOR2BX2M U5 ( .AN(n26), .B(n200), .Y(n17) );
  NOR2BX2M U6 ( .AN(N13), .B(N12), .Y(n22) );
  NOR2BX2M U7 ( .AN(N13), .B(n201), .Y(n25) );
  NOR2X2M U8 ( .A(n201), .B(N13), .Y(n19) );
  MX2XLM U9 ( .A(REG0[5]), .B(WrData[5]), .S0(n217), .Y(n53) );
  MX2XLM U10 ( .A(REG0[6]), .B(WrData[6]), .S0(n217), .Y(n54) );
  INVX2M U11 ( .A(n200), .Y(n198) );
  INVX2M U12 ( .A(n13), .Y(n217) );
  NAND2BX2M U13 ( .AN(n219), .B(n15), .Y(n13) );
  INVX2M U14 ( .A(n12), .Y(n224) );
  INVX2M U15 ( .A(n201), .Y(n197) );
  NOR2BX2M U16 ( .AN(n38), .B(n199), .Y(n30) );
  NOR2BX2M U17 ( .AN(n26), .B(n199), .Y(n15) );
  NAND2X2M U18 ( .A(n30), .B(n19), .Y(n33) );
  NAND2X2M U19 ( .A(n32), .B(n19), .Y(n34) );
  NAND2X2M U20 ( .A(n30), .B(n14), .Y(n29) );
  NAND2X2M U21 ( .A(n32), .B(n14), .Y(n31) );
  NAND2X2M U22 ( .A(n30), .B(n22), .Y(n35) );
  NAND2X2M U23 ( .A(n32), .B(n22), .Y(n36) );
  NAND2X2M U24 ( .A(n30), .B(n25), .Y(n37) );
  NAND2X2M U25 ( .A(n32), .B(n25), .Y(n39) );
  NOR2BX2M U26 ( .AN(WrEn), .B(RdEn), .Y(n28) );
  INVX2M U27 ( .A(n17), .Y(n218) );
  NAND2X2M U28 ( .A(n19), .B(n15), .Y(n18) );
  NAND2X2M U29 ( .A(n19), .B(n17), .Y(n20) );
  NAND2X2M U30 ( .A(n22), .B(n15), .Y(n21) );
  NAND2X2M U31 ( .A(n22), .B(n17), .Y(n23) );
  NAND2X2M U32 ( .A(n25), .B(n15), .Y(n24) );
  NAND2X2M U33 ( .A(n25), .B(n17), .Y(n27) );
  INVX2M U34 ( .A(WrData[0]), .Y(n220) );
  INVX2M U35 ( .A(WrData[1]), .Y(n221) );
  INVX2M U36 ( .A(WrData[2]), .Y(n222) );
  INVX2M U37 ( .A(WrData[3]), .Y(n223) );
  INVX2M U38 ( .A(WrData[4]), .Y(n228) );
  INVX2M U39 ( .A(WrData[7]), .Y(n225) );
  NAND2BX2M U40 ( .AN(WrEn), .B(RdEn), .Y(n12) );
  INVX2M U41 ( .A(n14), .Y(n219) );
  BUFX2M U42 ( .A(n216), .Y(n202) );
  BUFX2M U43 ( .A(n216), .Y(n203) );
  BUFX2M U44 ( .A(n215), .Y(n204) );
  BUFX2M U45 ( .A(n215), .Y(n205) );
  BUFX2M U46 ( .A(n214), .Y(n206) );
  BUFX2M U47 ( .A(n214), .Y(n207) );
  BUFX2M U48 ( .A(n213), .Y(n208) );
  BUFX2M U49 ( .A(n213), .Y(n209) );
  BUFX2M U50 ( .A(n212), .Y(n210) );
  BUFX2M U51 ( .A(n212), .Y(n211) );
  NOR2BX2M U52 ( .AN(n28), .B(N14), .Y(n26) );
  AND2X2M U53 ( .A(N14), .B(n28), .Y(n38) );
  INVX2M U54 ( .A(n200), .Y(n199) );
  NOR2X2M U55 ( .A(N12), .B(N13), .Y(n14) );
  INVX2M U56 ( .A(WrData[5]), .Y(n227) );
  INVX2M U57 ( .A(WrData[6]), .Y(n226) );
  BUFX2M U58 ( .A(RST), .Y(n215) );
  BUFX2M U59 ( .A(RST), .Y(n214) );
  BUFX2M U60 ( .A(RST), .Y(n213) );
  BUFX2M U61 ( .A(RST), .Y(n212) );
  BUFX2M U62 ( .A(RST), .Y(n216) );
  INVX2M U63 ( .A(N11), .Y(n200) );
  OAI2BB2X1M U64 ( .B0(n220), .B1(n29), .A0N(\Register[8][0] ), .A1N(n29), .Y(
        n112) );
  OAI2BB2X1M U65 ( .B0(n221), .B1(n29), .A0N(\Register[8][1] ), .A1N(n29), .Y(
        n113) );
  OAI2BB2X1M U66 ( .B0(n222), .B1(n29), .A0N(\Register[8][2] ), .A1N(n29), .Y(
        n114) );
  OAI2BB2X1M U67 ( .B0(n223), .B1(n29), .A0N(\Register[8][3] ), .A1N(n29), .Y(
        n115) );
  OAI2BB2X1M U68 ( .B0(n228), .B1(n29), .A0N(\Register[8][4] ), .A1N(n29), .Y(
        n116) );
  OAI2BB2X1M U69 ( .B0(n227), .B1(n29), .A0N(\Register[8][5] ), .A1N(n29), .Y(
        n117) );
  OAI2BB2X1M U70 ( .B0(n226), .B1(n29), .A0N(\Register[8][6] ), .A1N(n29), .Y(
        n118) );
  OAI2BB2X1M U71 ( .B0(n225), .B1(n29), .A0N(\Register[8][7] ), .A1N(n29), .Y(
        n119) );
  OAI2BB2X1M U72 ( .B0(n220), .B1(n31), .A0N(\Register[9][0] ), .A1N(n31), .Y(
        n120) );
  OAI2BB2X1M U73 ( .B0(n221), .B1(n31), .A0N(\Register[9][1] ), .A1N(n31), .Y(
        n121) );
  OAI2BB2X1M U74 ( .B0(n222), .B1(n31), .A0N(\Register[9][2] ), .A1N(n31), .Y(
        n122) );
  OAI2BB2X1M U75 ( .B0(n223), .B1(n31), .A0N(\Register[9][3] ), .A1N(n31), .Y(
        n123) );
  OAI2BB2X1M U76 ( .B0(n228), .B1(n31), .A0N(\Register[9][4] ), .A1N(n31), .Y(
        n124) );
  OAI2BB2X1M U77 ( .B0(n227), .B1(n31), .A0N(\Register[9][5] ), .A1N(n31), .Y(
        n125) );
  OAI2BB2X1M U78 ( .B0(n226), .B1(n31), .A0N(\Register[9][6] ), .A1N(n31), .Y(
        n126) );
  OAI2BB2X1M U79 ( .B0(n225), .B1(n31), .A0N(\Register[9][7] ), .A1N(n31), .Y(
        n127) );
  OAI2BB2X1M U80 ( .B0(n220), .B1(n33), .A0N(\Register[10][0] ), .A1N(n33), 
        .Y(n128) );
  OAI2BB2X1M U81 ( .B0(n221), .B1(n33), .A0N(\Register[10][1] ), .A1N(n33), 
        .Y(n129) );
  OAI2BB2X1M U82 ( .B0(n222), .B1(n33), .A0N(\Register[10][2] ), .A1N(n33), 
        .Y(n130) );
  OAI2BB2X1M U83 ( .B0(n223), .B1(n33), .A0N(\Register[10][3] ), .A1N(n33), 
        .Y(n131) );
  OAI2BB2X1M U84 ( .B0(n228), .B1(n33), .A0N(\Register[10][4] ), .A1N(n33), 
        .Y(n132) );
  OAI2BB2X1M U85 ( .B0(n227), .B1(n33), .A0N(\Register[10][5] ), .A1N(n33), 
        .Y(n133) );
  OAI2BB2X1M U86 ( .B0(n226), .B1(n33), .A0N(\Register[10][6] ), .A1N(n33), 
        .Y(n134) );
  OAI2BB2X1M U87 ( .B0(n225), .B1(n33), .A0N(\Register[10][7] ), .A1N(n33), 
        .Y(n135) );
  OAI2BB2X1M U88 ( .B0(n220), .B1(n34), .A0N(\Register[11][0] ), .A1N(n34), 
        .Y(n136) );
  OAI2BB2X1M U89 ( .B0(n221), .B1(n34), .A0N(\Register[11][1] ), .A1N(n34), 
        .Y(n137) );
  OAI2BB2X1M U90 ( .B0(n222), .B1(n34), .A0N(\Register[11][2] ), .A1N(n34), 
        .Y(n138) );
  OAI2BB2X1M U91 ( .B0(n223), .B1(n34), .A0N(\Register[11][3] ), .A1N(n34), 
        .Y(n139) );
  OAI2BB2X1M U92 ( .B0(n228), .B1(n34), .A0N(\Register[11][4] ), .A1N(n34), 
        .Y(n140) );
  OAI2BB2X1M U93 ( .B0(n227), .B1(n34), .A0N(\Register[11][5] ), .A1N(n34), 
        .Y(n141) );
  OAI2BB2X1M U94 ( .B0(n226), .B1(n34), .A0N(\Register[11][6] ), .A1N(n34), 
        .Y(n142) );
  OAI2BB2X1M U95 ( .B0(n225), .B1(n34), .A0N(\Register[11][7] ), .A1N(n34), 
        .Y(n143) );
  OAI2BB2X1M U96 ( .B0(n220), .B1(n35), .A0N(\Register[12][0] ), .A1N(n35), 
        .Y(n144) );
  OAI2BB2X1M U97 ( .B0(n221), .B1(n35), .A0N(\Register[12][1] ), .A1N(n35), 
        .Y(n145) );
  OAI2BB2X1M U98 ( .B0(n222), .B1(n35), .A0N(\Register[12][2] ), .A1N(n35), 
        .Y(n146) );
  OAI2BB2X1M U99 ( .B0(n223), .B1(n35), .A0N(\Register[12][3] ), .A1N(n35), 
        .Y(n147) );
  OAI2BB2X1M U100 ( .B0(n228), .B1(n35), .A0N(\Register[12][4] ), .A1N(n35), 
        .Y(n148) );
  OAI2BB2X1M U101 ( .B0(n227), .B1(n35), .A0N(\Register[12][5] ), .A1N(n35), 
        .Y(n149) );
  OAI2BB2X1M U102 ( .B0(n226), .B1(n35), .A0N(\Register[12][6] ), .A1N(n35), 
        .Y(n150) );
  OAI2BB2X1M U103 ( .B0(n225), .B1(n35), .A0N(\Register[12][7] ), .A1N(n35), 
        .Y(n151) );
  OAI2BB2X1M U104 ( .B0(n220), .B1(n36), .A0N(\Register[13][0] ), .A1N(n36), 
        .Y(n152) );
  OAI2BB2X1M U105 ( .B0(n221), .B1(n36), .A0N(\Register[13][1] ), .A1N(n36), 
        .Y(n153) );
  OAI2BB2X1M U106 ( .B0(n222), .B1(n36), .A0N(\Register[13][2] ), .A1N(n36), 
        .Y(n154) );
  OAI2BB2X1M U107 ( .B0(n223), .B1(n36), .A0N(\Register[13][3] ), .A1N(n36), 
        .Y(n155) );
  OAI2BB2X1M U108 ( .B0(n228), .B1(n36), .A0N(\Register[13][4] ), .A1N(n36), 
        .Y(n156) );
  OAI2BB2X1M U109 ( .B0(n227), .B1(n36), .A0N(\Register[13][5] ), .A1N(n36), 
        .Y(n157) );
  OAI2BB2X1M U110 ( .B0(n226), .B1(n36), .A0N(\Register[13][6] ), .A1N(n36), 
        .Y(n158) );
  OAI2BB2X1M U111 ( .B0(n225), .B1(n36), .A0N(\Register[13][7] ), .A1N(n36), 
        .Y(n159) );
  OAI2BB2X1M U112 ( .B0(n220), .B1(n37), .A0N(\Register[14][0] ), .A1N(n37), 
        .Y(n160) );
  OAI2BB2X1M U113 ( .B0(n221), .B1(n37), .A0N(\Register[14][1] ), .A1N(n37), 
        .Y(n161) );
  OAI2BB2X1M U114 ( .B0(n222), .B1(n37), .A0N(\Register[14][2] ), .A1N(n37), 
        .Y(n162) );
  OAI2BB2X1M U115 ( .B0(n223), .B1(n37), .A0N(\Register[14][3] ), .A1N(n37), 
        .Y(n163) );
  OAI2BB2X1M U116 ( .B0(n228), .B1(n37), .A0N(\Register[14][4] ), .A1N(n37), 
        .Y(n164) );
  OAI2BB2X1M U117 ( .B0(n227), .B1(n37), .A0N(\Register[14][5] ), .A1N(n37), 
        .Y(n165) );
  OAI2BB2X1M U118 ( .B0(n226), .B1(n37), .A0N(\Register[14][6] ), .A1N(n37), 
        .Y(n166) );
  OAI2BB2X1M U119 ( .B0(n225), .B1(n37), .A0N(\Register[14][7] ), .A1N(n37), 
        .Y(n167) );
  OAI2BB2X1M U120 ( .B0(n220), .B1(n39), .A0N(\Register[15][0] ), .A1N(n39), 
        .Y(n168) );
  OAI2BB2X1M U121 ( .B0(n221), .B1(n39), .A0N(\Register[15][1] ), .A1N(n39), 
        .Y(n169) );
  OAI2BB2X1M U122 ( .B0(n222), .B1(n39), .A0N(\Register[15][2] ), .A1N(n39), 
        .Y(n170) );
  OAI2BB2X1M U123 ( .B0(n223), .B1(n39), .A0N(\Register[15][3] ), .A1N(n39), 
        .Y(n171) );
  OAI2BB2X1M U124 ( .B0(n228), .B1(n39), .A0N(\Register[15][4] ), .A1N(n39), 
        .Y(n172) );
  OAI2BB2X1M U125 ( .B0(n227), .B1(n39), .A0N(\Register[15][5] ), .A1N(n39), 
        .Y(n173) );
  OAI2BB2X1M U126 ( .B0(n226), .B1(n39), .A0N(\Register[15][6] ), .A1N(n39), 
        .Y(n174) );
  OAI2BB2X1M U127 ( .B0(n225), .B1(n39), .A0N(\Register[15][7] ), .A1N(n39), 
        .Y(n175) );
  AO22X1M U128 ( .A0(N43), .A1(n224), .B0(RdData[0]), .B1(n12), .Y(n40) );
  MX4X1M U129 ( .A(n5), .B(n3), .C(n4), .D(n2), .S0(N14), .S1(N13), .Y(N43) );
  MX4X1M U130 ( .A(\Register[8][0] ), .B(\Register[9][0] ), .C(
        \Register[10][0] ), .D(\Register[11][0] ), .S0(N11), .S1(N12), .Y(n3)
         );
  MX4X1M U131 ( .A(\Register[4][0] ), .B(\Register[5][0] ), .C(
        \Register[6][0] ), .D(\Register[7][0] ), .S0(N11), .S1(N12), .Y(n4) );
  AO22X1M U132 ( .A0(N42), .A1(n224), .B0(RdData[1]), .B1(n12), .Y(n41) );
  MX4X1M U133 ( .A(n9), .B(n7), .C(n8), .D(n6), .S0(N14), .S1(N13), .Y(N42) );
  MX4X1M U134 ( .A(\Register[8][1] ), .B(\Register[9][1] ), .C(
        \Register[10][1] ), .D(\Register[11][1] ), .S0(N11), .S1(N12), .Y(n7)
         );
  MX4X1M U135 ( .A(\Register[12][1] ), .B(\Register[13][1] ), .C(
        \Register[14][1] ), .D(\Register[15][1] ), .S0(n199), .S1(N12), .Y(n6)
         );
  AO22X1M U136 ( .A0(N41), .A1(n224), .B0(RdData[2]), .B1(n12), .Y(n42) );
  MX4X1M U137 ( .A(n176), .B(n11), .C(n16), .D(n10), .S0(N14), .S1(N13), .Y(
        N41) );
  MX4XLM U138 ( .A(REG0[2]), .B(REG1[2]), .C(REG2[2]), .D(REG3[2]), .S0(n198), 
        .S1(N12), .Y(n176) );
  MX4X1M U139 ( .A(\Register[8][2] ), .B(\Register[9][2] ), .C(
        \Register[10][2] ), .D(\Register[11][2] ), .S0(n198), .S1(N12), .Y(n11) );
  AO22X1M U140 ( .A0(N40), .A1(n224), .B0(RdData[3]), .B1(n12), .Y(n43) );
  MX4X1M U141 ( .A(n180), .B(n178), .C(n179), .D(n177), .S0(N14), .S1(N13), 
        .Y(N40) );
  MX4XLM U142 ( .A(REG0[3]), .B(REG1[3]), .C(REG2[3]), .D(REG3[3]), .S0(n198), 
        .S1(N12), .Y(n180) );
  MX4X1M U143 ( .A(\Register[8][3] ), .B(\Register[9][3] ), .C(
        \Register[10][3] ), .D(\Register[11][3] ), .S0(n198), .S1(N12), .Y(
        n178) );
  AO22X1M U144 ( .A0(N39), .A1(n224), .B0(RdData[4]), .B1(n12), .Y(n44) );
  MX4X1M U145 ( .A(n184), .B(n182), .C(n183), .D(n181), .S0(N14), .S1(N13), 
        .Y(N39) );
  MX4XLM U146 ( .A(REG0[4]), .B(REG1[4]), .C(REG2[4]), .D(REG3[4]), .S0(N11), 
        .S1(N12), .Y(n184) );
  MX4X1M U147 ( .A(\Register[8][4] ), .B(\Register[9][4] ), .C(
        \Register[10][4] ), .D(\Register[11][4] ), .S0(n198), .S1(N12), .Y(
        n182) );
  AO22X1M U148 ( .A0(N38), .A1(n224), .B0(RdData[5]), .B1(n12), .Y(n45) );
  MX4X1M U149 ( .A(n188), .B(n186), .C(n187), .D(n185), .S0(N14), .S1(N13), 
        .Y(N38) );
  MX4XLM U150 ( .A(REG0[5]), .B(REG1[5]), .C(REG2[5]), .D(REG3[5]), .S0(n199), 
        .S1(n197), .Y(n188) );
  MX4X1M U151 ( .A(\Register[8][5] ), .B(\Register[9][5] ), .C(
        \Register[10][5] ), .D(\Register[11][5] ), .S0(N11), .S1(n197), .Y(
        n186) );
  AO22X1M U152 ( .A0(N37), .A1(n224), .B0(RdData[6]), .B1(n12), .Y(n46) );
  MX4X1M U153 ( .A(n192), .B(n190), .C(n191), .D(n189), .S0(N14), .S1(N13), 
        .Y(N37) );
  MX4X1M U154 ( .A(\Register[8][6] ), .B(\Register[9][6] ), .C(
        \Register[10][6] ), .D(\Register[11][6] ), .S0(N11), .S1(n197), .Y(
        n190) );
  MX4X1M U155 ( .A(\Register[4][6] ), .B(\Register[5][6] ), .C(
        \Register[6][6] ), .D(\Register[7][6] ), .S0(N11), .S1(n197), .Y(n191)
         );
  AO22X1M U156 ( .A0(N36), .A1(n224), .B0(RdData[7]), .B1(n12), .Y(n47) );
  MX4X1M U157 ( .A(n196), .B(n194), .C(n195), .D(n193), .S0(N14), .S1(N13), 
        .Y(N36) );
  MX4X1M U158 ( .A(\Register[8][7] ), .B(\Register[9][7] ), .C(
        \Register[10][7] ), .D(\Register[11][7] ), .S0(n199), .S1(n197), .Y(
        n194) );
  MX4X1M U159 ( .A(\Register[4][7] ), .B(\Register[5][7] ), .C(
        \Register[6][7] ), .D(\Register[7][7] ), .S0(N11), .S1(n197), .Y(n195)
         );
  MX4XLM U160 ( .A(REG0[1]), .B(REG1[1]), .C(REG2[1]), .D(REG3[1]), .S0(n198), 
        .S1(N12), .Y(n9) );
  MX4X1M U161 ( .A(\Register[4][1] ), .B(\Register[5][1] ), .C(
        \Register[6][1] ), .D(\Register[7][1] ), .S0(n198), .S1(N12), .Y(n8)
         );
  MX4X1M U162 ( .A(\Register[4][2] ), .B(\Register[5][2] ), .C(
        \Register[6][2] ), .D(\Register[7][2] ), .S0(n198), .S1(N12), .Y(n16)
         );
  MX4X1M U163 ( .A(\Register[4][3] ), .B(\Register[5][3] ), .C(
        \Register[6][3] ), .D(\Register[7][3] ), .S0(n198), .S1(N12), .Y(n179)
         );
  MX4X1M U164 ( .A(\Register[4][4] ), .B(\Register[5][4] ), .C(
        \Register[6][4] ), .D(\Register[7][4] ), .S0(n198), .S1(N12), .Y(n183)
         );
  MX4X1M U165 ( .A(\Register[4][5] ), .B(\Register[5][5] ), .C(
        \Register[6][5] ), .D(\Register[7][5] ), .S0(N11), .S1(n197), .Y(n187)
         );
  MX4X1M U166 ( .A(\Register[12][0] ), .B(\Register[13][0] ), .C(
        \Register[14][0] ), .D(\Register[15][0] ), .S0(n198), .S1(n197), .Y(n2) );
  MX4X1M U167 ( .A(\Register[12][2] ), .B(\Register[13][2] ), .C(
        \Register[14][2] ), .D(\Register[15][2] ), .S0(n198), .S1(N12), .Y(n10) );
  MX4X1M U168 ( .A(\Register[12][3] ), .B(\Register[13][3] ), .C(
        \Register[14][3] ), .D(\Register[15][3] ), .S0(n198), .S1(N12), .Y(
        n177) );
  MX4X1M U169 ( .A(\Register[12][4] ), .B(\Register[13][4] ), .C(
        \Register[14][4] ), .D(\Register[15][4] ), .S0(n198), .S1(N12), .Y(
        n181) );
  MX4X1M U170 ( .A(\Register[12][5] ), .B(\Register[13][5] ), .C(
        \Register[14][5] ), .D(\Register[15][5] ), .S0(N11), .S1(n197), .Y(
        n185) );
  MX4X1M U171 ( .A(\Register[12][6] ), .B(\Register[13][6] ), .C(
        \Register[14][6] ), .D(\Register[15][6] ), .S0(N11), .S1(n197), .Y(
        n189) );
  MX4X1M U172 ( .A(\Register[12][7] ), .B(\Register[13][7] ), .C(
        \Register[14][7] ), .D(\Register[15][7] ), .S0(N11), .S1(n197), .Y(
        n193) );
  OAI2BB2X1M U173 ( .B0(n220), .B1(n21), .A0N(\Register[4][0] ), .A1N(n21), 
        .Y(n80) );
  OAI2BB2X1M U174 ( .B0(n221), .B1(n21), .A0N(\Register[4][1] ), .A1N(n21), 
        .Y(n81) );
  OAI2BB2X1M U175 ( .B0(n222), .B1(n21), .A0N(\Register[4][2] ), .A1N(n21), 
        .Y(n82) );
  OAI2BB2X1M U176 ( .B0(n223), .B1(n21), .A0N(\Register[4][3] ), .A1N(n21), 
        .Y(n83) );
  OAI2BB2X1M U177 ( .B0(n228), .B1(n21), .A0N(\Register[4][4] ), .A1N(n21), 
        .Y(n84) );
  OAI2BB2X1M U178 ( .B0(n227), .B1(n21), .A0N(\Register[4][5] ), .A1N(n21), 
        .Y(n85) );
  OAI2BB2X1M U179 ( .B0(n226), .B1(n21), .A0N(\Register[4][6] ), .A1N(n21), 
        .Y(n86) );
  OAI2BB2X1M U180 ( .B0(n225), .B1(n21), .A0N(\Register[4][7] ), .A1N(n21), 
        .Y(n87) );
  OAI2BB2X1M U181 ( .B0(n220), .B1(n23), .A0N(\Register[5][0] ), .A1N(n23), 
        .Y(n88) );
  OAI2BB2X1M U182 ( .B0(n221), .B1(n23), .A0N(\Register[5][1] ), .A1N(n23), 
        .Y(n89) );
  OAI2BB2X1M U183 ( .B0(n222), .B1(n23), .A0N(\Register[5][2] ), .A1N(n23), 
        .Y(n90) );
  OAI2BB2X1M U184 ( .B0(n223), .B1(n23), .A0N(\Register[5][3] ), .A1N(n23), 
        .Y(n91) );
  OAI2BB2X1M U185 ( .B0(n228), .B1(n23), .A0N(\Register[5][4] ), .A1N(n23), 
        .Y(n92) );
  OAI2BB2X1M U186 ( .B0(n227), .B1(n23), .A0N(\Register[5][5] ), .A1N(n23), 
        .Y(n93) );
  OAI2BB2X1M U187 ( .B0(n226), .B1(n23), .A0N(\Register[5][6] ), .A1N(n23), 
        .Y(n94) );
  OAI2BB2X1M U188 ( .B0(n225), .B1(n23), .A0N(\Register[5][7] ), .A1N(n23), 
        .Y(n95) );
  OAI2BB2X1M U189 ( .B0(n220), .B1(n24), .A0N(\Register[6][0] ), .A1N(n24), 
        .Y(n96) );
  OAI2BB2X1M U190 ( .B0(n221), .B1(n24), .A0N(\Register[6][1] ), .A1N(n24), 
        .Y(n97) );
  OAI2BB2X1M U191 ( .B0(n222), .B1(n24), .A0N(\Register[6][2] ), .A1N(n24), 
        .Y(n98) );
  OAI2BB2X1M U192 ( .B0(n223), .B1(n24), .A0N(\Register[6][3] ), .A1N(n24), 
        .Y(n99) );
  OAI2BB2X1M U193 ( .B0(n228), .B1(n24), .A0N(\Register[6][4] ), .A1N(n24), 
        .Y(n100) );
  OAI2BB2X1M U194 ( .B0(n227), .B1(n24), .A0N(\Register[6][5] ), .A1N(n24), 
        .Y(n101) );
  OAI2BB2X1M U195 ( .B0(n226), .B1(n24), .A0N(\Register[6][6] ), .A1N(n24), 
        .Y(n102) );
  OAI2BB2X1M U196 ( .B0(n225), .B1(n24), .A0N(\Register[6][7] ), .A1N(n24), 
        .Y(n103) );
  OAI2BB2X1M U197 ( .B0(n220), .B1(n27), .A0N(\Register[7][0] ), .A1N(n27), 
        .Y(n104) );
  OAI2BB2X1M U198 ( .B0(n221), .B1(n27), .A0N(\Register[7][1] ), .A1N(n27), 
        .Y(n105) );
  OAI2BB2X1M U199 ( .B0(n222), .B1(n27), .A0N(\Register[7][2] ), .A1N(n27), 
        .Y(n106) );
  OAI2BB2X1M U200 ( .B0(n223), .B1(n27), .A0N(\Register[7][3] ), .A1N(n27), 
        .Y(n107) );
  OAI2BB2X1M U201 ( .B0(n228), .B1(n27), .A0N(\Register[7][4] ), .A1N(n27), 
        .Y(n108) );
  OAI2BB2X1M U202 ( .B0(n227), .B1(n27), .A0N(\Register[7][5] ), .A1N(n27), 
        .Y(n109) );
  OAI2BB2X1M U203 ( .B0(n226), .B1(n27), .A0N(\Register[7][6] ), .A1N(n27), 
        .Y(n110) );
  OAI2BB2X1M U204 ( .B0(n225), .B1(n27), .A0N(\Register[7][7] ), .A1N(n27), 
        .Y(n111) );
  OAI2BB2X1M U205 ( .B0(n221), .B1(n18), .A0N(REG2[1]), .A1N(n18), .Y(n65) );
  OAI2BB2X1M U206 ( .B0(n222), .B1(n18), .A0N(REG2[2]), .A1N(n18), .Y(n66) );
  OAI2BB2X1M U207 ( .B0(n223), .B1(n18), .A0N(REG2[3]), .A1N(n18), .Y(n67) );
  OAI2BB2X1M U208 ( .B0(n228), .B1(n18), .A0N(REG2[4]), .A1N(n18), .Y(n68) );
  OAI2BB2X1M U209 ( .B0(n227), .B1(n18), .A0N(REG2[5]), .A1N(n18), .Y(n69) );
  OAI2BB2X1M U210 ( .B0(n226), .B1(n18), .A0N(REG2[6]), .A1N(n18), .Y(n70) );
  OAI2BB2X1M U211 ( .B0(n220), .B1(n20), .A0N(REG3[0]), .A1N(n20), .Y(n72) );
  OAI2BB2X1M U212 ( .B0(n221), .B1(n20), .A0N(REG3[1]), .A1N(n20), .Y(n73) );
  OAI2BB2X1M U213 ( .B0(n222), .B1(n20), .A0N(REG3[2]), .A1N(n20), .Y(n74) );
  OAI2BB2X1M U214 ( .B0(n223), .B1(n20), .A0N(REG3[3]), .A1N(n20), .Y(n75) );
  OAI2BB2X1M U215 ( .B0(n228), .B1(n20), .A0N(REG3[4]), .A1N(n20), .Y(n76) );
  OAI2BB2X1M U216 ( .B0(n226), .B1(n20), .A0N(REG3[6]), .A1N(n20), .Y(n78) );
  OAI2BB2X1M U217 ( .B0(n225), .B1(n20), .A0N(REG3[7]), .A1N(n20), .Y(n79) );
  OAI2BB2X1M U218 ( .B0(n220), .B1(n18), .A0N(REG2[0]), .A1N(n18), .Y(n64) );
  OAI2BB2X1M U219 ( .B0(n225), .B1(n18), .A0N(REG2[7]), .A1N(n18), .Y(n71) );
  OAI2BB2X1M U220 ( .B0(n227), .B1(n20), .A0N(REG3[5]), .A1N(n20), .Y(n77) );
  OAI2BB2X1M U221 ( .B0(n13), .B1(n220), .A0N(REG0[0]), .A1N(n13), .Y(n48) );
  OAI2BB2X1M U222 ( .B0(n13), .B1(n221), .A0N(REG0[1]), .A1N(n13), .Y(n49) );
  OAI2BB2X1M U223 ( .B0(n13), .B1(n222), .A0N(REG0[2]), .A1N(n13), .Y(n50) );
  OAI2BB2X1M U224 ( .B0(n13), .B1(n223), .A0N(REG0[3]), .A1N(n13), .Y(n51) );
  OAI2BB2X1M U225 ( .B0(n13), .B1(n228), .A0N(REG0[4]), .A1N(n13), .Y(n52) );
  MX2XLM U226 ( .A(REG1[4]), .B(WrData[4]), .S0(n1), .Y(n60) );
  MX2XLM U227 ( .A(REG1[5]), .B(WrData[5]), .S0(n1), .Y(n61) );
  MX2XLM U228 ( .A(REG1[1]), .B(WrData[1]), .S0(n1), .Y(n57) );
  MX2XLM U229 ( .A(REG1[2]), .B(WrData[2]), .S0(n1), .Y(n58) );
  MX2XLM U230 ( .A(REG1[3]), .B(WrData[3]), .S0(n1), .Y(n59) );
  INVX2M U231 ( .A(N12), .Y(n201) );
  MX4XLM U232 ( .A(REG0[7]), .B(REG1[7]), .C(REG2[7]), .D(REG3[7]), .S0(N11), 
        .S1(n197), .Y(n196) );
  MX4XLM U233 ( .A(REG0[0]), .B(REG1[0]), .C(REG2[0]), .D(REG3[0]), .S0(n198), 
        .S1(N12), .Y(n5) );
  MX4XLM U234 ( .A(REG0[6]), .B(REG1[6]), .C(REG2[6]), .D(REG3[6]), .S0(N11), 
        .S1(n197), .Y(n192) );
  MX2XLM U235 ( .A(REG1[6]), .B(WrData[6]), .S0(n1), .Y(n62) );
  MX2XLM U236 ( .A(REG1[0]), .B(WrData[0]), .S0(n1), .Y(n56) );
  MX2XLM U237 ( .A(REG1[7]), .B(WrData[7]), .S0(n1), .Y(n63) );
  MX2XLM U238 ( .A(REG0[7]), .B(WrData[7]), .S0(n217), .Y(n55) );
endmodule


module CLK_GATE ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;


  TLATNCAX12M U0_TLATNCAX12M ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
endmodule


module ALU_DATA_WIDTH8_DW01_sub_0 ( A, B, CI, DIFF, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9;
  wire   [9:0] carry;

  ADDFX2M U2_1 ( .A(A[1]), .B(n8), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
  ADDFX2M U2_5 ( .A(A[5]), .B(n4), .CI(carry[5]), .CO(carry[6]), .S(DIFF[5])
         );
  ADDFX2M U2_4 ( .A(A[4]), .B(n5), .CI(carry[4]), .CO(carry[5]), .S(DIFF[4])
         );
  ADDFX2M U2_3 ( .A(A[3]), .B(n6), .CI(carry[3]), .CO(carry[4]), .S(DIFF[3])
         );
  ADDFX2M U2_2 ( .A(A[2]), .B(n7), .CI(carry[2]), .CO(carry[3]), .S(DIFF[2])
         );
  ADDFX2M U2_7 ( .A(A[7]), .B(n2), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  ADDFX2M U2_6 ( .A(A[6]), .B(n3), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  INVXLM U1 ( .A(B[2]), .Y(n7) );
  INVXLM U2 ( .A(B[3]), .Y(n6) );
  INVXLM U3 ( .A(B[4]), .Y(n5) );
  INVXLM U4 ( .A(B[5]), .Y(n4) );
  INVXLM U5 ( .A(B[1]), .Y(n8) );
  NAND2X2M U6 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U7 ( .A(A[0]), .Y(n1) );
  XNOR2X2M U8 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVXLM U9 ( .A(B[6]), .Y(n3) );
  INVXLM U10 ( .A(B[0]), .Y(n9) );
  INVXLM U11 ( .A(B[7]), .Y(n2) );
  CLKINVX1M U12 ( .A(carry[8]), .Y(DIFF[8]) );
endmodule


module ALU_DATA_WIDTH8_DW01_add_0 ( A, B, CI, SUM, CO );
  input [8:0] A;
  input [8:0] B;
  output [8:0] SUM;
  input CI;
  output CO;

  wire   [8:1] carry;

  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(carry[1]), .CO(carry[2]), .S(SUM[1])
         );
  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX2M U1_0 ( .A(A[0]), .B(B[0]), .CI(1'b0), .CO(carry[1]), .S(SUM[0]) );
endmodule


module ALU_DATA_WIDTH8_DW01_add_1 ( A, B, CI, SUM, CO );
  input [13:0] A;
  input [13:0] B;
  output [13:0] SUM;
  input CI;
  output CO;
  wire   n1, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27;

  AOI21BX2M U2 ( .A0(n18), .A1(A[12]), .B0N(n19), .Y(n1) );
  XNOR2X2M U3 ( .A(B[13]), .B(n1), .Y(SUM[13]) );
  NAND2X2M U4 ( .A(A[7]), .B(B[7]), .Y(n15) );
  XNOR2X2M U5 ( .A(A[7]), .B(n8), .Y(SUM[7]) );
  INVX2M U6 ( .A(B[7]), .Y(n8) );
  INVX2M U7 ( .A(A[6]), .Y(n9) );
  INVX2M U8 ( .A(n9), .Y(SUM[6]) );
  BUFX2M U9 ( .A(A[0]), .Y(SUM[0]) );
  BUFX2M U10 ( .A(A[1]), .Y(SUM[1]) );
  BUFX2M U11 ( .A(A[2]), .Y(SUM[2]) );
  BUFX2M U12 ( .A(A[3]), .Y(SUM[3]) );
  BUFX2M U13 ( .A(A[4]), .Y(SUM[4]) );
  BUFX2M U14 ( .A(A[5]), .Y(SUM[5]) );
  XNOR2X1M U15 ( .A(n10), .B(n11), .Y(SUM[9]) );
  NOR2X1M U16 ( .A(n12), .B(n13), .Y(n11) );
  CLKXOR2X2M U17 ( .A(n14), .B(n15), .Y(SUM[8]) );
  NAND2BX1M U18 ( .AN(n16), .B(n17), .Y(n14) );
  OAI21X1M U19 ( .A0(A[12]), .A1(n18), .B0(B[12]), .Y(n19) );
  XOR3XLM U20 ( .A(B[12]), .B(A[12]), .C(n18), .Y(SUM[12]) );
  OAI21BX1M U21 ( .A0(n20), .A1(n21), .B0N(n22), .Y(n18) );
  XNOR2X1M U22 ( .A(n21), .B(n23), .Y(SUM[11]) );
  NOR2X1M U23 ( .A(n22), .B(n20), .Y(n23) );
  NOR2X1M U24 ( .A(B[11]), .B(A[11]), .Y(n20) );
  AND2X1M U25 ( .A(B[11]), .B(A[11]), .Y(n22) );
  OA21X1M U26 ( .A0(n24), .A1(n25), .B0(n26), .Y(n21) );
  CLKXOR2X2M U27 ( .A(n27), .B(n25), .Y(SUM[10]) );
  AOI2BB1X1M U28 ( .A0N(n10), .A1N(n13), .B0(n12), .Y(n25) );
  AND2X1M U29 ( .A(B[9]), .B(A[9]), .Y(n12) );
  NOR2X1M U30 ( .A(B[9]), .B(A[9]), .Y(n13) );
  OA21X1M U31 ( .A0(n15), .A1(n16), .B0(n17), .Y(n10) );
  CLKNAND2X2M U32 ( .A(B[8]), .B(A[8]), .Y(n17) );
  NOR2X1M U33 ( .A(B[8]), .B(A[8]), .Y(n16) );
  NAND2BX1M U34 ( .AN(n24), .B(n26), .Y(n27) );
  CLKNAND2X2M U35 ( .A(B[10]), .B(A[10]), .Y(n26) );
  NOR2X1M U36 ( .A(B[10]), .B(A[10]), .Y(n24) );
endmodule


module ALU_DATA_WIDTH8_DW02_mult_0 ( A, B, TC, PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   \ab[7][7] , \ab[7][6] , \ab[7][5] , \ab[7][4] , \ab[7][3] ,
         \ab[7][2] , \ab[7][1] , \ab[7][0] , \ab[6][7] , \ab[6][6] ,
         \ab[6][5] , \ab[6][4] , \ab[6][3] , \ab[6][2] , \ab[6][1] ,
         \ab[6][0] , \ab[5][7] , \ab[5][6] , \ab[5][5] , \ab[5][4] ,
         \ab[5][3] , \ab[5][2] , \ab[5][1] , \ab[5][0] , \ab[4][7] ,
         \ab[4][6] , \ab[4][5] , \ab[4][4] , \ab[4][3] , \ab[4][2] ,
         \ab[4][1] , \ab[4][0] , \ab[3][7] , \ab[3][6] , \ab[3][5] ,
         \ab[3][4] , \ab[3][3] , \ab[3][2] , \ab[3][1] , \ab[3][0] ,
         \ab[2][7] , \ab[2][6] , \ab[2][5] , \ab[2][4] , \ab[2][3] ,
         \ab[2][2] , \ab[2][1] , \ab[2][0] , \ab[1][7] , \ab[1][6] ,
         \ab[1][5] , \ab[1][4] , \ab[1][3] , \ab[1][2] , \ab[1][1] ,
         \ab[1][0] , \ab[0][7] , \ab[0][6] , \ab[0][5] , \ab[0][4] ,
         \ab[0][3] , \ab[0][2] , \ab[0][1] , \CARRYB[7][6] , \CARRYB[7][5] ,
         \CARRYB[7][4] , \CARRYB[7][3] , \CARRYB[7][2] , \CARRYB[7][1] ,
         \CARRYB[7][0] , \CARRYB[6][6] , \CARRYB[6][5] , \CARRYB[6][4] ,
         \CARRYB[6][3] , \CARRYB[6][2] , \CARRYB[6][1] , \CARRYB[6][0] ,
         \CARRYB[5][6] , \CARRYB[5][5] , \CARRYB[5][4] , \CARRYB[5][3] ,
         \CARRYB[5][2] , \CARRYB[5][1] , \CARRYB[5][0] , \CARRYB[4][6] ,
         \CARRYB[4][5] , \CARRYB[4][4] , \CARRYB[4][3] , \CARRYB[4][2] ,
         \CARRYB[4][1] , \CARRYB[4][0] , \CARRYB[3][6] , \CARRYB[3][5] ,
         \CARRYB[3][4] , \CARRYB[3][3] , \CARRYB[3][2] , \CARRYB[3][1] ,
         \CARRYB[3][0] , \CARRYB[2][6] , \CARRYB[2][5] , \CARRYB[2][4] ,
         \CARRYB[2][3] , \CARRYB[2][2] , \CARRYB[2][1] , \CARRYB[2][0] ,
         \SUMB[7][6] , \SUMB[7][5] , \SUMB[7][4] , \SUMB[7][3] , \SUMB[7][2] ,
         \SUMB[7][1] , \SUMB[7][0] , \SUMB[6][6] , \SUMB[6][5] , \SUMB[6][4] ,
         \SUMB[6][3] , \SUMB[6][2] , \SUMB[6][1] , \SUMB[5][6] , \SUMB[5][5] ,
         \SUMB[5][4] , \SUMB[5][3] , \SUMB[5][2] , \SUMB[5][1] , \SUMB[4][6] ,
         \SUMB[4][5] , \SUMB[4][4] , \SUMB[4][3] , \SUMB[4][2] , \SUMB[4][1] ,
         \SUMB[3][6] , \SUMB[3][5] , \SUMB[3][4] , \SUMB[3][3] , \SUMB[3][2] ,
         \SUMB[3][1] , \SUMB[2][6] , \SUMB[2][5] , \SUMB[2][4] , \SUMB[2][3] ,
         \SUMB[2][2] , \SUMB[2][1] , \SUMB[1][6] , \SUMB[1][5] , \SUMB[1][4] ,
         \SUMB[1][3] , \SUMB[1][2] , \SUMB[1][1] , \A1[12] , \A1[11] ,
         \A1[10] , \A1[9] , \A1[8] , \A1[7] , \A1[6] , \A1[4] , \A1[3] ,
         \A1[2] , \A1[1] , \A1[0] , n3, n4, n5, n6, n7, n8, n9, n10, n11, n12,
         n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39;

  ALU_DATA_WIDTH8_DW01_add_1 FS_1 ( .A({1'b0, \A1[12] , \A1[11] , \A1[10] , 
        \A1[9] , \A1[8] , \A1[7] , \A1[6] , \SUMB[7][0] , \A1[4] , \A1[3] , 
        \A1[2] , \A1[1] , \A1[0] }), .B({n10, n16, n13, n14, n15, n11, n12, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(
        PRODUCT[15:2]) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n9), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S2_6_2 ( .A(\ab[6][2] ), .B(\CARRYB[5][2] ), .CI(\SUMB[5][3] ), .CO(
        \CARRYB[6][2] ), .S(\SUMB[6][2] ) );
  ADDFX2M S2_5_3 ( .A(\ab[5][3] ), .B(\CARRYB[4][3] ), .CI(\SUMB[4][4] ), .CO(
        \CARRYB[5][3] ), .S(\SUMB[5][3] ) );
  ADDFX2M S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .CI(\SUMB[5][2] ), .CO(
        \CARRYB[6][1] ), .S(\SUMB[6][1] ) );
  ADDFX2M S2_4_4 ( .A(\ab[4][4] ), .B(\CARRYB[3][4] ), .CI(\SUMB[3][5] ), .CO(
        \CARRYB[4][4] ), .S(\SUMB[4][4] ) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .CI(\SUMB[4][3] ), .CO(
        \CARRYB[5][2] ), .S(\SUMB[5][2] ) );
  ADDFX2M S2_3_5 ( .A(\ab[3][5] ), .B(\CARRYB[2][5] ), .CI(\SUMB[2][6] ), .CO(
        \CARRYB[3][5] ), .S(\SUMB[3][5] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n8), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n7), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n4), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n6), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n5), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n3), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  AND2X2M U2 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(n10) );
  CLKXOR2X2M U10 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  INVX2M U11 ( .A(\ab[0][7] ), .Y(n23) );
  INVX2M U12 ( .A(\ab[0][6] ), .Y(n22) );
  INVX2M U13 ( .A(\ab[0][5] ), .Y(n21) );
  INVX2M U14 ( .A(\ab[0][4] ), .Y(n20) );
  INVX2M U15 ( .A(\ab[0][3] ), .Y(n19) );
  AND2X2M U16 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  AND2X2M U17 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  CLKXOR2X2M U18 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U19 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U20 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  CLKXOR2X2M U21 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  INVX2M U22 ( .A(\ab[0][2] ), .Y(n18) );
  AND2X2M U23 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n13) );
  AND2X2M U24 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n14) );
  AND2X2M U25 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n15) );
  CLKXOR2X2M U26 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  XNOR2X2M U27 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U28 ( .A(\SUMB[7][1] ), .Y(n17) );
  AND2X2M U29 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  CLKXOR2X2M U30 ( .A(\ab[1][0] ), .B(\ab[0][1] ), .Y(PRODUCT[1]) );
  XNOR2X2M U31 ( .A(\ab[1][3] ), .B(n20), .Y(\SUMB[1][3] ) );
  XNOR2X2M U32 ( .A(\ab[1][6] ), .B(n23), .Y(\SUMB[1][6] ) );
  XNOR2X2M U33 ( .A(\ab[1][5] ), .B(n22), .Y(\SUMB[1][5] ) );
  XNOR2X2M U34 ( .A(\ab[1][4] ), .B(n21), .Y(\SUMB[1][4] ) );
  XNOR2X2M U35 ( .A(\ab[1][2] ), .B(n19), .Y(\SUMB[1][2] ) );
  INVX2M U36 ( .A(A[1]), .Y(n38) );
  XNOR2X2M U37 ( .A(\ab[1][1] ), .B(n18), .Y(\SUMB[1][1] ) );
  INVX2M U38 ( .A(A[3]), .Y(n36) );
  INVX2M U39 ( .A(A[4]), .Y(n35) );
  INVX2M U40 ( .A(A[2]), .Y(n37) );
  INVX2M U41 ( .A(A[6]), .Y(n33) );
  INVX2M U42 ( .A(A[5]), .Y(n34) );
  INVXLM U43 ( .A(B[3]), .Y(n28) );
  INVXLM U44 ( .A(B[4]), .Y(n27) );
  INVXLM U45 ( .A(B[5]), .Y(n26) );
  INVX2M U46 ( .A(A[0]), .Y(n39) );
  INVXLM U47 ( .A(B[2]), .Y(n29) );
  INVXLM U48 ( .A(B[1]), .Y(n30) );
  INVXLM U49 ( .A(B[6]), .Y(n25) );
  INVXLM U50 ( .A(B[0]), .Y(n31) );
  INVXLM U51 ( .A(B[7]), .Y(n24) );
  INVXLM U52 ( .A(A[7]), .Y(n32) );
  NOR2X1M U54 ( .A(n32), .B(n24), .Y(\ab[7][7] ) );
  NOR2X1M U55 ( .A(n32), .B(n25), .Y(\ab[7][6] ) );
  NOR2X1M U56 ( .A(n32), .B(n26), .Y(\ab[7][5] ) );
  NOR2X1M U57 ( .A(n32), .B(n27), .Y(\ab[7][4] ) );
  NOR2X1M U58 ( .A(n32), .B(n28), .Y(\ab[7][3] ) );
  NOR2X1M U59 ( .A(n32), .B(n29), .Y(\ab[7][2] ) );
  NOR2X1M U60 ( .A(n32), .B(n30), .Y(\ab[7][1] ) );
  NOR2X1M U61 ( .A(n32), .B(n31), .Y(\ab[7][0] ) );
  NOR2X1M U62 ( .A(n24), .B(n33), .Y(\ab[6][7] ) );
  NOR2X1M U63 ( .A(n25), .B(n33), .Y(\ab[6][6] ) );
  NOR2X1M U64 ( .A(n26), .B(n33), .Y(\ab[6][5] ) );
  NOR2X1M U65 ( .A(n27), .B(n33), .Y(\ab[6][4] ) );
  NOR2X1M U66 ( .A(n28), .B(n33), .Y(\ab[6][3] ) );
  NOR2X1M U67 ( .A(n29), .B(n33), .Y(\ab[6][2] ) );
  NOR2X1M U68 ( .A(n30), .B(n33), .Y(\ab[6][1] ) );
  NOR2X1M U69 ( .A(n31), .B(n33), .Y(\ab[6][0] ) );
  NOR2X1M U70 ( .A(n24), .B(n34), .Y(\ab[5][7] ) );
  NOR2X1M U71 ( .A(n25), .B(n34), .Y(\ab[5][6] ) );
  NOR2X1M U72 ( .A(n26), .B(n34), .Y(\ab[5][5] ) );
  NOR2X1M U73 ( .A(n27), .B(n34), .Y(\ab[5][4] ) );
  NOR2X1M U74 ( .A(n28), .B(n34), .Y(\ab[5][3] ) );
  NOR2X1M U75 ( .A(n29), .B(n34), .Y(\ab[5][2] ) );
  NOR2X1M U76 ( .A(n30), .B(n34), .Y(\ab[5][1] ) );
  NOR2X1M U77 ( .A(n31), .B(n34), .Y(\ab[5][0] ) );
  NOR2X1M U78 ( .A(n24), .B(n35), .Y(\ab[4][7] ) );
  NOR2X1M U79 ( .A(n25), .B(n35), .Y(\ab[4][6] ) );
  NOR2X1M U80 ( .A(n26), .B(n35), .Y(\ab[4][5] ) );
  NOR2X1M U81 ( .A(n27), .B(n35), .Y(\ab[4][4] ) );
  NOR2X1M U82 ( .A(n28), .B(n35), .Y(\ab[4][3] ) );
  NOR2X1M U83 ( .A(n29), .B(n35), .Y(\ab[4][2] ) );
  NOR2X1M U84 ( .A(n30), .B(n35), .Y(\ab[4][1] ) );
  NOR2X1M U85 ( .A(n31), .B(n35), .Y(\ab[4][0] ) );
  NOR2X1M U86 ( .A(n24), .B(n36), .Y(\ab[3][7] ) );
  NOR2X1M U87 ( .A(n25), .B(n36), .Y(\ab[3][6] ) );
  NOR2X1M U88 ( .A(n26), .B(n36), .Y(\ab[3][5] ) );
  NOR2X1M U89 ( .A(n27), .B(n36), .Y(\ab[3][4] ) );
  NOR2X1M U90 ( .A(n28), .B(n36), .Y(\ab[3][3] ) );
  NOR2X1M U91 ( .A(n29), .B(n36), .Y(\ab[3][2] ) );
  NOR2X1M U92 ( .A(n30), .B(n36), .Y(\ab[3][1] ) );
  NOR2X1M U93 ( .A(n31), .B(n36), .Y(\ab[3][0] ) );
  NOR2X1M U94 ( .A(n24), .B(n37), .Y(\ab[2][7] ) );
  NOR2X1M U95 ( .A(n25), .B(n37), .Y(\ab[2][6] ) );
  NOR2X1M U96 ( .A(n26), .B(n37), .Y(\ab[2][5] ) );
  NOR2X1M U97 ( .A(n27), .B(n37), .Y(\ab[2][4] ) );
  NOR2X1M U98 ( .A(n28), .B(n37), .Y(\ab[2][3] ) );
  NOR2X1M U99 ( .A(n29), .B(n37), .Y(\ab[2][2] ) );
  NOR2X1M U100 ( .A(n30), .B(n37), .Y(\ab[2][1] ) );
  NOR2X1M U101 ( .A(n31), .B(n37), .Y(\ab[2][0] ) );
  NOR2X1M U102 ( .A(n24), .B(n38), .Y(\ab[1][7] ) );
  NOR2X1M U103 ( .A(n25), .B(n38), .Y(\ab[1][6] ) );
  NOR2X1M U104 ( .A(n26), .B(n38), .Y(\ab[1][5] ) );
  NOR2X1M U105 ( .A(n27), .B(n38), .Y(\ab[1][4] ) );
  NOR2X1M U106 ( .A(n28), .B(n38), .Y(\ab[1][3] ) );
  NOR2X1M U107 ( .A(n29), .B(n38), .Y(\ab[1][2] ) );
  NOR2X1M U108 ( .A(n30), .B(n38), .Y(\ab[1][1] ) );
  NOR2X1M U109 ( .A(n31), .B(n38), .Y(\ab[1][0] ) );
  NOR2X1M U110 ( .A(n24), .B(n39), .Y(\ab[0][7] ) );
  NOR2X1M U111 ( .A(n25), .B(n39), .Y(\ab[0][6] ) );
  NOR2X1M U112 ( .A(n26), .B(n39), .Y(\ab[0][5] ) );
  NOR2X1M U113 ( .A(n27), .B(n39), .Y(\ab[0][4] ) );
  NOR2X1M U114 ( .A(n28), .B(n39), .Y(\ab[0][3] ) );
  NOR2X1M U115 ( .A(n29), .B(n39), .Y(\ab[0][2] ) );
  NOR2X1M U116 ( .A(n30), .B(n39), .Y(\ab[0][1] ) );
  NOR2X1M U117 ( .A(n31), .B(n39), .Y(PRODUCT[0]) );
endmodule


module ALU_DATA_WIDTH8_DW_div_uns_1 ( a, b, quotient, remainder, divide_by_0
 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
         \u_div/SumTmp[1][3] , \u_div/SumTmp[1][4] , \u_div/SumTmp[2][0] ,
         \u_div/SumTmp[2][1] , \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] ,
         \u_div/SumTmp[2][4] , \u_div/SumTmp[2][5] , \u_div/SumTmp[3][0] ,
         \u_div/SumTmp[3][1] , \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] ,
         \u_div/SumTmp[3][4] , \u_div/SumTmp[4][0] , \u_div/SumTmp[4][1] ,
         \u_div/SumTmp[4][2] , \u_div/SumTmp[4][3] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[6][0] , \u_div/SumTmp[6][1] ,
         \u_div/CryTmp[0][1] , \u_div/CryTmp[0][2] , \u_div/CryTmp[0][3] ,
         \u_div/CryTmp[0][4] , \u_div/CryTmp[0][5] , \u_div/CryTmp[0][6] ,
         \u_div/CryTmp[0][7] , \u_div/CryTmp[1][1] , \u_div/CryTmp[1][2] ,
         \u_div/CryTmp[1][3] , \u_div/CryTmp[1][4] , \u_div/CryTmp[1][5] ,
         \u_div/CryTmp[1][6] , \u_div/CryTmp[1][7] , \u_div/CryTmp[2][1] ,
         \u_div/CryTmp[2][2] , \u_div/CryTmp[2][3] , \u_div/CryTmp[2][4] ,
         \u_div/CryTmp[2][5] , \u_div/CryTmp[2][6] , \u_div/CryTmp[3][1] ,
         \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] , \u_div/CryTmp[3][4] ,
         \u_div/CryTmp[3][5] , \u_div/CryTmp[4][1] , \u_div/CryTmp[4][2] ,
         \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] , \u_div/CryTmp[5][1] ,
         \u_div/CryTmp[5][2] , \u_div/CryTmp[5][3] , \u_div/CryTmp[6][1] ,
         \u_div/CryTmp[6][2] , \u_div/CryTmp[7][1] , \u_div/PartRem[1][1] ,
         \u_div/PartRem[1][2] , \u_div/PartRem[1][3] , \u_div/PartRem[1][4] ,
         \u_div/PartRem[1][5] , \u_div/PartRem[1][6] , \u_div/PartRem[1][7] ,
         \u_div/PartRem[2][3] , \u_div/PartRem[2][4] , \u_div/PartRem[2][5] ,
         \u_div/PartRem[2][6] , \u_div/PartRem[3][1] , \u_div/PartRem[4][1] ,
         \u_div/PartRem[5][1] , \u_div/PartRem[6][1] , n1, n2, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n46, n47, n48, n49, n51,
         n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65,
         n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79,
         n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93;
  wire   [7:0] \u_div/BInv ;

  ADDFHX8M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), 
        .S(\u_div/SumTmp[5][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), 
        .S(\u_div/SumTmp[1][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), 
        .S(\u_div/SumTmp[1][4] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_5_2  ( .A(n3), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_3_4  ( .A(n48), .B(\u_div/BInv [4]), .CI(
        \u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(
        \u_div/BInv [7]), .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), 
        .S(\u_div/SumTmp[2][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/CryTmp[6][1] ), .B(
        \u_div/BInv [1]), .CI(n34), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_4  ( .A(n46), .B(\u_div/BInv [4]), .CI(
        \u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_5  ( .A(n40), .B(\u_div/BInv [5]), .CI(
        \u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_2  ( .A(n42), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_2_3  ( .A(n43), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_2  ( .A(n27), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_4_2  ( .A(n2), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_4_3  ( .A(n49), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_3_3  ( .A(n44), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), 
        .S(\u_div/SumTmp[4][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_1  ( .A(n52), .B(\u_div/BInv [1]), .CI(
        \u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_0  ( .A(a[2]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[2][1] ), .S(\u_div/SumTmp[2][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_0  ( .A(a[0]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[0][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_0  ( .A(a[1]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[1][1] ), .S(\u_div/SumTmp[1][0] ) );
  MX2X4M U1 ( .A(\u_div/SumTmp[4][0] ), .B(a[4]), .S0(n51), .Y(
        \u_div/PartRem[4][1] ) );
  OR2X4M U2 ( .A(n72), .B(n71), .Y(n51) );
  INVX4M U3 ( .A(b[3]), .Y(\u_div/BInv [3]) );
  INVX5M U4 ( .A(n86), .Y(quotient[6]) );
  INVX8M U5 ( .A(n78), .Y(n90) );
  NAND2BX8M U6 ( .AN(b[6]), .B(\u_div/BInv [7]), .Y(n78) );
  NAND3X2M U7 ( .A(n14), .B(n13), .C(n12), .Y(\u_div/CryTmp[1][7] ) );
  MX2X1M U8 ( .A(\u_div/SumTmp[1][1] ), .B(n52), .S0(n93), .Y(
        \u_div/PartRem[1][2] ) );
  MXI2X6M U9 ( .A(n55), .B(n54), .S0(n83), .Y(n34) );
  NAND2BX1M U10 ( .AN(n79), .B(n90), .Y(n92) );
  CLKMX2X12M U11 ( .A(n34), .B(\u_div/SumTmp[6][1] ), .S0(quotient[6]), .Y(n3)
         );
  INVX3M U12 ( .A(\u_div/CryTmp[5][3] ), .Y(n69) );
  NOR2X3M U13 ( .A(n69), .B(n68), .Y(n67) );
  NOR2BX4M U14 ( .AN(\u_div/CryTmp[1][7] ), .B(b[7]), .Y(n82) );
  NAND2X4M U15 ( .A(n29), .B(n30), .Y(n52) );
  NAND2X2M U16 ( .A(a[2]), .B(n53), .Y(n30) );
  CLKNAND2X4M U17 ( .A(\u_div/SumTmp[2][0] ), .B(n28), .Y(n29) );
  INVX2M U18 ( .A(n53), .Y(n28) );
  INVX8M U19 ( .A(b[1]), .Y(\u_div/BInv [1]) );
  CLKINVX16M U20 ( .A(b[2]), .Y(\u_div/BInv [2]) );
  INVX4M U21 ( .A(n74), .Y(\u_div/PartRem[3][1] ) );
  MXI2X4M U22 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(n75), .Y(n74) );
  MX2X2M U23 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(n42) );
  NAND2X2M U24 ( .A(n31), .B(n32), .Y(n41) );
  NAND2X8M U25 ( .A(n85), .B(n84), .Y(n83) );
  NAND2X2M U26 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/BInv [6]), .Y(n14) );
  NAND2X8M U27 ( .A(n89), .B(n90), .Y(n71) );
  NOR2X2M U28 ( .A(b[5]), .B(b[4]), .Y(n89) );
  INVX4M U29 ( .A(b[0]), .Y(\u_div/BInv [0]) );
  MXI2X1M U30 ( .A(n63), .B(n73), .S0(quotient[1]), .Y(\u_div/PartRem[1][3] )
         );
  INVX2M U31 ( .A(n60), .Y(\u_div/PartRem[2][5] ) );
  INVX2M U32 ( .A(b[5]), .Y(\u_div/BInv [5]) );
  INVX8M U33 ( .A(b[7]), .Y(\u_div/BInv [7]) );
  INVX2M U34 ( .A(n93), .Y(quotient[1]) );
  AND2X2M U35 ( .A(\u_div/CryTmp[3][5] ), .B(n91), .Y(quotient[3]) );
  INVX2M U36 ( .A(n76), .Y(n91) );
  CLKNAND2X2M U37 ( .A(\u_div/CryTmp[1][6] ), .B(\u_div/PartRem[2][6] ), .Y(
        n12) );
  XNOR2XLM U38 ( .A(n7), .B(\u_div/CryTmp[1][5] ), .Y(n4) );
  NAND2X2M U39 ( .A(\u_div/CryTmp[1][5] ), .B(\u_div/BInv [5]), .Y(n9) );
  NAND2X2M U40 ( .A(\u_div/CryTmp[1][5] ), .B(\u_div/PartRem[2][5] ), .Y(n8)
         );
  CLKNAND2X2M U41 ( .A(\u_div/CryTmp[1][6] ), .B(\u_div/BInv [6]), .Y(n13) );
  OR2X2M U42 ( .A(\u_div/BInv [0]), .B(a[7]), .Y(\u_div/CryTmp[7][1] ) );
  CLKINVX2M U43 ( .A(n47), .Y(n1) );
  INVX2M U44 ( .A(n1), .Y(n2) );
  INVX2M U45 ( .A(n27), .Y(n63) );
  XNOR2X2M U46 ( .A(n11), .B(\u_div/CryTmp[1][6] ), .Y(n5) );
  INVX2M U47 ( .A(n51), .Y(quotient[4]) );
  INVX2M U48 ( .A(n92), .Y(quotient[2]) );
  CLKXOR2X2M U49 ( .A(\u_div/BInv [0]), .B(a[5]), .Y(n6) );
  XOR2XLM U50 ( .A(\u_div/BInv [5]), .B(\u_div/PartRem[2][5] ), .Y(n7) );
  NAND2X1M U51 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/BInv [5]), .Y(n10) );
  NAND3X4M U52 ( .A(n10), .B(n9), .C(n8), .Y(\u_div/CryTmp[1][6] ) );
  XOR2XLM U53 ( .A(\u_div/BInv [6]), .B(\u_div/PartRem[2][6] ), .Y(n11) );
  NAND2BXLM U54 ( .AN(b[7]), .B(\u_div/CryTmp[1][7] ), .Y(n93) );
  NAND2XLM U55 ( .A(n2), .B(n51), .Y(n15) );
  NAND2XLM U56 ( .A(\u_div/SumTmp[4][2] ), .B(quotient[4]), .Y(n16) );
  NAND2X2M U57 ( .A(n15), .B(n16), .Y(n44) );
  XOR2XLM U58 ( .A(\u_div/BInv [1]), .B(\u_div/CryTmp[3][1] ), .Y(n17) );
  XOR2XLM U59 ( .A(n17), .B(\u_div/PartRem[4][1] ), .Y(\u_div/SumTmp[3][1] )
         );
  NAND2X4M U60 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/CryTmp[3][1] ), .Y(n18)
         );
  NAND2X3M U61 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/BInv [1]), .Y(n19) );
  NAND2XLM U62 ( .A(\u_div/CryTmp[3][1] ), .B(\u_div/BInv [1]), .Y(n20) );
  NAND3X4M U63 ( .A(n20), .B(n19), .C(n18), .Y(\u_div/CryTmp[3][2] ) );
  NAND2X2M U64 ( .A(\u_div/CryTmp[3][2] ), .B(n41), .Y(n22) );
  NAND2X2M U65 ( .A(\u_div/CryTmp[3][2] ), .B(\u_div/BInv [2]), .Y(n23) );
  XOR2XLM U66 ( .A(\u_div/BInv [2]), .B(n41), .Y(n21) );
  XOR2XLM U67 ( .A(n21), .B(\u_div/CryTmp[3][2] ), .Y(\u_div/SumTmp[3][2] ) );
  NAND2XLM U68 ( .A(n41), .B(\u_div/BInv [2]), .Y(n24) );
  NAND3X4M U69 ( .A(n24), .B(n23), .C(n22), .Y(\u_div/CryTmp[3][3] ) );
  NAND2XLM U70 ( .A(\u_div/PartRem[3][1] ), .B(n92), .Y(n25) );
  NAND2XLM U71 ( .A(\u_div/SumTmp[2][1] ), .B(quotient[2]), .Y(n26) );
  NAND2X2M U72 ( .A(n25), .B(n26), .Y(n27) );
  NAND2XLM U73 ( .A(\u_div/PartRem[5][1] ), .B(n51), .Y(n31) );
  NAND2XLM U74 ( .A(\u_div/SumTmp[4][1] ), .B(quotient[4]), .Y(n32) );
  CLKINVX16M U75 ( .A(n71), .Y(n58) );
  CLKINVX4M U76 ( .A(\u_div/CryTmp[2][6] ), .Y(n79) );
  CLKINVX16M U77 ( .A(n68), .Y(n85) );
  OR2X4M U78 ( .A(n78), .B(n79), .Y(n53) );
  INVX2M U79 ( .A(\u_div/CryTmp[4][4] ), .Y(n72) );
  NAND2X2M U80 ( .A(a[6]), .B(n86), .Y(n35) );
  NAND2X4M U81 ( .A(\u_div/CryTmp[6][2] ), .B(n87), .Y(n86) );
  MX2XLM U82 ( .A(\u_div/SumTmp[5][1] ), .B(\u_div/PartRem[6][1] ), .S0(n88), 
        .Y(n47) );
  NAND2X8M U83 ( .A(n35), .B(n36), .Y(\u_div/PartRem[6][1] ) );
  NAND2X6M U84 ( .A(\u_div/SumTmp[6][0] ), .B(quotient[6]), .Y(n36) );
  MXI2X6M U85 ( .A(n66), .B(n6), .S0(n67), .Y(\u_div/PartRem[5][1] ) );
  NOR2X4M U86 ( .A(n77), .B(n76), .Y(n75) );
  XOR2X1M U87 ( .A(\u_div/BInv [0]), .B(a[7]), .Y(n55) );
  CLKINVX4M U88 ( .A(\u_div/CryTmp[3][5] ), .Y(n77) );
  XNOR2XLM U89 ( .A(\u_div/BInv [0]), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  MX2XLM U90 ( .A(n49), .B(\u_div/SumTmp[4][3] ), .S0(quotient[4]), .Y(n48) );
  INVXLM U91 ( .A(a[5]), .Y(n66) );
  NAND2BX1M U92 ( .AN(\u_div/BInv [0]), .B(n57), .Y(\u_div/CryTmp[6][1] ) );
  NAND2BX1M U93 ( .AN(\u_div/BInv [0]), .B(n56), .Y(\u_div/CryTmp[3][1] ) );
  INVXLM U94 ( .A(n64), .Y(n87) );
  NAND2X2M U95 ( .A(n3), .B(n37), .Y(n38) );
  NAND2X2M U96 ( .A(\u_div/SumTmp[5][2] ), .B(quotient[5]), .Y(n39) );
  NAND2X2M U97 ( .A(n38), .B(n39), .Y(n49) );
  INVX2M U98 ( .A(quotient[5]), .Y(n37) );
  INVXLM U99 ( .A(n88), .Y(quotient[5]) );
  MXI2XLM U100 ( .A(n42), .B(\u_div/SumTmp[2][2] ), .S0(quotient[2]), .Y(n62)
         );
  MXI2XLM U101 ( .A(n43), .B(\u_div/SumTmp[2][3] ), .S0(quotient[2]), .Y(n61)
         );
  MXI2XLM U102 ( .A(n46), .B(\u_div/SumTmp[2][4] ), .S0(quotient[2]), .Y(n60)
         );
  MXI2XLM U103 ( .A(n40), .B(\u_div/SumTmp[2][5] ), .S0(quotient[2]), .Y(n59)
         );
  MX2XLM U104 ( .A(n48), .B(\u_div/SumTmp[3][4] ), .S0(quotient[3]), .Y(n40)
         );
  INVXLM U105 ( .A(a[7]), .Y(n54) );
  MXI2X1M U106 ( .A(n62), .B(n70), .S0(quotient[1]), .Y(\u_div/PartRem[1][4] )
         );
  INVX2M U107 ( .A(\u_div/SumTmp[1][3] ), .Y(n70) );
  MXI2X1M U108 ( .A(n60), .B(n4), .S0(quotient[1]), .Y(\u_div/PartRem[1][6] )
         );
  CLKNAND2X2M U109 ( .A(\u_div/CryTmp[5][3] ), .B(n85), .Y(n88) );
  MX2XLM U110 ( .A(n41), .B(\u_div/SumTmp[3][2] ), .S0(quotient[3]), .Y(n43)
         );
  INVX2M U111 ( .A(n59), .Y(\u_div/PartRem[2][6] ) );
  MX2XLM U112 ( .A(n44), .B(\u_div/SumTmp[3][3] ), .S0(quotient[3]), .Y(n46)
         );
  AND2X1M U113 ( .A(n84), .B(n85), .Y(quotient[7]) );
  INVX2M U114 ( .A(a[3]), .Y(n56) );
  INVX2M U115 ( .A(a[6]), .Y(n57) );
  INVX2M U116 ( .A(n62), .Y(\u_div/PartRem[2][3] ) );
  INVX2M U117 ( .A(n61), .Y(\u_div/PartRem[2][4] ) );
  MXI2X1M U118 ( .A(n61), .B(n65), .S0(quotient[1]), .Y(\u_div/PartRem[1][5] )
         );
  INVX2M U119 ( .A(\u_div/SumTmp[1][4] ), .Y(n65) );
  INVX2M U120 ( .A(\u_div/SumTmp[1][2] ), .Y(n73) );
  OR2X1M U121 ( .A(\u_div/BInv [0]), .B(a[5]), .Y(\u_div/CryTmp[5][1] ) );
  OR2X1M U122 ( .A(\u_div/BInv [0]), .B(a[4]), .Y(\u_div/CryTmp[4][1] ) );
  MXI2XLM U123 ( .A(n59), .B(n5), .S0(quotient[1]), .Y(\u_div/PartRem[1][7] )
         );
  XNOR2XLM U124 ( .A(\u_div/BInv [0]), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  XNOR2XLM U125 ( .A(\u_div/BInv [0]), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  NAND2XLM U126 ( .A(n90), .B(\u_div/BInv [5]), .Y(n76) );
  INVX2M U127 ( .A(\u_div/SumTmp[1][0] ), .Y(n81) );
  INVX2M U128 ( .A(a[1]), .Y(n80) );
  CLKINVX1M U129 ( .A(b[4]), .Y(\u_div/BInv [4]) );
  AND3X6M U130 ( .A(\u_div/CryTmp[7][1] ), .B(\u_div/BInv [2]), .C(
        \u_div/BInv [1]), .Y(n84) );
  INVXLM U131 ( .A(b[6]), .Y(\u_div/BInv [6]) );
  NAND2XLM U132 ( .A(n85), .B(\u_div/BInv [2]), .Y(n64) );
  NAND2X12M U133 ( .A(n58), .B(\u_div/BInv [3]), .Y(n68) );
  MXI2X6M U134 ( .A(n80), .B(n81), .S0(n82), .Y(\u_div/PartRem[1][1] ) );
endmodule


module ALU_DATA_WIDTH8 ( CLK, RST, ALU_FUN, Enable, A, B, ALU_OUT, OUT_VALID
 );
  input [3:0] ALU_FUN;
  input [7:0] A;
  input [7:0] B;
  output [15:0] ALU_OUT;
  input CLK, RST, Enable;
  output OUT_VALID;
  wire   N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101, N102, N103,
         N104, N105, N106, N107, N108, N109, N110, N111, N112, N113, N114,
         N115, N116, N117, N118, N119, N120, N121, N122, N123, N124, N125,
         N126, N127, N128, N129, N130, N131, N132, N157, N158, N159, n31, n32,
         n33, n34, n36, n43, n44, n45, n46, n47, n48, n54, n55, n56, n60, n61,
         n62, n66, n67, n68, n72, n73, n74, n78, n79, n80, n83, n84, n85, n86,
         n87, n88, n89, n90, n92, n101, n103, n104, n106, n107, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n35, n37, n38, n39,
         n40, n41, n42, n49, n50, n51, n52, n53, n57, n58, n59, n63, n64, n65,
         n69, n70, n71, n75, n76, n77, n81, n82, n91, n93, n94, n95, n96, n97,
         n98, n99, n100, n102, n105, n108, n109, n110, n111, n112, n113, n114,
         n115, n116, n117, n118, n119, n120, n121, n122, n123, n124, n125,
         n126, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n158,
         n159, n160, n161, n162, n163, n164, n165, n166, n167, n168;
  wire   [15:0] ALU_OUT_comb;

  ALU_DATA_WIDTH8_DW01_sub_0 sub_48 ( .A({1'b0, n14, n13, n12, n11, n10, n9, 
        n8, A[0]}), .B({1'b0, B[7], n7, B[5:3], n3, B[1:0]}), .CI(1'b0), 
        .DIFF({N108, N107, N106, N105, N104, N103, N102, N101, N100}) );
  ALU_DATA_WIDTH8_DW01_add_0 add_43 ( .A({1'b0, n14, n13, n12, n11, n10, n9, 
        n8, A[0]}), .B({1'b0, B[7], n7, B[5:3], n3, B[1:0]}), .CI(1'b0), .SUM(
        {N99, N98, N97, N96, N95, N94, N93, N92, N91}) );
  ALU_DATA_WIDTH8_DW02_mult_0 mult_53 ( .A({n14, n13, n12, n11, n10, n9, n8, 
        A[0]}), .B({B[7], n7, B[5:3], n3, B[1:0]}), .TC(1'b0), .PRODUCT({N124, 
        N123, N122, N121, N120, N119, N118, N117, N116, N115, N114, N113, N112, 
        N111, N110, N109}) );
  ALU_DATA_WIDTH8_DW_div_uns_1 div_58 ( .a({n14, n13, n12, n11, n10, n9, n8, 
        A[0]}), .b({B[7], n7, B[5:3], n3, B[1:0]}), .quotient({N132, N131, 
        N130, N129, N128, N127, N126, N125}) );
  DFFRQX1M \ALU_OUT_reg[0]  ( .D(ALU_OUT_comb[0]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[0]) );
  DFFRQX2M \ALU_OUT_reg[15]  ( .D(ALU_OUT_comb[15]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[15]) );
  DFFRQX2M \ALU_OUT_reg[14]  ( .D(ALU_OUT_comb[14]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[14]) );
  DFFRQX2M \ALU_OUT_reg[13]  ( .D(ALU_OUT_comb[13]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[13]) );
  DFFRQX2M \ALU_OUT_reg[12]  ( .D(ALU_OUT_comb[12]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[12]) );
  DFFRQX2M \ALU_OUT_reg[11]  ( .D(ALU_OUT_comb[11]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[11]) );
  DFFRQX2M \ALU_OUT_reg[10]  ( .D(ALU_OUT_comb[10]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[10]) );
  DFFRQX2M \ALU_OUT_reg[9]  ( .D(ALU_OUT_comb[9]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[9]) );
  DFFRQX2M \ALU_OUT_reg[8]  ( .D(ALU_OUT_comb[8]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[8]) );
  DFFRQX2M \ALU_OUT_reg[7]  ( .D(ALU_OUT_comb[7]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[7]) );
  DFFRQX2M \ALU_OUT_reg[6]  ( .D(ALU_OUT_comb[6]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[6]) );
  DFFRQX2M \ALU_OUT_reg[5]  ( .D(ALU_OUT_comb[5]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[5]) );
  DFFRQX2M \ALU_OUT_reg[4]  ( .D(ALU_OUT_comb[4]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[4]) );
  DFFRQX2M \ALU_OUT_reg[3]  ( .D(ALU_OUT_comb[3]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[3]) );
  DFFRQX2M \ALU_OUT_reg[2]  ( .D(ALU_OUT_comb[2]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[2]) );
  DFFRQX2M OUT_VALID_reg ( .D(Enable), .CK(CLK), .RN(RST), .Q(OUT_VALID) );
  DFFRQX1M \ALU_OUT_reg[1]  ( .D(ALU_OUT_comb[1]), .CK(CLK), .RN(RST), .Q(
        ALU_OUT[1]) );
  BUFX2M U3 ( .A(A[2]), .Y(n9) );
  BUFX2M U4 ( .A(A[5]), .Y(n12) );
  BUFX4M U7 ( .A(B[2]), .Y(n3) );
  AND2X2M U8 ( .A(n103), .B(n95), .Y(n4) );
  BUFX2M U9 ( .A(A[6]), .Y(n13) );
  BUFX6M U10 ( .A(B[6]), .Y(n7) );
  BUFX4M U11 ( .A(A[7]), .Y(n14) );
  AOI21X1M U12 ( .A0(N101), .A1(n5), .B0(n20), .Y(n21) );
  AOI21XLM U13 ( .A0(n124), .A1(n123), .B0(B[1]), .Y(n125) );
  INVX2M U14 ( .A(n75), .Y(n117) );
  INVX2M U15 ( .A(n82), .Y(n115) );
  INVX2M U16 ( .A(n102), .Y(n59) );
  OAI2BB1X2M U17 ( .A0N(N124), .A1N(n31), .B0(n32), .Y(ALU_OUT_comb[15]) );
  OAI2BB1X2M U18 ( .A0N(N123), .A1N(n31), .B0(n32), .Y(ALU_OUT_comb[14]) );
  OAI2BB1X2M U19 ( .A0N(N122), .A1N(n31), .B0(n32), .Y(ALU_OUT_comb[13]) );
  OAI2BB1X2M U20 ( .A0N(N120), .A1N(n31), .B0(n32), .Y(ALU_OUT_comb[11]) );
  OAI2BB1X2M U21 ( .A0N(N121), .A1N(n31), .B0(n32), .Y(ALU_OUT_comb[12]) );
  OAI2BB1X2M U22 ( .A0N(N118), .A1N(n31), .B0(n32), .Y(ALU_OUT_comb[9]) );
  OAI2BB1X2M U23 ( .A0N(N119), .A1N(n31), .B0(n32), .Y(ALU_OUT_comb[10]) );
  OAI2BB1X2M U24 ( .A0N(n167), .A1N(n120), .B0(n101), .Y(n47) );
  OAI2BB1X2M U25 ( .A0N(n119), .A1N(n116), .B0(n101), .Y(n48) );
  OR2X2M U26 ( .A(n18), .B(n24), .Y(n82) );
  OR2X2M U27 ( .A(n107), .B(n16), .Y(n75) );
  INVX2M U28 ( .A(n107), .Y(n167) );
  INVX2M U29 ( .A(n46), .Y(n81) );
  INVX2M U30 ( .A(n24), .Y(n116) );
  INVX2M U31 ( .A(n16), .Y(n119) );
  INVX2M U32 ( .A(n18), .Y(n120) );
  NAND3BX2M U33 ( .AN(n121), .B(n120), .C(n19), .Y(n102) );
  NOR2BX2M U34 ( .AN(n118), .B(n168), .Y(n31) );
  INVX2M U35 ( .A(n15), .Y(n118) );
  NAND3BX2M U36 ( .AN(n121), .B(n119), .C(n19), .Y(n15) );
  NOR2X2M U37 ( .A(n17), .B(n18), .Y(n5) );
  INVX2M U38 ( .A(n70), .Y(n114) );
  NOR2X2M U39 ( .A(n16), .B(n17), .Y(n6) );
  INVX2M U40 ( .A(n106), .Y(n17) );
  NOR2X2M U41 ( .A(n110), .B(n109), .Y(n111) );
  NOR2X2M U42 ( .A(n97), .B(n96), .Y(n112) );
  AOI31X2M U43 ( .A0(N158), .A1(ALU_FUN[3]), .A2(n89), .B0(n90), .Y(n88) );
  NOR3X2M U44 ( .A(n122), .B(ALU_FUN[2]), .C(n121), .Y(n89) );
  NAND2X2M U45 ( .A(Enable), .B(n156), .Y(n32) );
  NOR2X2M U46 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n106) );
  AND3X2M U47 ( .A(n106), .B(n122), .C(ALU_FUN[3]), .Y(n46) );
  NAND3BX2M U48 ( .AN(n122), .B(ALU_FUN[3]), .C(n116), .Y(n70) );
  OR2X2M U49 ( .A(n123), .B(n70), .Y(n98) );
  INVX2M U50 ( .A(ALU_FUN[0]), .Y(n122) );
  NAND2X2M U51 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n107) );
  OR2X2M U52 ( .A(ALU_FUN[0]), .B(ALU_FUN[3]), .Y(n16) );
  OR2X2M U53 ( .A(ALU_FUN[3]), .B(n122), .Y(n18) );
  INVX2M U54 ( .A(ALU_FUN[2]), .Y(n19) );
  OR2X2M U55 ( .A(ALU_FUN[1]), .B(n19), .Y(n24) );
  NAND3X2M U56 ( .A(n106), .B(ALU_FUN[0]), .C(ALU_FUN[3]), .Y(n101) );
  AND4X2M U57 ( .A(N159), .B(n116), .C(ALU_FUN[3]), .D(n122), .Y(n90) );
  AO22X1M U58 ( .A0(N97), .A1(n6), .B0(n161), .B1(n117), .Y(n52) );
  INVX2M U59 ( .A(Enable), .Y(n168) );
  NOR3X2M U60 ( .A(n121), .B(ALU_FUN[2]), .C(ALU_FUN[0]), .Y(n104) );
  NAND3X2M U61 ( .A(n167), .B(n122), .C(ALU_FUN[3]), .Y(n36) );
  INVX2M U62 ( .A(ALU_FUN[1]), .Y(n121) );
  INVX2M U63 ( .A(n108), .Y(n97) );
  AOI31X2M U64 ( .A0(n23), .A1(n22), .A2(n21), .B0(n168), .Y(ALU_OUT_comb[1])
         );
  AOI22X1M U65 ( .A0(N92), .A1(n6), .B0(N110), .B1(n118), .Y(n23) );
  MX2X2M U66 ( .A(n75), .B(n82), .S0(n8), .Y(n22) );
  AOI31X2M U67 ( .A0(n28), .A1(n27), .A2(n26), .B0(n168), .Y(ALU_OUT_comb[2])
         );
  AOI22X1M U68 ( .A0(N102), .A1(n5), .B0(n9), .B1(n115), .Y(n27) );
  AOI211X2M U69 ( .A0(N111), .A1(n118), .B0(n25), .C0(n78), .Y(n26) );
  AOI22XLM U70 ( .A0(n10), .A1(n114), .B0(N127), .B1(n59), .Y(n28) );
  AOI31X2M U71 ( .A0(n37), .A1(n35), .A2(n30), .B0(n168), .Y(ALU_OUT_comb[3])
         );
  AOI22X1M U72 ( .A0(N103), .A1(n5), .B0(n10), .B1(n115), .Y(n35) );
  AOI211X2M U73 ( .A0(N112), .A1(n118), .B0(n29), .C0(n72), .Y(n30) );
  AOI22XLM U74 ( .A0(n11), .A1(n114), .B0(N128), .B1(n59), .Y(n37) );
  AOI31X2M U75 ( .A0(n41), .A1(n40), .A2(n39), .B0(n168), .Y(ALU_OUT_comb[4])
         );
  AOI22X1M U76 ( .A0(N104), .A1(n5), .B0(n11), .B1(n115), .Y(n40) );
  AOI211X2M U77 ( .A0(N113), .A1(n118), .B0(n38), .C0(n66), .Y(n39) );
  AOI22X1M U78 ( .A0(N106), .A1(n5), .B0(n13), .B1(n115), .Y(n57) );
  AOI211X2M U79 ( .A0(N115), .A1(n118), .B0(n52), .C0(n54), .Y(n53) );
  AOI31X2M U80 ( .A0(n65), .A1(n64), .A2(n63), .B0(n168), .Y(ALU_OUT_comb[7])
         );
  OA22X2M U81 ( .A0(n82), .A1(n160), .B0(n75), .B1(n14), .Y(n64) );
  AOI22X1M U82 ( .A0(N132), .A1(n59), .B0(N107), .B1(n5), .Y(n65) );
  AOI221XLM U83 ( .A0(N98), .A1(n6), .B0(N116), .B1(n118), .C0(n43), .Y(n63)
         );
  AOI21X2M U84 ( .A0(n33), .A1(n34), .B0(n168), .Y(ALU_OUT_comb[8]) );
  AOI21X2M U85 ( .A0(N99), .A1(n6), .B0(n156), .Y(n33) );
  AOI2BB2XLM U86 ( .B0(N117), .B1(n118), .A0N(n160), .A1N(n36), .Y(n34) );
  AOI221XLM U87 ( .A0(n46), .A1(n161), .B0(n13), .B1(n48), .C0(n115), .Y(n55)
         );
  AOI221XLM U88 ( .A0(n13), .A1(n46), .B0(n47), .B1(n161), .C0(n117), .Y(n56)
         );
  AOI221XLM U89 ( .A0(n46), .A1(n123), .B0(n8), .B1(n48), .C0(n115), .Y(n86)
         );
  AOI221XLM U90 ( .A0(n8), .A1(n46), .B0(n47), .B1(n123), .C0(n117), .Y(n87)
         );
  NAND4X2M U91 ( .A(n102), .B(n100), .C(n99), .D(n98), .Y(n110) );
  AOI31X2M U92 ( .A0(n51), .A1(n50), .A2(n49), .B0(n168), .Y(ALU_OUT_comb[5])
         );
  AOI22X1M U93 ( .A0(N105), .A1(n5), .B0(n12), .B1(n115), .Y(n50) );
  AOI22XLM U94 ( .A0(n13), .A1(n114), .B0(N130), .B1(n59), .Y(n51) );
  AOI211X2M U95 ( .A0(N114), .A1(n118), .B0(n42), .C0(n60), .Y(n49) );
  NAND3X2M U96 ( .A(n99), .B(n105), .C(n100), .Y(n69) );
  INVX2M U97 ( .A(n92), .Y(n156) );
  AOI211X2M U98 ( .A0(N108), .A1(n5), .B0(n117), .C0(n47), .Y(n92) );
  NAND3X2M U99 ( .A(n108), .B(n4), .C(n105), .Y(n109) );
  NAND2X2M U100 ( .A(n98), .B(n4), .Y(n96) );
  INVX2M U101 ( .A(n8), .Y(n123) );
  AO22X1M U102 ( .A0(N96), .A1(n6), .B0(n162), .B1(n117), .Y(n42) );
  NAND2X2M U103 ( .A(N109), .B(n118), .Y(n108) );
  NAND2X2M U104 ( .A(N91), .B(n6), .Y(n105) );
  AO22X1M U105 ( .A0(N93), .A1(n6), .B0(n165), .B1(n117), .Y(n25) );
  AO22X1M U106 ( .A0(N94), .A1(n6), .B0(n164), .B1(n117), .Y(n29) );
  AO22X1M U107 ( .A0(N95), .A1(n6), .B0(n163), .B1(n117), .Y(n38) );
  INVX2M U108 ( .A(n13), .Y(n161) );
  INVX2M U109 ( .A(n10), .Y(n164) );
  INVX2M U110 ( .A(n11), .Y(n163) );
  INVX2M U111 ( .A(n9), .Y(n165) );
  INVX2M U112 ( .A(n12), .Y(n162) );
  BUFX2M U113 ( .A(A[4]), .Y(n11) );
  OAI2BB1XLM U114 ( .A0N(N126), .A1N(n59), .B0(n83), .Y(n20) );
  AOI211X2M U115 ( .A0(n9), .A1(n114), .B0(n84), .C0(n85), .Y(n83) );
  OAI2B2X1M U116 ( .A1N(B[1]), .A0(n86), .B0(n36), .B1(n166), .Y(n85) );
  OAI21XLM U117 ( .A0(B[1]), .A1(n87), .B0(n88), .Y(n84) );
  BUFX2M U118 ( .A(A[3]), .Y(n10) );
  BUFX2M U119 ( .A(A[1]), .Y(n8) );
  OAI222XLM U120 ( .A0(n79), .A1(n152), .B0(n3), .B1(n80), .C0(n36), .C1(n123), 
        .Y(n78) );
  AOI221XLM U121 ( .A0(n9), .A1(n46), .B0(n47), .B1(n165), .C0(n117), .Y(n80)
         );
  AOI221XLM U122 ( .A0(n46), .A1(n165), .B0(n9), .B1(n48), .C0(n115), .Y(n79)
         );
  OAI222XLM U123 ( .A0(n73), .A1(n154), .B0(B[3]), .B1(n74), .C0(n36), .C1(
        n165), .Y(n72) );
  AOI221XLM U124 ( .A0(n10), .A1(n46), .B0(n47), .B1(n164), .C0(n117), .Y(n74)
         );
  AOI221XLM U125 ( .A0(n46), .A1(n164), .B0(n10), .B1(n48), .C0(n115), .Y(n73)
         );
  OAI222XLM U126 ( .A0(n67), .A1(n159), .B0(B[4]), .B1(n68), .C0(n36), .C1(
        n164), .Y(n66) );
  INVXLM U127 ( .A(B[4]), .Y(n159) );
  AOI221XLM U128 ( .A0(n11), .A1(n46), .B0(n47), .B1(n163), .C0(n117), .Y(n68)
         );
  AOI221XLM U129 ( .A0(n46), .A1(n163), .B0(n11), .B1(n48), .C0(n115), .Y(n67)
         );
  OAI222XLM U130 ( .A0(n61), .A1(n158), .B0(B[5]), .B1(n62), .C0(n36), .C1(
        n163), .Y(n60) );
  INVXLM U131 ( .A(B[5]), .Y(n158) );
  AOI221XLM U132 ( .A0(n12), .A1(n46), .B0(n47), .B1(n162), .C0(n117), .Y(n62)
         );
  AOI221XLM U133 ( .A0(n46), .A1(n162), .B0(n12), .B1(n48), .C0(n115), .Y(n61)
         );
  INVX2M U134 ( .A(n124), .Y(n151) );
  AND2X2M U135 ( .A(n76), .B(n75), .Y(n94) );
  INVX2M U136 ( .A(n47), .Y(n71) );
  INVX2M U137 ( .A(n135), .Y(n153) );
  AOI31X2M U138 ( .A0(N157), .A1(ALU_FUN[3]), .A2(n104), .B0(n90), .Y(n103) );
  MX2X2M U139 ( .A(n94), .B(n93), .S0(A[0]), .Y(n95) );
  INVXLM U140 ( .A(n3), .Y(n152) );
  INVXLM U141 ( .A(B[3]), .Y(n154) );
  AND2X2M U142 ( .A(n91), .B(n82), .Y(n93) );
  INVX2M U143 ( .A(n48), .Y(n77) );
  NAND2X2M U144 ( .A(N100), .B(n5), .Y(n99) );
  INVX2M U145 ( .A(A[0]), .Y(n166) );
  INVXLM U146 ( .A(n7), .Y(n155) );
  NOR2X4M U147 ( .A(N125), .B(n69), .Y(n113) );
  MX2XLM U148 ( .A(n75), .B(n82), .S0(B[0]), .Y(n100) );
  MX2XLM U149 ( .A(n71), .B(n81), .S0(B[0]), .Y(n76) );
  MX2XLM U150 ( .A(n81), .B(n77), .S0(B[0]), .Y(n91) );
  INVXLM U151 ( .A(B[0]), .Y(n150) );
  INVXLM U152 ( .A(B[7]), .Y(n157) );
  OAI222XLM U153 ( .A0(n55), .A1(n155), .B0(n7), .B1(n56), .C0(n36), .C1(n162), 
        .Y(n54) );
  AOI32XLM U154 ( .A0(n130), .A1(n140), .A2(n143), .B0(n7), .B1(n161), .Y(n131) );
  XNOR2XLM U155 ( .A(n13), .B(n7), .Y(n143) );
  AOI31X2M U156 ( .A0(n58), .A1(n57), .A2(n53), .B0(n168), .Y(ALU_OUT_comb[6])
         );
  INVXLM U157 ( .A(n14), .Y(n160) );
  AOI22XLM U158 ( .A0(n14), .A1(n114), .B0(N131), .B1(n59), .Y(n58) );
  AOI221XLM U159 ( .A0(n46), .A1(n160), .B0(n14), .B1(n48), .C0(n115), .Y(n44)
         );
  AOI221XLM U160 ( .A0(n46), .A1(n14), .B0(n47), .B1(n160), .C0(n117), .Y(n45)
         );
  NAND2XLM U161 ( .A(B[7]), .B(n160), .Y(n147) );
  AOI22XLM U162 ( .A0(n12), .A1(n114), .B0(N129), .B1(n59), .Y(n41) );
  OAI222XLM U163 ( .A0(n44), .A1(n157), .B0(B[7]), .B1(n45), .C0(n36), .C1(
        n161), .Y(n43) );
  NOR2XLM U164 ( .A(n160), .B(B[7]), .Y(n146) );
  AOI211X2M U165 ( .A0(n113), .A1(n112), .B0(n111), .C0(n168), .Y(
        ALU_OUT_comb[0]) );
  NAND2BX1M U166 ( .AN(B[4]), .B(n11), .Y(n139) );
  NAND2BX1M U167 ( .AN(n11), .B(B[4]), .Y(n128) );
  CLKNAND2X2M U168 ( .A(n139), .B(n128), .Y(n141) );
  NOR2X1M U169 ( .A(n154), .B(n10), .Y(n136) );
  NOR2X1M U170 ( .A(n152), .B(n9), .Y(n127) );
  NOR2X1M U171 ( .A(n150), .B(A[0]), .Y(n124) );
  CLKNAND2X2M U172 ( .A(n9), .B(n152), .Y(n138) );
  NAND2BX1M U173 ( .AN(n127), .B(n138), .Y(n133) );
  AOI211X1M U174 ( .A0(n8), .A1(n151), .B0(n133), .C0(n125), .Y(n126) );
  CLKNAND2X2M U175 ( .A(n10), .B(n154), .Y(n137) );
  OAI31X1M U176 ( .A0(n136), .A1(n127), .A2(n126), .B0(n137), .Y(n129) );
  NAND2BX1M U177 ( .AN(n12), .B(B[5]), .Y(n144) );
  OAI211X1M U178 ( .A0(n141), .A1(n129), .B0(n128), .C0(n144), .Y(n130) );
  NAND2BX1M U179 ( .AN(B[5]), .B(n12), .Y(n140) );
  OAI21X1M U180 ( .A0(n146), .A1(n131), .B0(n147), .Y(N159) );
  CLKNAND2X2M U181 ( .A(A[0]), .B(n150), .Y(n134) );
  OA21X1M U182 ( .A0(n134), .A1(n123), .B0(B[1]), .Y(n132) );
  AOI211X1M U183 ( .A0(n134), .A1(n123), .B0(n133), .C0(n132), .Y(n135) );
  AOI31X1M U184 ( .A0(n153), .A1(n138), .A2(n137), .B0(n136), .Y(n142) );
  OAI2B11X1M U185 ( .A1N(n142), .A0(n141), .B0(n140), .C0(n139), .Y(n145) );
  AOI32X1M U186 ( .A0(n145), .A1(n144), .A2(n143), .B0(n13), .B1(n155), .Y(
        n148) );
  AOI2B1X1M U187 ( .A1N(n148), .A0(n147), .B0(n146), .Y(n149) );
  CLKINVX1M U188 ( .A(n149), .Y(N158) );
  NOR2X1M U189 ( .A(N159), .B(N158), .Y(N157) );
endmodule


module FIFO_Mem_DATA_WIDTH8_DEPTH_width8_Adrr_width3 ( CLK, RST, WR_DATA, 
        w_inc, w_full, w_addr, r_addr, R_DATA );
  input [7:0] WR_DATA;
  input [2:0] w_addr;
  input [2:0] r_addr;
  output [7:0] R_DATA;
  input CLK, RST, w_inc, w_full;
  wire   N10, N11, N12, \mem[7][7] , \mem[7][6] , \mem[7][5] , \mem[7][4] ,
         \mem[7][3] , \mem[7][2] , \mem[7][1] , \mem[7][0] , \mem[6][7] ,
         \mem[6][6] , \mem[6][5] , \mem[6][4] , \mem[6][3] , \mem[6][2] ,
         \mem[6][1] , \mem[6][0] , \mem[5][7] , \mem[5][6] , \mem[5][5] ,
         \mem[5][4] , \mem[5][3] , \mem[5][2] , \mem[5][1] , \mem[5][0] ,
         \mem[4][7] , \mem[4][6] , \mem[4][5] , \mem[4][4] , \mem[4][3] ,
         \mem[4][2] , \mem[4][1] , \mem[4][0] , \mem[3][7] , \mem[3][6] ,
         \mem[3][5] , \mem[3][4] , \mem[3][3] , \mem[3][2] , \mem[3][1] ,
         \mem[3][0] , \mem[2][7] , \mem[2][6] , \mem[2][5] , \mem[2][4] ,
         \mem[2][3] , \mem[2][2] , \mem[2][1] , \mem[2][0] , \mem[1][7] ,
         \mem[1][6] , \mem[1][5] , \mem[1][4] , \mem[1][3] , \mem[1][2] ,
         \mem[1][1] , \mem[1][0] , \mem[0][7] , \mem[0][6] , \mem[0][5] ,
         \mem[0][4] , \mem[0][3] , \mem[0][2] , \mem[0][1] , \mem[0][0] , n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n86, n87,
         n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100,
         n101, n102, n103, n104, n105, n106, n107, n108, n109, n110, n111,
         n112, n113, n114, n115;
  assign N10 = r_addr[0];
  assign N11 = r_addr[1];
  assign N12 = r_addr[2];

  DFFRQX2M \mem_reg[5][7]  ( .D(n69), .CK(CLK), .RN(n102), .Q(\mem[5][7] ) );
  DFFRQX2M \mem_reg[5][6]  ( .D(n68), .CK(CLK), .RN(n102), .Q(\mem[5][6] ) );
  DFFRQX2M \mem_reg[5][5]  ( .D(n67), .CK(CLK), .RN(n102), .Q(\mem[5][5] ) );
  DFFRQX2M \mem_reg[5][4]  ( .D(n66), .CK(CLK), .RN(n102), .Q(\mem[5][4] ) );
  DFFRQX2M \mem_reg[5][3]  ( .D(n65), .CK(CLK), .RN(n102), .Q(\mem[5][3] ) );
  DFFRQX2M \mem_reg[5][2]  ( .D(n64), .CK(CLK), .RN(n102), .Q(\mem[5][2] ) );
  DFFRQX2M \mem_reg[5][1]  ( .D(n63), .CK(CLK), .RN(n102), .Q(\mem[5][1] ) );
  DFFRQX2M \mem_reg[5][0]  ( .D(n62), .CK(CLK), .RN(n102), .Q(\mem[5][0] ) );
  DFFRQX2M \mem_reg[1][7]  ( .D(n37), .CK(CLK), .RN(n104), .Q(\mem[1][7] ) );
  DFFRQX2M \mem_reg[1][6]  ( .D(n36), .CK(CLK), .RN(n104), .Q(\mem[1][6] ) );
  DFFRQX2M \mem_reg[1][5]  ( .D(n35), .CK(CLK), .RN(n104), .Q(\mem[1][5] ) );
  DFFRQX2M \mem_reg[1][4]  ( .D(n34), .CK(CLK), .RN(n104), .Q(\mem[1][4] ) );
  DFFRQX2M \mem_reg[1][3]  ( .D(n33), .CK(CLK), .RN(n105), .Q(\mem[1][3] ) );
  DFFRQX2M \mem_reg[1][2]  ( .D(n32), .CK(CLK), .RN(n105), .Q(\mem[1][2] ) );
  DFFRQX2M \mem_reg[1][1]  ( .D(n31), .CK(CLK), .RN(n105), .Q(\mem[1][1] ) );
  DFFRQX2M \mem_reg[1][0]  ( .D(n30), .CK(CLK), .RN(n105), .Q(\mem[1][0] ) );
  DFFRQX2M \mem_reg[7][7]  ( .D(n85), .CK(CLK), .RN(n101), .Q(\mem[7][7] ) );
  DFFRQX2M \mem_reg[7][6]  ( .D(n84), .CK(CLK), .RN(n101), .Q(\mem[7][6] ) );
  DFFRQX2M \mem_reg[7][5]  ( .D(n83), .CK(CLK), .RN(n101), .Q(\mem[7][5] ) );
  DFFRQX2M \mem_reg[7][4]  ( .D(n82), .CK(CLK), .RN(n101), .Q(\mem[7][4] ) );
  DFFRQX2M \mem_reg[7][3]  ( .D(n81), .CK(CLK), .RN(n101), .Q(\mem[7][3] ) );
  DFFRQX2M \mem_reg[7][2]  ( .D(n80), .CK(CLK), .RN(n101), .Q(\mem[7][2] ) );
  DFFRQX2M \mem_reg[7][1]  ( .D(n79), .CK(CLK), .RN(n101), .Q(\mem[7][1] ) );
  DFFRQX2M \mem_reg[7][0]  ( .D(n78), .CK(CLK), .RN(n101), .Q(\mem[7][0] ) );
  DFFRQX2M \mem_reg[3][7]  ( .D(n53), .CK(CLK), .RN(n103), .Q(\mem[3][7] ) );
  DFFRQX2M \mem_reg[3][6]  ( .D(n52), .CK(CLK), .RN(n103), .Q(\mem[3][6] ) );
  DFFRQX2M \mem_reg[3][5]  ( .D(n51), .CK(CLK), .RN(n103), .Q(\mem[3][5] ) );
  DFFRQX2M \mem_reg[3][4]  ( .D(n50), .CK(CLK), .RN(n103), .Q(\mem[3][4] ) );
  DFFRQX2M \mem_reg[3][3]  ( .D(n49), .CK(CLK), .RN(n103), .Q(\mem[3][3] ) );
  DFFRQX2M \mem_reg[3][2]  ( .D(n48), .CK(CLK), .RN(n103), .Q(\mem[3][2] ) );
  DFFRQX2M \mem_reg[3][1]  ( .D(n47), .CK(CLK), .RN(n103), .Q(\mem[3][1] ) );
  DFFRQX2M \mem_reg[3][0]  ( .D(n46), .CK(CLK), .RN(n104), .Q(\mem[3][0] ) );
  DFFRQX2M \mem_reg[6][7]  ( .D(n77), .CK(CLK), .RN(n101), .Q(\mem[6][7] ) );
  DFFRQX2M \mem_reg[6][6]  ( .D(n76), .CK(CLK), .RN(n101), .Q(\mem[6][6] ) );
  DFFRQX2M \mem_reg[6][5]  ( .D(n75), .CK(CLK), .RN(n101), .Q(\mem[6][5] ) );
  DFFRQX2M \mem_reg[6][4]  ( .D(n74), .CK(CLK), .RN(n101), .Q(\mem[6][4] ) );
  DFFRQX2M \mem_reg[6][3]  ( .D(n73), .CK(CLK), .RN(n101), .Q(\mem[6][3] ) );
  DFFRQX2M \mem_reg[6][2]  ( .D(n72), .CK(CLK), .RN(n102), .Q(\mem[6][2] ) );
  DFFRQX2M \mem_reg[6][1]  ( .D(n71), .CK(CLK), .RN(n102), .Q(\mem[6][1] ) );
  DFFRQX2M \mem_reg[6][0]  ( .D(n70), .CK(CLK), .RN(n102), .Q(\mem[6][0] ) );
  DFFRQX2M \mem_reg[2][7]  ( .D(n45), .CK(CLK), .RN(n104), .Q(\mem[2][7] ) );
  DFFRQX2M \mem_reg[2][6]  ( .D(n44), .CK(CLK), .RN(n104), .Q(\mem[2][6] ) );
  DFFRQX2M \mem_reg[2][5]  ( .D(n43), .CK(CLK), .RN(n104), .Q(\mem[2][5] ) );
  DFFRQX2M \mem_reg[2][4]  ( .D(n42), .CK(CLK), .RN(n104), .Q(\mem[2][4] ) );
  DFFRQX2M \mem_reg[2][3]  ( .D(n41), .CK(CLK), .RN(n104), .Q(\mem[2][3] ) );
  DFFRQX2M \mem_reg[2][2]  ( .D(n40), .CK(CLK), .RN(n104), .Q(\mem[2][2] ) );
  DFFRQX2M \mem_reg[2][1]  ( .D(n39), .CK(CLK), .RN(n104), .Q(\mem[2][1] ) );
  DFFRQX2M \mem_reg[2][0]  ( .D(n38), .CK(CLK), .RN(n104), .Q(\mem[2][0] ) );
  DFFRQX2M \mem_reg[4][7]  ( .D(n61), .CK(CLK), .RN(n102), .Q(\mem[4][7] ) );
  DFFRQX2M \mem_reg[4][6]  ( .D(n60), .CK(CLK), .RN(n102), .Q(\mem[4][6] ) );
  DFFRQX2M \mem_reg[4][5]  ( .D(n59), .CK(CLK), .RN(n103), .Q(\mem[4][5] ) );
  DFFRQX2M \mem_reg[4][4]  ( .D(n58), .CK(CLK), .RN(n103), .Q(\mem[4][4] ) );
  DFFRQX2M \mem_reg[4][3]  ( .D(n57), .CK(CLK), .RN(n103), .Q(\mem[4][3] ) );
  DFFRQX2M \mem_reg[4][2]  ( .D(n56), .CK(CLK), .RN(n103), .Q(\mem[4][2] ) );
  DFFRQX2M \mem_reg[4][1]  ( .D(n55), .CK(CLK), .RN(n103), .Q(\mem[4][1] ) );
  DFFRQX2M \mem_reg[4][0]  ( .D(n54), .CK(CLK), .RN(n103), .Q(\mem[4][0] ) );
  DFFRQX2M \mem_reg[0][7]  ( .D(n29), .CK(CLK), .RN(n105), .Q(\mem[0][7] ) );
  DFFRQX2M \mem_reg[0][6]  ( .D(n28), .CK(CLK), .RN(n105), .Q(\mem[0][6] ) );
  DFFRQX2M \mem_reg[0][5]  ( .D(n27), .CK(CLK), .RN(n105), .Q(\mem[0][5] ) );
  DFFRQX2M \mem_reg[0][4]  ( .D(n26), .CK(CLK), .RN(n105), .Q(\mem[0][4] ) );
  DFFRQX2M \mem_reg[0][3]  ( .D(n25), .CK(CLK), .RN(n105), .Q(\mem[0][3] ) );
  DFFRQX2M \mem_reg[0][2]  ( .D(n24), .CK(CLK), .RN(n105), .Q(\mem[0][2] ) );
  DFFRQX2M \mem_reg[0][1]  ( .D(n23), .CK(CLK), .RN(n105), .Q(\mem[0][1] ) );
  DFFRQX2M \mem_reg[0][0]  ( .D(n22), .CK(CLK), .RN(n105), .Q(\mem[0][0] ) );
  BUFX2M U2 ( .A(n13), .Y(n98) );
  BUFX2M U3 ( .A(n14), .Y(n97) );
  BUFX2M U4 ( .A(n15), .Y(n96) );
  BUFX2M U5 ( .A(n19), .Y(n95) );
  BUFX2M U6 ( .A(n20), .Y(n94) );
  BUFX2M U7 ( .A(n21), .Y(n93) );
  BUFX2M U8 ( .A(n99), .Y(n103) );
  BUFX2M U9 ( .A(n99), .Y(n102) );
  BUFX2M U10 ( .A(n99), .Y(n101) );
  BUFX2M U11 ( .A(n100), .Y(n104) );
  BUFX2M U12 ( .A(n100), .Y(n105) );
  NOR2BX2M U13 ( .AN(w_inc), .B(w_full), .Y(n16) );
  BUFX2M U14 ( .A(RST), .Y(n99) );
  BUFX2M U15 ( .A(RST), .Y(n100) );
  NAND3X2M U16 ( .A(n114), .B(n115), .C(n18), .Y(n17) );
  NAND3X2M U17 ( .A(n114), .B(n115), .C(n12), .Y(n11) );
  NOR2BX2M U18 ( .AN(n16), .B(w_addr[2]), .Y(n12) );
  OAI2BB2X1M U19 ( .B0(n11), .B1(n113), .A0N(\mem[0][0] ), .A1N(n11), .Y(n22)
         );
  OAI2BB2X1M U20 ( .B0(n11), .B1(n112), .A0N(\mem[0][1] ), .A1N(n11), .Y(n23)
         );
  OAI2BB2X1M U21 ( .B0(n11), .B1(n111), .A0N(\mem[0][2] ), .A1N(n11), .Y(n24)
         );
  OAI2BB2X1M U22 ( .B0(n11), .B1(n110), .A0N(\mem[0][3] ), .A1N(n11), .Y(n25)
         );
  OAI2BB2X1M U23 ( .B0(n11), .B1(n109), .A0N(\mem[0][4] ), .A1N(n11), .Y(n26)
         );
  OAI2BB2X1M U24 ( .B0(n11), .B1(n108), .A0N(\mem[0][5] ), .A1N(n11), .Y(n27)
         );
  OAI2BB2X1M U25 ( .B0(n11), .B1(n107), .A0N(\mem[0][6] ), .A1N(n11), .Y(n28)
         );
  OAI2BB2X1M U26 ( .B0(n11), .B1(n106), .A0N(\mem[0][7] ), .A1N(n11), .Y(n29)
         );
  OAI2BB2X1M U27 ( .B0(n113), .B1(n17), .A0N(\mem[4][0] ), .A1N(n17), .Y(n54)
         );
  OAI2BB2X1M U28 ( .B0(n112), .B1(n17), .A0N(\mem[4][1] ), .A1N(n17), .Y(n55)
         );
  OAI2BB2X1M U29 ( .B0(n111), .B1(n17), .A0N(\mem[4][2] ), .A1N(n17), .Y(n56)
         );
  OAI2BB2X1M U30 ( .B0(n110), .B1(n17), .A0N(\mem[4][3] ), .A1N(n17), .Y(n57)
         );
  OAI2BB2X1M U31 ( .B0(n109), .B1(n17), .A0N(\mem[4][4] ), .A1N(n17), .Y(n58)
         );
  OAI2BB2X1M U32 ( .B0(n108), .B1(n17), .A0N(\mem[4][5] ), .A1N(n17), .Y(n59)
         );
  OAI2BB2X1M U33 ( .B0(n107), .B1(n17), .A0N(\mem[4][6] ), .A1N(n17), .Y(n60)
         );
  OAI2BB2X1M U34 ( .B0(n106), .B1(n17), .A0N(\mem[4][7] ), .A1N(n17), .Y(n61)
         );
  INVX2M U35 ( .A(WR_DATA[0]), .Y(n113) );
  INVX2M U36 ( .A(WR_DATA[1]), .Y(n112) );
  INVX2M U37 ( .A(WR_DATA[2]), .Y(n111) );
  INVX2M U38 ( .A(WR_DATA[3]), .Y(n110) );
  INVX2M U39 ( .A(WR_DATA[4]), .Y(n109) );
  INVX2M U40 ( .A(WR_DATA[5]), .Y(n108) );
  INVX2M U41 ( .A(WR_DATA[6]), .Y(n107) );
  INVX2M U42 ( .A(WR_DATA[7]), .Y(n106) );
  OAI2BB2X1M U43 ( .B0(n113), .B1(n98), .A0N(\mem[1][0] ), .A1N(n98), .Y(n30)
         );
  OAI2BB2X1M U44 ( .B0(n112), .B1(n98), .A0N(\mem[1][1] ), .A1N(n98), .Y(n31)
         );
  OAI2BB2X1M U45 ( .B0(n111), .B1(n98), .A0N(\mem[1][2] ), .A1N(n98), .Y(n32)
         );
  OAI2BB2X1M U46 ( .B0(n110), .B1(n98), .A0N(\mem[1][3] ), .A1N(n98), .Y(n33)
         );
  OAI2BB2X1M U47 ( .B0(n109), .B1(n98), .A0N(\mem[1][4] ), .A1N(n98), .Y(n34)
         );
  OAI2BB2X1M U48 ( .B0(n108), .B1(n98), .A0N(\mem[1][5] ), .A1N(n98), .Y(n35)
         );
  OAI2BB2X1M U49 ( .B0(n107), .B1(n98), .A0N(\mem[1][6] ), .A1N(n98), .Y(n36)
         );
  OAI2BB2X1M U50 ( .B0(n106), .B1(n98), .A0N(\mem[1][7] ), .A1N(n98), .Y(n37)
         );
  OAI2BB2X1M U51 ( .B0(n113), .B1(n97), .A0N(\mem[2][0] ), .A1N(n97), .Y(n38)
         );
  OAI2BB2X1M U52 ( .B0(n112), .B1(n97), .A0N(\mem[2][1] ), .A1N(n97), .Y(n39)
         );
  OAI2BB2X1M U53 ( .B0(n111), .B1(n97), .A0N(\mem[2][2] ), .A1N(n97), .Y(n40)
         );
  OAI2BB2X1M U54 ( .B0(n110), .B1(n97), .A0N(\mem[2][3] ), .A1N(n97), .Y(n41)
         );
  OAI2BB2X1M U55 ( .B0(n109), .B1(n97), .A0N(\mem[2][4] ), .A1N(n97), .Y(n42)
         );
  OAI2BB2X1M U56 ( .B0(n108), .B1(n97), .A0N(\mem[2][5] ), .A1N(n97), .Y(n43)
         );
  OAI2BB2X1M U57 ( .B0(n107), .B1(n97), .A0N(\mem[2][6] ), .A1N(n97), .Y(n44)
         );
  OAI2BB2X1M U58 ( .B0(n106), .B1(n97), .A0N(\mem[2][7] ), .A1N(n97), .Y(n45)
         );
  OAI2BB2X1M U59 ( .B0(n113), .B1(n96), .A0N(\mem[3][0] ), .A1N(n96), .Y(n46)
         );
  OAI2BB2X1M U60 ( .B0(n112), .B1(n96), .A0N(\mem[3][1] ), .A1N(n96), .Y(n47)
         );
  OAI2BB2X1M U61 ( .B0(n111), .B1(n96), .A0N(\mem[3][2] ), .A1N(n96), .Y(n48)
         );
  OAI2BB2X1M U62 ( .B0(n110), .B1(n96), .A0N(\mem[3][3] ), .A1N(n96), .Y(n49)
         );
  OAI2BB2X1M U63 ( .B0(n109), .B1(n96), .A0N(\mem[3][4] ), .A1N(n96), .Y(n50)
         );
  OAI2BB2X1M U64 ( .B0(n108), .B1(n96), .A0N(\mem[3][5] ), .A1N(n96), .Y(n51)
         );
  OAI2BB2X1M U65 ( .B0(n107), .B1(n96), .A0N(\mem[3][6] ), .A1N(n96), .Y(n52)
         );
  OAI2BB2X1M U66 ( .B0(n106), .B1(n96), .A0N(\mem[3][7] ), .A1N(n96), .Y(n53)
         );
  OAI2BB2X1M U67 ( .B0(n113), .B1(n95), .A0N(\mem[5][0] ), .A1N(n95), .Y(n62)
         );
  OAI2BB2X1M U68 ( .B0(n112), .B1(n95), .A0N(\mem[5][1] ), .A1N(n95), .Y(n63)
         );
  OAI2BB2X1M U69 ( .B0(n111), .B1(n95), .A0N(\mem[5][2] ), .A1N(n95), .Y(n64)
         );
  OAI2BB2X1M U70 ( .B0(n110), .B1(n95), .A0N(\mem[5][3] ), .A1N(n95), .Y(n65)
         );
  OAI2BB2X1M U71 ( .B0(n109), .B1(n95), .A0N(\mem[5][4] ), .A1N(n95), .Y(n66)
         );
  OAI2BB2X1M U72 ( .B0(n108), .B1(n95), .A0N(\mem[5][5] ), .A1N(n95), .Y(n67)
         );
  OAI2BB2X1M U73 ( .B0(n107), .B1(n95), .A0N(\mem[5][6] ), .A1N(n95), .Y(n68)
         );
  OAI2BB2X1M U74 ( .B0(n106), .B1(n95), .A0N(\mem[5][7] ), .A1N(n95), .Y(n69)
         );
  OAI2BB2X1M U75 ( .B0(n113), .B1(n94), .A0N(\mem[6][0] ), .A1N(n94), .Y(n70)
         );
  OAI2BB2X1M U76 ( .B0(n112), .B1(n94), .A0N(\mem[6][1] ), .A1N(n94), .Y(n71)
         );
  OAI2BB2X1M U77 ( .B0(n111), .B1(n94), .A0N(\mem[6][2] ), .A1N(n94), .Y(n72)
         );
  OAI2BB2X1M U78 ( .B0(n110), .B1(n94), .A0N(\mem[6][3] ), .A1N(n94), .Y(n73)
         );
  OAI2BB2X1M U79 ( .B0(n109), .B1(n94), .A0N(\mem[6][4] ), .A1N(n94), .Y(n74)
         );
  OAI2BB2X1M U80 ( .B0(n108), .B1(n94), .A0N(\mem[6][5] ), .A1N(n94), .Y(n75)
         );
  OAI2BB2X1M U81 ( .B0(n107), .B1(n94), .A0N(\mem[6][6] ), .A1N(n94), .Y(n76)
         );
  OAI2BB2X1M U82 ( .B0(n106), .B1(n94), .A0N(\mem[6][7] ), .A1N(n94), .Y(n77)
         );
  OAI2BB2X1M U83 ( .B0(n113), .B1(n93), .A0N(\mem[7][0] ), .A1N(n93), .Y(n78)
         );
  OAI2BB2X1M U84 ( .B0(n112), .B1(n93), .A0N(\mem[7][1] ), .A1N(n93), .Y(n79)
         );
  OAI2BB2X1M U85 ( .B0(n111), .B1(n93), .A0N(\mem[7][2] ), .A1N(n93), .Y(n80)
         );
  OAI2BB2X1M U86 ( .B0(n110), .B1(n93), .A0N(\mem[7][3] ), .A1N(n93), .Y(n81)
         );
  OAI2BB2X1M U87 ( .B0(n109), .B1(n93), .A0N(\mem[7][4] ), .A1N(n93), .Y(n82)
         );
  OAI2BB2X1M U88 ( .B0(n108), .B1(n93), .A0N(\mem[7][5] ), .A1N(n93), .Y(n83)
         );
  OAI2BB2X1M U89 ( .B0(n107), .B1(n93), .A0N(\mem[7][6] ), .A1N(n93), .Y(n84)
         );
  OAI2BB2X1M U90 ( .B0(n106), .B1(n93), .A0N(\mem[7][7] ), .A1N(n93), .Y(n85)
         );
  AND2X2M U91 ( .A(w_addr[2]), .B(n16), .Y(n18) );
  NAND3X2M U92 ( .A(n12), .B(n115), .C(w_addr[0]), .Y(n13) );
  NAND3X2M U93 ( .A(n12), .B(n114), .C(w_addr[1]), .Y(n14) );
  NAND3X2M U94 ( .A(w_addr[0]), .B(n12), .C(w_addr[1]), .Y(n15) );
  NAND3X2M U95 ( .A(w_addr[1]), .B(w_addr[0]), .C(n18), .Y(n21) );
  NAND3X2M U96 ( .A(w_addr[0]), .B(n115), .C(n18), .Y(n19) );
  NAND3X2M U97 ( .A(w_addr[1]), .B(n114), .C(n18), .Y(n20) );
  INVX2M U98 ( .A(w_addr[0]), .Y(n114) );
  INVX2M U99 ( .A(w_addr[1]), .Y(n115) );
  BUFX4M U100 ( .A(N10), .Y(n92) );
  MX2X2M U101 ( .A(n91), .B(n90), .S0(N12), .Y(R_DATA[7]) );
  MX4X1M U102 ( .A(\mem[4][7] ), .B(\mem[5][7] ), .C(\mem[6][7] ), .D(
        \mem[7][7] ), .S0(n92), .S1(N11), .Y(n90) );
  MX4X1M U103 ( .A(\mem[0][7] ), .B(\mem[1][7] ), .C(\mem[2][7] ), .D(
        \mem[3][7] ), .S0(n92), .S1(N11), .Y(n91) );
  MX2X2M U104 ( .A(n89), .B(n88), .S0(N12), .Y(R_DATA[6]) );
  MX4X1M U105 ( .A(\mem[4][6] ), .B(\mem[5][6] ), .C(\mem[6][6] ), .D(
        \mem[7][6] ), .S0(n92), .S1(N11), .Y(n88) );
  MX4X1M U106 ( .A(\mem[0][6] ), .B(\mem[1][6] ), .C(\mem[2][6] ), .D(
        \mem[3][6] ), .S0(n92), .S1(N11), .Y(n89) );
  MX2X2M U107 ( .A(n6), .B(n5), .S0(N12), .Y(R_DATA[2]) );
  MX4X1M U108 ( .A(\mem[4][2] ), .B(\mem[5][2] ), .C(\mem[6][2] ), .D(
        \mem[7][2] ), .S0(n92), .S1(N11), .Y(n5) );
  MX4X1M U109 ( .A(\mem[0][2] ), .B(\mem[1][2] ), .C(\mem[2][2] ), .D(
        \mem[3][2] ), .S0(n92), .S1(N11), .Y(n6) );
  MX2X2M U110 ( .A(n10), .B(n9), .S0(N12), .Y(R_DATA[4]) );
  MX4X1M U111 ( .A(\mem[4][4] ), .B(\mem[5][4] ), .C(\mem[6][4] ), .D(
        \mem[7][4] ), .S0(n92), .S1(N11), .Y(n9) );
  MX4X1M U112 ( .A(\mem[0][4] ), .B(\mem[1][4] ), .C(\mem[2][4] ), .D(
        \mem[3][4] ), .S0(n92), .S1(N11), .Y(n10) );
  MX2X2M U113 ( .A(n2), .B(n1), .S0(N12), .Y(R_DATA[0]) );
  MX4X1M U114 ( .A(\mem[4][0] ), .B(\mem[5][0] ), .C(\mem[6][0] ), .D(
        \mem[7][0] ), .S0(n92), .S1(N11), .Y(n1) );
  MX4X1M U115 ( .A(\mem[0][0] ), .B(\mem[1][0] ), .C(\mem[2][0] ), .D(
        \mem[3][0] ), .S0(n92), .S1(N11), .Y(n2) );
  MX2X2M U116 ( .A(n87), .B(n86), .S0(N12), .Y(R_DATA[5]) );
  MX4X1M U117 ( .A(\mem[4][5] ), .B(\mem[5][5] ), .C(\mem[6][5] ), .D(
        \mem[7][5] ), .S0(n92), .S1(N11), .Y(n86) );
  MX4X1M U118 ( .A(\mem[0][5] ), .B(\mem[1][5] ), .C(\mem[2][5] ), .D(
        \mem[3][5] ), .S0(n92), .S1(N11), .Y(n87) );
  MX2X2M U119 ( .A(n4), .B(n3), .S0(N12), .Y(R_DATA[1]) );
  MX4X1M U120 ( .A(\mem[4][1] ), .B(\mem[5][1] ), .C(\mem[6][1] ), .D(
        \mem[7][1] ), .S0(n92), .S1(N11), .Y(n3) );
  MX4X1M U121 ( .A(\mem[0][1] ), .B(\mem[1][1] ), .C(\mem[2][1] ), .D(
        \mem[3][1] ), .S0(n92), .S1(N11), .Y(n4) );
  MX2X2M U122 ( .A(n8), .B(n7), .S0(N12), .Y(R_DATA[3]) );
  MX4X1M U123 ( .A(\mem[4][3] ), .B(\mem[5][3] ), .C(\mem[6][3] ), .D(
        \mem[7][3] ), .S0(n92), .S1(N11), .Y(n7) );
  MX4X1M U124 ( .A(\mem[0][3] ), .B(\mem[1][3] ), .C(\mem[2][3] ), .D(
        \mem[3][3] ), .S0(n92), .S1(N11), .Y(n8) );
endmodule


module DF_SYNC_Adrr_width3_0 ( CLK, RST, A_SYNC, SYNC );
  input [3:0] A_SYNC;
  output [3:0] SYNC;
  input CLK, RST;

  wire   [3:0] f1;

  DFFRQX2M \f2_reg[3]  ( .D(f1[3]), .CK(CLK), .RN(RST), .Q(SYNC[3]) );
  DFFRQX2M \f2_reg[2]  ( .D(f1[2]), .CK(CLK), .RN(RST), .Q(SYNC[2]) );
  DFFRQX2M \f2_reg[1]  ( .D(f1[1]), .CK(CLK), .RN(RST), .Q(SYNC[1]) );
  DFFRQX2M \f2_reg[0]  ( .D(f1[0]), .CK(CLK), .RN(RST), .Q(SYNC[0]) );
  DFFRQX2M \f1_reg[3]  ( .D(A_SYNC[3]), .CK(CLK), .RN(RST), .Q(f1[3]) );
  DFFRQX2M \f1_reg[2]  ( .D(A_SYNC[2]), .CK(CLK), .RN(RST), .Q(f1[2]) );
  DFFRQX2M \f1_reg[1]  ( .D(A_SYNC[1]), .CK(CLK), .RN(RST), .Q(f1[1]) );
  DFFRQX2M \f1_reg[0]  ( .D(A_SYNC[0]), .CK(CLK), .RN(RST), .Q(f1[0]) );
endmodule


module DF_SYNC_Adrr_width3_1 ( CLK, RST, A_SYNC, SYNC );
  input [3:0] A_SYNC;
  output [3:0] SYNC;
  input CLK, RST;

  wire   [3:0] f1;

  DFFRQX2M \f2_reg[1]  ( .D(f1[1]), .CK(CLK), .RN(RST), .Q(SYNC[1]) );
  DFFRQX2M \f2_reg[0]  ( .D(f1[0]), .CK(CLK), .RN(RST), .Q(SYNC[0]) );
  DFFRQX2M \f2_reg[3]  ( .D(f1[3]), .CK(CLK), .RN(RST), .Q(SYNC[3]) );
  DFFRQX2M \f2_reg[2]  ( .D(f1[2]), .CK(CLK), .RN(RST), .Q(SYNC[2]) );
  DFFRQX2M \f1_reg[2]  ( .D(A_SYNC[2]), .CK(CLK), .RN(RST), .Q(f1[2]) );
  DFFRQX2M \f1_reg[1]  ( .D(A_SYNC[1]), .CK(CLK), .RN(RST), .Q(f1[1]) );
  DFFRQX2M \f1_reg[0]  ( .D(A_SYNC[0]), .CK(CLK), .RN(RST), .Q(f1[0]) );
  DFFRQX2M \f1_reg[3]  ( .D(A_SYNC[3]), .CK(CLK), .RN(RST), .Q(f1[3]) );
endmodule


module FIFO_WR_Adrr_width3 ( CLK, RST, w_inc, rptr, wptr, w_addr, w_full );
  input [3:0] rptr;
  output [3:0] wptr;
  output [2:0] w_addr;
  input CLK, RST, w_inc;
  output w_full;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;

  DFFRQX2M \bin_adrr_reg[3]  ( .D(n11), .CK(CLK), .RN(RST), .Q(wptr[3]) );
  DFFRQX2M \bin_adrr_reg[2]  ( .D(n12), .CK(CLK), .RN(RST), .Q(w_addr[2]) );
  DFFRX1M \bin_adrr_reg[0]  ( .D(n14), .CK(CLK), .RN(RST), .Q(w_addr[0]), .QN(
        n1) );
  DFFRQX2M \bin_adrr_reg[1]  ( .D(n13), .CK(CLK), .RN(RST), .Q(w_addr[1]) );
  NAND2X2M U3 ( .A(w_inc), .B(n2), .Y(n6) );
  INVX2M U4 ( .A(n2), .Y(w_full) );
  XNOR2X2M U5 ( .A(wptr[1]), .B(rptr[1]), .Y(n7) );
  XNOR2X2M U6 ( .A(n1), .B(w_addr[1]), .Y(wptr[0]) );
  NOR2X2M U7 ( .A(n6), .B(n1), .Y(n5) );
  XNOR2X2M U8 ( .A(w_addr[2]), .B(n4), .Y(n12) );
  XNOR2X2M U9 ( .A(wptr[3]), .B(n3), .Y(n11) );
  NAND2BX2M U10 ( .AN(n4), .B(w_addr[2]), .Y(n3) );
  NAND4X2M U11 ( .A(n7), .B(n8), .C(n9), .D(n10), .Y(n2) );
  CLKXOR2X2M U12 ( .A(wptr[3]), .B(rptr[3]), .Y(n10) );
  XNOR2X2M U13 ( .A(wptr[0]), .B(rptr[0]), .Y(n8) );
  CLKXOR2X2M U14 ( .A(rptr[2]), .B(wptr[2]), .Y(n9) );
  NAND2X2M U15 ( .A(n5), .B(w_addr[1]), .Y(n4) );
  CLKXOR2X2M U16 ( .A(wptr[3]), .B(w_addr[2]), .Y(wptr[2]) );
  CLKXOR2X2M U17 ( .A(w_addr[1]), .B(w_addr[2]), .Y(wptr[1]) );
  CLKXOR2X2M U18 ( .A(w_addr[1]), .B(n5), .Y(n13) );
  CLKXOR2X2M U19 ( .A(n1), .B(n6), .Y(n14) );
endmodule


module FIFO_RD_Adrr_width3 ( CLK, RST, r_inc, wptr, rptr, r_addr, empty );
  input [3:0] wptr;
  output [3:0] rptr;
  output [2:0] r_addr;
  input CLK, RST, r_inc;
  output empty;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14;

  DFFRQX2M \bin_adrr_reg[3]  ( .D(n11), .CK(CLK), .RN(RST), .Q(rptr[3]) );
  DFFRQX2M \bin_adrr_reg[2]  ( .D(n12), .CK(CLK), .RN(RST), .Q(r_addr[2]) );
  DFFRX1M \bin_adrr_reg[0]  ( .D(n14), .CK(CLK), .RN(RST), .Q(r_addr[0]), .QN(
        n1) );
  DFFRQX2M \bin_adrr_reg[1]  ( .D(n13), .CK(CLK), .RN(RST), .Q(r_addr[1]) );
  INVX2M U3 ( .A(n6), .Y(empty) );
  XNOR2X2M U4 ( .A(rptr[1]), .B(wptr[1]), .Y(n7) );
  XNOR2X2M U5 ( .A(n1), .B(r_addr[1]), .Y(rptr[0]) );
  NOR2X2M U6 ( .A(n5), .B(n1), .Y(n4) );
  XNOR2X2M U7 ( .A(r_addr[2]), .B(n3), .Y(n12) );
  NAND4X2M U8 ( .A(n7), .B(n8), .C(n9), .D(n10), .Y(n6) );
  XNOR2X2M U9 ( .A(rptr[3]), .B(wptr[3]), .Y(n9) );
  XNOR2X2M U10 ( .A(rptr[2]), .B(wptr[2]), .Y(n10) );
  XNOR2X2M U11 ( .A(rptr[0]), .B(wptr[0]), .Y(n8) );
  NAND2X2M U12 ( .A(n4), .B(r_addr[1]), .Y(n3) );
  NAND2X2M U13 ( .A(r_inc), .B(n6), .Y(n5) );
  XNOR2X2M U14 ( .A(rptr[3]), .B(n2), .Y(n11) );
  NAND2BX2M U15 ( .AN(n3), .B(r_addr[2]), .Y(n2) );
  CLKXOR2X2M U16 ( .A(r_addr[1]), .B(r_addr[2]), .Y(rptr[1]) );
  CLKXOR2X2M U17 ( .A(rptr[3]), .B(r_addr[2]), .Y(rptr[2]) );
  CLKXOR2X2M U18 ( .A(r_addr[1]), .B(n4), .Y(n13) );
  CLKXOR2X2M U19 ( .A(n1), .B(n5), .Y(n14) );
endmodule


module FIFO_TOP_DATA_WIDTH8 ( W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, 
        WR_DATA, RD_DATA, FULL, EMPTY );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC;
  output FULL, EMPTY;
  wire   n1, n2;
  wire   [2:0] waddr;
  wire   [2:0] raddr;
  wire   [3:0] wptr;
  wire   [3:0] rq2_wptr;
  wire   [3:0] rptr;
  wire   [3:0] rq2_rptr;

  FIFO_Mem_DATA_WIDTH8_DEPTH_width8_Adrr_width3 DUT_MEM ( .CLK(W_CLK), .RST(n1), .WR_DATA(WR_DATA), .w_inc(W_INC), .w_full(FULL), .w_addr(waddr), .r_addr(
        raddr), .R_DATA(RD_DATA) );
  DF_SYNC_Adrr_width3_0 DUT_SYNC_WR ( .CLK(R_CLK), .RST(R_RST), .A_SYNC(wptr), 
        .SYNC(rq2_wptr) );
  DF_SYNC_Adrr_width3_1 DUT_SYNC_RD ( .CLK(W_CLK), .RST(n1), .A_SYNC(rptr), 
        .SYNC(rq2_rptr) );
  FIFO_WR_Adrr_width3 DUT_FIFO_WR ( .CLK(W_CLK), .RST(n1), .w_inc(W_INC), 
        .rptr(rq2_rptr), .wptr(wptr), .w_addr(waddr), .w_full(FULL) );
  FIFO_RD_Adrr_width3 DUT_FIFO_RD ( .CLK(R_CLK), .RST(R_RST), .r_inc(R_INC), 
        .wptr(rq2_wptr), .rptr(rptr), .r_addr(raddr), .empty(EMPTY) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(W_RST), .Y(n2) );
endmodule


module PULSE_GEN ( CLK, RST, LVL_SIG, PULSE_SIG );
  input CLK, RST, LVL_SIG;
  output PULSE_SIG;
  wire   pulse_reg, in_reg;

  DFFRQX2M in_reg_reg ( .D(LVL_SIG), .CK(CLK), .RN(RST), .Q(in_reg) );
  DFFRQX2M pulse_reg_reg ( .D(in_reg), .CK(CLK), .RN(RST), .Q(pulse_reg) );
  NOR2BX2M U3 ( .AN(in_reg), .B(pulse_reg), .Y(PULSE_SIG) );
endmodule


module CLK_DIV_MUX_WIDTH8 ( Prescale, div_ratio );
  input [5:0] Prescale;
  output [7:0] div_ratio;
  wire   n1, n2, n3;

  INVX2M U3 ( .A(1'b1), .Y(div_ratio[3]) );
  INVX2M U5 ( .A(1'b1), .Y(div_ratio[4]) );
  INVX2M U7 ( .A(1'b1), .Y(div_ratio[5]) );
  INVX2M U9 ( .A(1'b1), .Y(div_ratio[6]) );
  INVX2M U11 ( .A(1'b1), .Y(div_ratio[7]) );
  OAI21X2M U13 ( .A0(n1), .A1(n3), .B0(n2), .Y(div_ratio[0]) );
  AND2X2M U14 ( .A(n2), .B(n3), .Y(div_ratio[1]) );
  AND2X2M U15 ( .A(n1), .B(n2), .Y(div_ratio[2]) );
  NOR3BX2M U16 ( .AN(Prescale[4]), .B(Prescale[3]), .C(Prescale[5]), .Y(n3) );
  NOR3BX2M U17 ( .AN(Prescale[3]), .B(Prescale[4]), .C(Prescale[5]), .Y(n1) );
  NOR3X2M U18 ( .A(Prescale[2]), .B(Prescale[1]), .C(Prescale[0]), .Y(n2) );
endmodule


module ClkDiv_WIDTH8_0_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module ClkDiv_WIDTH8_0 ( I_ref_clk, I_rst_n, I_clk_en, I_div_ratio, o_div_clk
 );
  input [7:0] I_div_ratio;
  input I_ref_clk, I_rst_n, I_clk_en;
  output o_div_clk;
  wire   N0, o_div_clk_temp, N11, N12, N13, N14, N15, N16, N17, N18, N19, N23,
         N24, N25, N26, N27, N28, N29, N30, N41, N42, N43, N44, N45, N46, N47,
         N48, N49, n15, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13,
         n14, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28,
         n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57;
  wire   [7:0] div_ratio_temp;
  wire   [7:0] CLK_COUNTER;

  ClkDiv_WIDTH8_0_DW01_inc_0 add_41 ( .A(CLK_COUNTER), .SUM({N30, N29, N28, 
        N27, N26, N25, N24, N23}) );
  EDFFHQX2M \div_ratio_temp_reg[7]  ( .D(I_div_ratio[7]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[7]) );
  EDFFHQX2M \div_ratio_temp_reg[6]  ( .D(I_div_ratio[6]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[6]) );
  EDFFHQX2M \div_ratio_temp_reg[5]  ( .D(I_div_ratio[5]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[5]) );
  EDFFHQX2M \div_ratio_temp_reg[4]  ( .D(I_div_ratio[4]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[4]) );
  EDFFHQX2M \div_ratio_temp_reg[3]  ( .D(I_div_ratio[3]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[3]) );
  EDFFHQX2M \div_ratio_temp_reg[2]  ( .D(I_div_ratio[2]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[2]) );
  EDFFHQX2M \div_ratio_temp_reg[1]  ( .D(I_div_ratio[1]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[1]) );
  EDFFHQX2M \div_ratio_temp_reg[0]  ( .D(I_div_ratio[0]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[0]) );
  DFFRQX2M temp_reg ( .D(n57), .CK(I_ref_clk), .RN(I_rst_n), .Q(N0) );
  DFFRX1M \CLK_COUNTER_reg[0]  ( .D(N41), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[0]), .QN(n41) );
  DFFRX1M \CLK_COUNTER_reg[4]  ( .D(N45), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[4]), .QN(n29) );
  DFFRX1M \CLK_COUNTER_reg[3]  ( .D(N44), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[3]), .QN(n36) );
  DFFRX1M \CLK_COUNTER_reg[2]  ( .D(N43), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[2]), .QN(n35) );
  DFFRX1M \CLK_COUNTER_reg[1]  ( .D(N42), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[1]), .QN(n42) );
  DFFRX1M \CLK_COUNTER_reg[5]  ( .D(N46), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[5]), .QN(n30) );
  DFFRX1M \CLK_COUNTER_reg[6]  ( .D(N47), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[6]) );
  DFFRX1M \CLK_COUNTER_reg[7]  ( .D(N48), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[7]) );
  DFFRX1M o_div_clk_temp_reg ( .D(n15), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        o_div_clk_temp) );
  OR4X1M U3 ( .A(n20), .B(n19), .C(n18), .D(n17), .Y(n1) );
  MX2X2M U4 ( .A(I_ref_clk), .B(o_div_clk_temp), .S0(N0), .Y(o_div_clk) );
  OR2X2M U5 ( .A(I_div_ratio[1]), .B(I_div_ratio[0]), .Y(n2) );
  CLKINVX1M U6 ( .A(I_div_ratio[0]), .Y(N11) );
  OAI2BB1X1M U7 ( .A0N(I_div_ratio[0]), .A1N(I_div_ratio[1]), .B0(n2), .Y(N12)
         );
  OR2X1M U8 ( .A(n2), .B(I_div_ratio[2]), .Y(n3) );
  OAI2BB1X1M U9 ( .A0N(n2), .A1N(I_div_ratio[2]), .B0(n3), .Y(N13) );
  OR2X1M U10 ( .A(n3), .B(I_div_ratio[3]), .Y(n4) );
  OAI2BB1X1M U11 ( .A0N(n3), .A1N(I_div_ratio[3]), .B0(n4), .Y(N14) );
  OR2X1M U12 ( .A(n4), .B(I_div_ratio[4]), .Y(n5) );
  OAI2BB1X1M U13 ( .A0N(n4), .A1N(I_div_ratio[4]), .B0(n5), .Y(N15) );
  OR2X1M U14 ( .A(n5), .B(I_div_ratio[5]), .Y(n6) );
  OAI2BB1X1M U15 ( .A0N(n5), .A1N(I_div_ratio[5]), .B0(n6), .Y(N16) );
  OR2X1M U16 ( .A(n6), .B(I_div_ratio[6]), .Y(n7) );
  OAI2BB1X1M U17 ( .A0N(n6), .A1N(I_div_ratio[6]), .B0(n7), .Y(N17) );
  NOR2X1M U18 ( .A(n7), .B(I_div_ratio[7]), .Y(N19) );
  AO21XLM U19 ( .A0(n7), .A1(I_div_ratio[7]), .B0(N19), .Y(N18) );
  XNOR2X1M U20 ( .A(N17), .B(CLK_COUNTER[6]), .Y(n11) );
  XNOR2X1M U21 ( .A(N16), .B(CLK_COUNTER[5]), .Y(n10) );
  XNOR2X1M U22 ( .A(N15), .B(CLK_COUNTER[4]), .Y(n9) );
  XNOR2X1M U23 ( .A(N14), .B(CLK_COUNTER[3]), .Y(n8) );
  NAND4X1M U24 ( .A(n11), .B(n10), .C(n9), .D(n8), .Y(n20) );
  NOR2BX1M U25 ( .AN(N11), .B(CLK_COUNTER[0]), .Y(n12) );
  OAI2B2X1M U26 ( .A1N(CLK_COUNTER[1]), .A0(n12), .B0(N12), .B1(n12), .Y(n16)
         );
  NOR2BX1M U27 ( .AN(CLK_COUNTER[0]), .B(N11), .Y(n13) );
  OAI2B2X1M U28 ( .A1N(N12), .A0(n13), .B0(CLK_COUNTER[1]), .B1(n13), .Y(n14)
         );
  NAND3BX1M U29 ( .AN(N19), .B(n16), .C(n14), .Y(n19) );
  CLKXOR2X2M U30 ( .A(N18), .B(CLK_COUNTER[7]), .Y(n18) );
  CLKXOR2X2M U31 ( .A(N13), .B(CLK_COUNTER[2]), .Y(n17) );
  CLKMX2X2M U32 ( .A(n21), .B(o_div_clk_temp), .S0(n22), .Y(n15) );
  OAI21X1M U33 ( .A0(CLK_COUNTER[7]), .A1(n23), .B0(n24), .Y(n21) );
  AOI2BB1X1M U34 ( .A0N(CLK_COUNTER[6]), .A1N(n25), .B0(n26), .Y(n23) );
  AOI221XLM U35 ( .A0(CLK_COUNTER[5]), .A1(n27), .B0(CLK_COUNTER[6]), .B1(n25), 
        .C0(n28), .Y(n26) );
  AOI221XLM U36 ( .A0(I_div_ratio[5]), .A1(n29), .B0(I_div_ratio[6]), .B1(n30), 
        .C0(n31), .Y(n28) );
  AOI221XLM U37 ( .A0(CLK_COUNTER[3]), .A1(n32), .B0(CLK_COUNTER[4]), .B1(n33), 
        .C0(n34), .Y(n31) );
  AOI221XLM U38 ( .A0(I_div_ratio[3]), .A1(n35), .B0(I_div_ratio[4]), .B1(n36), 
        .C0(n37), .Y(n34) );
  AOI211X1M U39 ( .A0(CLK_COUNTER[2]), .A1(n38), .B0(n39), .C0(n40), .Y(n37)
         );
  AOI31X1M U40 ( .A0(n41), .A1(n42), .A2(I_div_ratio[1]), .B0(I_div_ratio[2]), 
        .Y(n40) );
  AOI21X1M U41 ( .A0(I_div_ratio[1]), .A1(n41), .B0(n42), .Y(n39) );
  AND2X1M U42 ( .A(I_rst_n), .B(n57), .Y(N49) );
  NOR2BX1M U43 ( .AN(N30), .B(n43), .Y(N48) );
  NOR2BX1M U44 ( .AN(N29), .B(n43), .Y(N47) );
  NOR2BX1M U45 ( .AN(N28), .B(n43), .Y(N46) );
  NOR2BX1M U46 ( .AN(N27), .B(n43), .Y(N45) );
  NOR2BX1M U47 ( .AN(N26), .B(n43), .Y(N44) );
  NOR2BX1M U48 ( .AN(N25), .B(n43), .Y(N43) );
  NOR2BX1M U49 ( .AN(N24), .B(n43), .Y(N42) );
  NAND3X1M U50 ( .A(n24), .B(n1), .C(n57), .Y(n43) );
  CLKINVX1M U51 ( .A(n22), .Y(n57) );
  AOI21X1M U52 ( .A0(n24), .A1(n44), .B0(n22), .Y(N41) );
  OAI21X1M U53 ( .A0(n45), .A1(n46), .B0(I_clk_en), .Y(n22) );
  OR3X1M U54 ( .A(I_div_ratio[2]), .B(I_div_ratio[3]), .C(I_div_ratio[1]), .Y(
        n46) );
  NAND4X1M U55 ( .A(n32), .B(n33), .C(n27), .D(n25), .Y(n45) );
  CLKNAND2X2M U56 ( .A(N23), .B(n1), .Y(n44) );
  AND2X1M U57 ( .A(n47), .B(n48), .Y(n24) );
  NOR4X1M U58 ( .A(n49), .B(n50), .C(n51), .D(n52), .Y(n48) );
  XNOR2X1M U59 ( .A(div_ratio_temp[3]), .B(n38), .Y(n52) );
  CLKINVX1M U60 ( .A(I_div_ratio[3]), .Y(n38) );
  CLKXOR2X2M U61 ( .A(div_ratio_temp[2]), .B(I_div_ratio[2]), .Y(n51) );
  CLKXOR2X2M U62 ( .A(div_ratio_temp[1]), .B(I_div_ratio[1]), .Y(n50) );
  CLKXOR2X2M U63 ( .A(div_ratio_temp[0]), .B(I_div_ratio[0]), .Y(n49) );
  NOR4X1M U64 ( .A(n53), .B(n54), .C(n55), .D(n56), .Y(n47) );
  XNOR2X1M U65 ( .A(div_ratio_temp[7]), .B(n25), .Y(n56) );
  CLKINVX1M U66 ( .A(I_div_ratio[7]), .Y(n25) );
  XNOR2X1M U67 ( .A(div_ratio_temp[6]), .B(n27), .Y(n55) );
  CLKINVX1M U68 ( .A(I_div_ratio[6]), .Y(n27) );
  XNOR2X1M U69 ( .A(div_ratio_temp[5]), .B(n33), .Y(n54) );
  CLKINVX1M U70 ( .A(I_div_ratio[5]), .Y(n33) );
  XNOR2X1M U71 ( .A(div_ratio_temp[4]), .B(n32), .Y(n53) );
  CLKINVX1M U72 ( .A(I_div_ratio[4]), .Y(n32) );
endmodule


module ClkDiv_WIDTH8_1_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module ClkDiv_WIDTH8_1 ( I_ref_clk, I_rst_n, I_clk_en, I_div_ratio, o_div_clk
 );
  input [7:0] I_div_ratio;
  input I_ref_clk, I_rst_n, I_clk_en;
  output o_div_clk;
  wire   N0, o_div_clk_temp, N11, N12, N13, N14, N15, N16, N17, N18, N19, N23,
         N24, N25, N26, N27, N28, N29, N30, N41, N42, N43, N44, N45, N46, N47,
         N48, N49, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57,
         n58;
  wire   [7:0] div_ratio_temp;
  wire   [7:0] CLK_COUNTER;

  ClkDiv_WIDTH8_1_DW01_inc_0 add_41 ( .A(CLK_COUNTER), .SUM({N30, N29, N28, 
        N27, N26, N25, N24, N23}) );
  DFFRQX2M o_div_clk_temp_reg ( .D(n58), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        o_div_clk_temp) );
  EDFFHQX2M \div_ratio_temp_reg[7]  ( .D(I_div_ratio[7]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[7]) );
  EDFFHQX2M \div_ratio_temp_reg[6]  ( .D(I_div_ratio[6]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[6]) );
  EDFFHQX2M \div_ratio_temp_reg[5]  ( .D(I_div_ratio[5]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[5]) );
  EDFFHQX2M \div_ratio_temp_reg[4]  ( .D(I_div_ratio[4]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[4]) );
  EDFFHQX2M \div_ratio_temp_reg[3]  ( .D(I_div_ratio[3]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[3]) );
  EDFFHQX2M \div_ratio_temp_reg[2]  ( .D(I_div_ratio[2]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[2]) );
  EDFFHQX2M \div_ratio_temp_reg[1]  ( .D(I_div_ratio[1]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[1]) );
  EDFFHQX2M \div_ratio_temp_reg[0]  ( .D(I_div_ratio[0]), .E(N49), .CK(
        I_ref_clk), .Q(div_ratio_temp[0]) );
  DFFRQX2M \CLK_COUNTER_reg[7]  ( .D(N48), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[7]) );
  DFFRQX2M \CLK_COUNTER_reg[6]  ( .D(N47), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[6]) );
  DFFRQX2M \CLK_COUNTER_reg[5]  ( .D(N46), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[5]) );
  DFFRQX2M \CLK_COUNTER_reg[3]  ( .D(N44), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[3]) );
  DFFRQX2M \CLK_COUNTER_reg[4]  ( .D(N45), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[4]) );
  DFFRQX2M \CLK_COUNTER_reg[2]  ( .D(N43), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[2]) );
  DFFRQX2M \CLK_COUNTER_reg[0]  ( .D(N41), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[0]) );
  DFFRQX2M \CLK_COUNTER_reg[1]  ( .D(N42), .CK(I_ref_clk), .RN(I_rst_n), .Q(
        CLK_COUNTER[1]) );
  DFFRQX2M temp_reg ( .D(n57), .CK(I_ref_clk), .RN(I_rst_n), .Q(N0) );
  OR4X1M U3 ( .A(n20), .B(n19), .C(n18), .D(n17), .Y(n1) );
  MX2X2M U4 ( .A(I_ref_clk), .B(o_div_clk_temp), .S0(N0), .Y(o_div_clk) );
  OR2X2M U5 ( .A(I_div_ratio[1]), .B(I_div_ratio[0]), .Y(n2) );
  CLKINVX1M U6 ( .A(I_div_ratio[0]), .Y(N11) );
  OAI2BB1X1M U7 ( .A0N(I_div_ratio[0]), .A1N(I_div_ratio[1]), .B0(n2), .Y(N12)
         );
  OR2X1M U8 ( .A(n2), .B(I_div_ratio[2]), .Y(n3) );
  OAI2BB1X1M U9 ( .A0N(n2), .A1N(I_div_ratio[2]), .B0(n3), .Y(N13) );
  OR2X1M U10 ( .A(n3), .B(I_div_ratio[3]), .Y(n4) );
  OAI2BB1X1M U11 ( .A0N(n3), .A1N(I_div_ratio[3]), .B0(n4), .Y(N14) );
  OR2X1M U12 ( .A(n4), .B(I_div_ratio[4]), .Y(n5) );
  OAI2BB1X1M U13 ( .A0N(n4), .A1N(I_div_ratio[4]), .B0(n5), .Y(N15) );
  OR2X1M U14 ( .A(n5), .B(I_div_ratio[5]), .Y(n6) );
  OAI2BB1X1M U15 ( .A0N(n5), .A1N(I_div_ratio[5]), .B0(n6), .Y(N16) );
  OR2X1M U16 ( .A(n6), .B(I_div_ratio[6]), .Y(n7) );
  OAI2BB1X1M U17 ( .A0N(n6), .A1N(I_div_ratio[6]), .B0(n7), .Y(N17) );
  NOR2X1M U18 ( .A(n7), .B(I_div_ratio[7]), .Y(N19) );
  AO21XLM U19 ( .A0(n7), .A1(I_div_ratio[7]), .B0(N19), .Y(N18) );
  XNOR2X1M U20 ( .A(N17), .B(CLK_COUNTER[6]), .Y(n11) );
  XNOR2X1M U21 ( .A(N16), .B(CLK_COUNTER[5]), .Y(n10) );
  XNOR2X1M U22 ( .A(N15), .B(CLK_COUNTER[4]), .Y(n9) );
  XNOR2X1M U23 ( .A(N14), .B(CLK_COUNTER[3]), .Y(n8) );
  NAND4X1M U24 ( .A(n11), .B(n10), .C(n9), .D(n8), .Y(n20) );
  NOR2BX1M U25 ( .AN(N11), .B(CLK_COUNTER[0]), .Y(n12) );
  OAI2B2X1M U26 ( .A1N(CLK_COUNTER[1]), .A0(n12), .B0(N12), .B1(n12), .Y(n16)
         );
  NOR2BX1M U27 ( .AN(CLK_COUNTER[0]), .B(N11), .Y(n13) );
  OAI2B2X1M U28 ( .A1N(N12), .A0(n13), .B0(CLK_COUNTER[1]), .B1(n13), .Y(n14)
         );
  NAND3BX1M U29 ( .AN(N19), .B(n16), .C(n14), .Y(n19) );
  CLKXOR2X2M U30 ( .A(N18), .B(CLK_COUNTER[7]), .Y(n18) );
  CLKXOR2X2M U31 ( .A(N13), .B(CLK_COUNTER[2]), .Y(n17) );
  CLKMX2X2M U32 ( .A(n21), .B(o_div_clk_temp), .S0(n22), .Y(n58) );
  OAI21X1M U33 ( .A0(CLK_COUNTER[7]), .A1(n23), .B0(n24), .Y(n21) );
  AOI2BB1X1M U34 ( .A0N(CLK_COUNTER[6]), .A1N(n25), .B0(n26), .Y(n23) );
  AOI221XLM U35 ( .A0(CLK_COUNTER[5]), .A1(n27), .B0(CLK_COUNTER[6]), .B1(n25), 
        .C0(n28), .Y(n26) );
  AOI221XLM U36 ( .A0(I_div_ratio[5]), .A1(n29), .B0(I_div_ratio[6]), .B1(n30), 
        .C0(n31), .Y(n28) );
  AOI221XLM U37 ( .A0(CLK_COUNTER[3]), .A1(n32), .B0(CLK_COUNTER[4]), .B1(n33), 
        .C0(n34), .Y(n31) );
  AOI221XLM U38 ( .A0(I_div_ratio[3]), .A1(n35), .B0(I_div_ratio[4]), .B1(n36), 
        .C0(n37), .Y(n34) );
  AOI211X1M U39 ( .A0(CLK_COUNTER[2]), .A1(n38), .B0(n39), .C0(n40), .Y(n37)
         );
  AOI31X1M U40 ( .A0(n41), .A1(n42), .A2(I_div_ratio[1]), .B0(I_div_ratio[2]), 
        .Y(n40) );
  AOI21X1M U41 ( .A0(I_div_ratio[1]), .A1(n41), .B0(n42), .Y(n39) );
  CLKINVX1M U42 ( .A(CLK_COUNTER[1]), .Y(n42) );
  CLKINVX1M U43 ( .A(CLK_COUNTER[0]), .Y(n41) );
  CLKINVX1M U44 ( .A(CLK_COUNTER[3]), .Y(n36) );
  CLKINVX1M U45 ( .A(CLK_COUNTER[2]), .Y(n35) );
  CLKINVX1M U46 ( .A(CLK_COUNTER[5]), .Y(n30) );
  CLKINVX1M U47 ( .A(CLK_COUNTER[4]), .Y(n29) );
  AND2X1M U48 ( .A(I_rst_n), .B(n57), .Y(N49) );
  NOR2BX1M U49 ( .AN(N30), .B(n43), .Y(N48) );
  NOR2BX1M U50 ( .AN(N29), .B(n43), .Y(N47) );
  NOR2BX1M U51 ( .AN(N28), .B(n43), .Y(N46) );
  NOR2BX1M U52 ( .AN(N27), .B(n43), .Y(N45) );
  NOR2BX1M U53 ( .AN(N26), .B(n43), .Y(N44) );
  NOR2BX1M U54 ( .AN(N25), .B(n43), .Y(N43) );
  NOR2BX1M U55 ( .AN(N24), .B(n43), .Y(N42) );
  NAND3X1M U56 ( .A(n24), .B(n1), .C(n57), .Y(n43) );
  CLKINVX1M U57 ( .A(n22), .Y(n57) );
  AOI21X1M U58 ( .A0(n24), .A1(n44), .B0(n22), .Y(N41) );
  OAI21X1M U59 ( .A0(n45), .A1(n46), .B0(I_clk_en), .Y(n22) );
  OR3X1M U60 ( .A(I_div_ratio[2]), .B(I_div_ratio[3]), .C(I_div_ratio[1]), .Y(
        n46) );
  NAND4X1M U61 ( .A(n32), .B(n33), .C(n27), .D(n25), .Y(n45) );
  CLKNAND2X2M U62 ( .A(N23), .B(n1), .Y(n44) );
  AND2X1M U63 ( .A(n47), .B(n48), .Y(n24) );
  NOR4X1M U64 ( .A(n49), .B(n50), .C(n51), .D(n52), .Y(n48) );
  XNOR2X1M U65 ( .A(div_ratio_temp[3]), .B(n38), .Y(n52) );
  CLKINVX1M U66 ( .A(I_div_ratio[3]), .Y(n38) );
  CLKXOR2X2M U67 ( .A(div_ratio_temp[2]), .B(I_div_ratio[2]), .Y(n51) );
  CLKXOR2X2M U68 ( .A(div_ratio_temp[1]), .B(I_div_ratio[1]), .Y(n50) );
  CLKXOR2X2M U69 ( .A(div_ratio_temp[0]), .B(I_div_ratio[0]), .Y(n49) );
  NOR4X1M U70 ( .A(n53), .B(n54), .C(n55), .D(n56), .Y(n47) );
  XNOR2X1M U71 ( .A(div_ratio_temp[7]), .B(n25), .Y(n56) );
  CLKINVX1M U72 ( .A(I_div_ratio[7]), .Y(n25) );
  XNOR2X1M U73 ( .A(div_ratio_temp[6]), .B(n27), .Y(n55) );
  CLKINVX1M U74 ( .A(I_div_ratio[6]), .Y(n27) );
  XNOR2X1M U75 ( .A(div_ratio_temp[5]), .B(n33), .Y(n54) );
  CLKINVX1M U76 ( .A(I_div_ratio[5]), .Y(n33) );
  XNOR2X1M U77 ( .A(div_ratio_temp[4]), .B(n32), .Y(n53) );
  CLKINVX1M U78 ( .A(I_div_ratio[4]), .Y(n32) );
endmodule


module SYS_TOP ( REF_CLK, UART_CLK, RST_N, UART_RX_IN, UART_TX_O, parity_error, 
        framing_error );
  input REF_CLK, UART_CLK, RST_N, UART_RX_IN;
  output UART_TX_O, parity_error, framing_error;
  wire   SYNC_RST_REF, SYNC_RST_UART, TX_CLK, RX_CLK, busy, RX_SYNC_V_IN,
         F_EMPTY, RX_SYNC_V_OUT, OUT_VALID, EN, Gate_En, WrEn, RdEn, Rd_V,
         FIFO_FULL, WR_INC, ALU_CLK, RD_INC, n1, n2, n3, n4, n5, n6, n7, n8;
  wire   [7:0] UART_Config;
  wire   [7:0] RD_DATA;
  wire   [7:0] RX_SYNC_D_IN;
  wire   [7:0] RX_SYNC_D_OUT;
  wire   [15:0] ALU_OUT;
  wire   [3:0] FUN;
  wire   [3:0] Addr;
  wire   [7:0] Wr_D;
  wire   [7:0] Rd_D;
  wire   [7:0] WR_DATA;
  wire   [7:0] Op_A;
  wire   [7:0] Op_B;
  wire   [7:0] DIV_RATIO;
  wire   [7:0] RX_DIV_RATIO;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4;

  RST_SYNC_NUM_STAGES2_0 REF_RST_SYNC ( .RST(RST_N), .CLK(REF_CLK), .SYNC_RST(
        SYNC_RST_REF) );
  RST_SYNC_NUM_STAGES2_1 UART_RST_SYNC ( .RST(RST_N), .CLK(UART_CLK), 
        .SYNC_RST(SYNC_RST_UART) );
  UART_TOP_DATA_WIDTH8 UART_DUT ( .TX_CLK(TX_CLK), .RX_CLK(RX_CLK), .RST(n5), 
        .PAR_TYP(UART_Config[1]), .PAR_EN(UART_Config[0]), .Prescale(
        UART_Config[7:2]), .TX_IN_P(RD_DATA), .TX_IN_V(n1), .RX_IN_S(n2), 
        .TX_OUT_S(UART_TX_O), .TX_OUT_V(busy), .RX_OUT_P(RX_SYNC_D_IN), 
        .RX_OUT_V(RX_SYNC_V_IN), .Parity_Error(parity_error), .Stop_Error(
        framing_error) );
  DATA_SYNC_BUS_WIDTH8_NUM_STAGES2 DATA_SYNC_DUT ( .Unsync_bus(RX_SYNC_D_IN), 
        .bus_enable(RX_SYNC_V_IN), .CLK(REF_CLK), .RST(n7), .sync_bus(
        RX_SYNC_D_OUT), .enable_pulse(RX_SYNC_V_OUT) );
  SYS_CTRL SYS_CTRL_DUT ( .CLK(REF_CLK), .RST(n7), .ALU_OUT(ALU_OUT), 
        .OUT_Valid(OUT_VALID), .ALU_FUN(FUN), .EN(EN), .CLK_EN(Gate_En), 
        .Address(Addr), .WrEn(WrEn), .RdEn(RdEn), .WrData(Wr_D), .RdData(Rd_D), 
        .RdData_Valid(Rd_V), .RX_P_DATA(RX_SYNC_D_OUT), .RX_D_VLD(
        RX_SYNC_V_OUT), .FIFO_FULL(FIFO_FULL), .TX_D_VLD(WR_INC), .TX_P_DATA(
        WR_DATA) );
  Register_File_WIDTH8 Register_File_DUT ( .CLK(REF_CLK), .RST(n7), .WrEn(WrEn), .RdEn(RdEn), .WrData(Wr_D), .Address({Addr[3:2], n4, n3}), .RdData(Rd_D), 
        .RdData_Valid(Rd_V), .REG0(Op_A), .REG1(Op_B), .REG2(UART_Config), 
        .REG3(DIV_RATIO) );
  CLK_GATE CLK_GATE_DUT ( .CLK_EN(Gate_En), .CLK(REF_CLK), .GATED_CLK(ALU_CLK)
         );
  ALU_DATA_WIDTH8 ALU_DUT ( .CLK(ALU_CLK), .RST(n7), .ALU_FUN(FUN), .Enable(EN), .A(Op_A), .B(Op_B), .ALU_OUT(ALU_OUT), .OUT_VALID(OUT_VALID) );
  FIFO_TOP_DATA_WIDTH8 FIFO_DUT ( .W_CLK(REF_CLK), .W_RST(n7), .W_INC(WR_INC), 
        .R_CLK(TX_CLK), .R_RST(n5), .R_INC(RD_INC), .WR_DATA(WR_DATA), 
        .RD_DATA(RD_DATA), .FULL(FIFO_FULL), .EMPTY(F_EMPTY) );
  PULSE_GEN pulse_gen_dut ( .CLK(TX_CLK), .RST(n5), .LVL_SIG(busy), 
        .PULSE_SIG(RD_INC) );
  CLK_DIV_MUX_WIDTH8 CLK_DIV_MUX_dut ( .Prescale(UART_Config[7:2]), 
        .div_ratio({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, RX_DIV_RATIO[2:0]}) );
  ClkDiv_WIDTH8_0 RX_ClkDiv_dut ( .I_ref_clk(UART_CLK), .I_rst_n(n5), 
        .I_clk_en(1'b1), .I_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        RX_DIV_RATIO[2:0]}), .o_div_clk(RX_CLK) );
  ClkDiv_WIDTH8_1 TX_ClkDiv_dut ( .I_ref_clk(UART_CLK), .I_rst_n(n5), 
        .I_clk_en(1'b1), .I_div_ratio(DIV_RATIO), .o_div_clk(TX_CLK) );
  BUFX2M U3 ( .A(Addr[0]), .Y(n3) );
  BUFX2M U4 ( .A(Addr[1]), .Y(n4) );
  BUFX2M U5 ( .A(UART_RX_IN), .Y(n2) );
  INVX4M U6 ( .A(n6), .Y(n5) );
  INVX2M U7 ( .A(SYNC_RST_UART), .Y(n6) );
  INVX2M U8 ( .A(F_EMPTY), .Y(n1) );
  INVX4M U9 ( .A(n8), .Y(n7) );
  INVX2M U10 ( .A(SYNC_RST_REF), .Y(n8) );
endmodule

