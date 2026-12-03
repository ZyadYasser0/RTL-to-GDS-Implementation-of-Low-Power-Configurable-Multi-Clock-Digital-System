/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Fri Oct  3 20:29:19 2025
/////////////////////////////////////////////////////////////


module mux2X1_1 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X6M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_5 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_4 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_3 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_2 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_0 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_7 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_6 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module CLK_GATE ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;


  TLATNCAX12M U0_TLATNCAX12M ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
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


module DATA_SYNC_BUS_WIDTH8_NUM_STAGES2_test_1 ( Unsync_bus, bus_enable, CLK, 
        RST, sync_bus, enable_pulse, test_si, test_so, test_se );
  input [7:0] Unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST, test_si, test_se;
  output enable_pulse, test_so;
  wire   pulse_reg, n1, n3, n5, n7, n9, n11, n13, n15, n17, n22;
  wire   [1:0] sync;
  assign test_so = sync[1];

  SDFFRQX2M pulse_reg_reg ( .D(sync[1]), .SI(enable_pulse), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(pulse_reg) );
  SDFFRQX2M \sync_reg[1]  ( .D(sync[0]), .SI(sync[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(sync[1]) );
  SDFFRQX2M \sync_bus_reg[7]  ( .D(n17), .SI(sync_bus[6]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[7]) );
  SDFFRQX2M \sync_bus_reg[4]  ( .D(n11), .SI(sync_bus[3]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[4]) );
  SDFFRQX2M \sync_bus_reg[5]  ( .D(n13), .SI(sync_bus[4]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[5]) );
  SDFFRQX2M \sync_bus_reg[6]  ( .D(n15), .SI(sync_bus[5]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[6]) );
  SDFFRQX2M \sync_bus_reg[3]  ( .D(n9), .SI(sync_bus[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[3]) );
  SDFFRQX2M \sync_bus_reg[0]  ( .D(n3), .SI(pulse_reg), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(sync_bus[0]) );
  SDFFRQX2M \sync_bus_reg[1]  ( .D(n5), .SI(sync_bus[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[1]) );
  SDFFRQX2M \sync_bus_reg[2]  ( .D(n7), .SI(sync_bus[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_bus[2]) );
  SDFFRQX2M enable_pulse_reg ( .D(n22), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(enable_pulse) );
  SDFFRQX2M \sync_reg[0]  ( .D(bus_enable), .SI(sync_bus[7]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync[0]) );
  INVX2M U3 ( .A(n1), .Y(n22) );
  NAND2BX2M U4 ( .AN(pulse_reg), .B(sync[1]), .Y(n1) );
  AO22X1M U5 ( .A0(Unsync_bus[0]), .A1(n22), .B0(sync_bus[0]), .B1(n1), .Y(n3)
         );
  AO22X1M U6 ( .A0(Unsync_bus[1]), .A1(n22), .B0(sync_bus[1]), .B1(n1), .Y(n5)
         );
  AO22X1M U7 ( .A0(Unsync_bus[2]), .A1(n22), .B0(sync_bus[2]), .B1(n1), .Y(n7)
         );
  AO22X1M U8 ( .A0(Unsync_bus[3]), .A1(n22), .B0(sync_bus[3]), .B1(n1), .Y(n9)
         );
  AO22X1M U9 ( .A0(Unsync_bus[4]), .A1(n22), .B0(sync_bus[4]), .B1(n1), .Y(n11) );
  AO22X1M U10 ( .A0(Unsync_bus[5]), .A1(n22), .B0(sync_bus[5]), .B1(n1), .Y(
        n13) );
  AO22X1M U11 ( .A0(Unsync_bus[6]), .A1(n22), .B0(sync_bus[6]), .B1(n1), .Y(
        n15) );
  AO22X1M U12 ( .A0(Unsync_bus[7]), .A1(n22), .B0(sync_bus[7]), .B1(n1), .Y(
        n17) );
endmodule


module FIFO_RD_Adrr_width3_test_1 ( CLK, RST, r_inc, wptr, rptr, r_addr, empty, 
        test_si, test_se );
  input [3:0] wptr;
  output [3:0] rptr;
  output [2:0] r_addr;
  input CLK, RST, r_inc, test_si, test_se;
  output empty;
  wire   n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18;

  SDFFRQX2M \bin_adrr_reg[3]  ( .D(n15), .SI(r_addr[2]), .SE(test_se), .CK(CLK), .RN(RST), .Q(rptr[3]) );
  SDFFRQX2M \bin_adrr_reg[2]  ( .D(n16), .SI(r_addr[1]), .SE(test_se), .CK(CLK), .RN(RST), .Q(r_addr[2]) );
  SDFFRQX2M \bin_adrr_reg[1]  ( .D(n17), .SI(n5), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(r_addr[1]) );
  SDFFRX1M \bin_adrr_reg[0]  ( .D(n18), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(r_addr[0]), .QN(n5) );
  INVX2M U8 ( .A(n10), .Y(empty) );
  XNOR2X2M U9 ( .A(rptr[1]), .B(wptr[1]), .Y(n11) );
  XNOR2X2M U10 ( .A(n5), .B(r_addr[1]), .Y(rptr[0]) );
  NOR2X2M U11 ( .A(n9), .B(n5), .Y(n8) );
  XNOR2X2M U12 ( .A(r_addr[2]), .B(n7), .Y(n16) );
  XNOR2X2M U13 ( .A(rptr[3]), .B(n6), .Y(n15) );
  NAND2BX2M U14 ( .AN(n7), .B(r_addr[2]), .Y(n6) );
  NAND4X2M U15 ( .A(n11), .B(n12), .C(n13), .D(n14), .Y(n10) );
  XNOR2X2M U16 ( .A(rptr[3]), .B(wptr[3]), .Y(n13) );
  XNOR2X2M U17 ( .A(rptr[0]), .B(wptr[0]), .Y(n12) );
  XNOR2X2M U18 ( .A(rptr[2]), .B(wptr[2]), .Y(n14) );
  NAND2X2M U19 ( .A(n8), .B(r_addr[1]), .Y(n7) );
  NAND2X2M U20 ( .A(r_inc), .B(n10), .Y(n9) );
  CLKXOR2X2M U21 ( .A(r_addr[1]), .B(r_addr[2]), .Y(rptr[1]) );
  CLKXOR2X2M U22 ( .A(rptr[3]), .B(r_addr[2]), .Y(rptr[2]) );
  CLKXOR2X2M U23 ( .A(r_addr[1]), .B(n8), .Y(n17) );
  CLKXOR2X2M U24 ( .A(n5), .B(n9), .Y(n18) );
endmodule


module FIFO_WR_Adrr_width3_test_1 ( CLK, RST, w_inc, rptr, wptr, w_addr, 
        w_full, test_si, test_se );
  input [3:0] rptr;
  output [3:0] wptr;
  output [2:0] w_addr;
  input CLK, RST, w_inc, test_si, test_se;
  output w_full;
  wire   n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18;

  SDFFRQX2M \bin_adrr_reg[3]  ( .D(n15), .SI(w_addr[2]), .SE(test_se), .CK(CLK), .RN(RST), .Q(wptr[3]) );
  SDFFRQX2M \bin_adrr_reg[2]  ( .D(n16), .SI(w_addr[1]), .SE(test_se), .CK(CLK), .RN(RST), .Q(w_addr[2]) );
  SDFFRQX2M \bin_adrr_reg[1]  ( .D(n17), .SI(w_addr[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(w_addr[1]) );
  SDFFRX1M \bin_adrr_reg[0]  ( .D(n18), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(w_addr[0]), .QN(n5) );
  NAND2X2M U8 ( .A(w_inc), .B(n6), .Y(n10) );
  INVX2M U9 ( .A(n6), .Y(w_full) );
  XNOR2X2M U10 ( .A(wptr[1]), .B(rptr[1]), .Y(n11) );
  XNOR2X2M U11 ( .A(n5), .B(w_addr[1]), .Y(wptr[0]) );
  NOR2X2M U12 ( .A(n10), .B(n5), .Y(n9) );
  XNOR2X2M U13 ( .A(w_addr[2]), .B(n8), .Y(n16) );
  XNOR2X2M U14 ( .A(wptr[3]), .B(n7), .Y(n15) );
  NAND2BX2M U15 ( .AN(n8), .B(w_addr[2]), .Y(n7) );
  NAND4X2M U16 ( .A(n11), .B(n12), .C(n13), .D(n14), .Y(n6) );
  CLKXOR2X2M U17 ( .A(wptr[3]), .B(rptr[3]), .Y(n14) );
  XNOR2X2M U18 ( .A(wptr[0]), .B(rptr[0]), .Y(n12) );
  CLKXOR2X2M U19 ( .A(rptr[2]), .B(wptr[2]), .Y(n13) );
  NAND2X2M U20 ( .A(n9), .B(w_addr[1]), .Y(n8) );
  CLKXOR2X2M U21 ( .A(wptr[3]), .B(w_addr[2]), .Y(wptr[2]) );
  CLKXOR2X2M U22 ( .A(w_addr[1]), .B(w_addr[2]), .Y(wptr[1]) );
  CLKXOR2X2M U23 ( .A(w_addr[1]), .B(n9), .Y(n17) );
  CLKXOR2X2M U24 ( .A(n5), .B(n10), .Y(n18) );
endmodule


module FIFO_Mem_DATA_WIDTH8_DEPTH_width8_Adrr_width3_test_1 ( CLK, RST, 
        WR_DATA, w_inc, w_full, w_addr, r_addr, R_DATA, test_si2, test_si1, 
        test_so2, test_so1, test_se );
  input [7:0] WR_DATA;
  input [2:0] w_addr;
  input [2:0] r_addr;
  output [7:0] R_DATA;
  input CLK, RST, w_inc, w_full, test_si2, test_si1, test_se;
  output test_so2, test_so1;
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
         \mem[0][4] , \mem[0][3] , \mem[0][2] , \mem[0][1] , \mem[0][0] , n75,
         n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89,
         n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102,
         n103, n104, n105, n106, n107, n108, n109, n110, n111, n112, n113,
         n114, n115, n116, n117, n118, n119, n120, n121, n122, n123, n124,
         n125, n126, n127, n128, n129, n130, n131, n132, n133, n134, n135,
         n136, n137, n138, n139, n140, n141, n142, n143, n144, n145, n146,
         n147, n148, n149, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74,
         n150, n151, n152, n153, n154, n155, n156, n157, n158, n159, n160,
         n161, n162, n163, n164, n165, n166, n167, n168, n169, n170, n171,
         n172, n173, n174, n175, n176, n177, n178, n179, n180, n184;
  assign N10 = r_addr[0];
  assign N11 = r_addr[1];
  assign N12 = r_addr[2];
  assign test_so2 = \mem[7][7] ;
  assign test_so1 = \mem[6][2] ;

  SDFFRQX2M \mem_reg[5][7]  ( .D(n133), .SI(\mem[5][6] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][7] ) );
  SDFFRQX2M \mem_reg[5][6]  ( .D(n132), .SI(\mem[5][5] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][6] ) );
  SDFFRQX2M \mem_reg[5][5]  ( .D(n131), .SI(\mem[5][4] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][5] ) );
  SDFFRQX2M \mem_reg[5][4]  ( .D(n130), .SI(\mem[5][3] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][4] ) );
  SDFFRQX2M \mem_reg[5][3]  ( .D(n129), .SI(\mem[5][2] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][3] ) );
  SDFFRQX2M \mem_reg[5][2]  ( .D(n128), .SI(\mem[5][1] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][2] ) );
  SDFFRQX2M \mem_reg[5][1]  ( .D(n127), .SI(\mem[5][0] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][1] ) );
  SDFFRQX2M \mem_reg[5][0]  ( .D(n126), .SI(\mem[4][7] ), .SE(n184), .CK(CLK), 
        .RN(n166), .Q(\mem[5][0] ) );
  SDFFRQX2M \mem_reg[1][7]  ( .D(n101), .SI(\mem[1][6] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][7] ) );
  SDFFRQX2M \mem_reg[1][6]  ( .D(n100), .SI(\mem[1][5] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][6] ) );
  SDFFRQX2M \mem_reg[1][5]  ( .D(n99), .SI(\mem[1][4] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][5] ) );
  SDFFRQX2M \mem_reg[1][4]  ( .D(n98), .SI(\mem[1][3] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][4] ) );
  SDFFRQX2M \mem_reg[1][3]  ( .D(n97), .SI(\mem[1][2] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][3] ) );
  SDFFRQX2M \mem_reg[1][2]  ( .D(n96), .SI(\mem[1][1] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][2] ) );
  SDFFRQX2M \mem_reg[1][1]  ( .D(n95), .SI(\mem[1][0] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][1] ) );
  SDFFRQX2M \mem_reg[1][0]  ( .D(n94), .SI(\mem[0][7] ), .SE(n184), .CK(CLK), 
        .RN(n169), .Q(\mem[1][0] ) );
  SDFFRQX2M \mem_reg[7][7]  ( .D(n149), .SI(\mem[7][6] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][7] ) );
  SDFFRQX2M \mem_reg[7][6]  ( .D(n148), .SI(\mem[7][5] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][6] ) );
  SDFFRQX2M \mem_reg[7][5]  ( .D(n147), .SI(\mem[7][4] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][5] ) );
  SDFFRQX2M \mem_reg[7][4]  ( .D(n146), .SI(\mem[7][3] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][4] ) );
  SDFFRQX2M \mem_reg[7][3]  ( .D(n145), .SI(\mem[7][2] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][3] ) );
  SDFFRQX2M \mem_reg[7][2]  ( .D(n144), .SI(\mem[7][1] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][2] ) );
  SDFFRQX2M \mem_reg[7][1]  ( .D(n143), .SI(\mem[7][0] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][1] ) );
  SDFFRQX2M \mem_reg[7][0]  ( .D(n142), .SI(\mem[6][7] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[7][0] ) );
  SDFFRQX2M \mem_reg[3][7]  ( .D(n117), .SI(\mem[3][6] ), .SE(n184), .CK(CLK), 
        .RN(n167), .Q(\mem[3][7] ) );
  SDFFRQX2M \mem_reg[3][6]  ( .D(n116), .SI(\mem[3][5] ), .SE(n184), .CK(CLK), 
        .RN(n167), .Q(\mem[3][6] ) );
  SDFFRQX2M \mem_reg[3][5]  ( .D(n115), .SI(\mem[3][4] ), .SE(n184), .CK(CLK), 
        .RN(n167), .Q(\mem[3][5] ) );
  SDFFRQX2M \mem_reg[3][4]  ( .D(n114), .SI(\mem[3][3] ), .SE(n184), .CK(CLK), 
        .RN(n167), .Q(\mem[3][4] ) );
  SDFFRQX2M \mem_reg[3][3]  ( .D(n113), .SI(\mem[3][2] ), .SE(n184), .CK(CLK), 
        .RN(n168), .Q(\mem[3][3] ) );
  SDFFRQX2M \mem_reg[3][2]  ( .D(n112), .SI(\mem[3][1] ), .SE(n184), .CK(CLK), 
        .RN(n168), .Q(\mem[3][2] ) );
  SDFFRQX2M \mem_reg[3][1]  ( .D(n111), .SI(\mem[3][0] ), .SE(n184), .CK(CLK), 
        .RN(n168), .Q(\mem[3][1] ) );
  SDFFRQX2M \mem_reg[3][0]  ( .D(n110), .SI(\mem[2][7] ), .SE(n184), .CK(CLK), 
        .RN(n168), .Q(\mem[3][0] ) );
  SDFFRQX2M \mem_reg[6][7]  ( .D(n141), .SI(\mem[6][6] ), .SE(n184), .CK(CLK), 
        .RN(n165), .Q(\mem[6][7] ) );
  SDFFRQX2M \mem_reg[6][6]  ( .D(n140), .SI(\mem[6][5] ), .SE(test_se), .CK(
        CLK), .RN(n165), .Q(\mem[6][6] ) );
  SDFFRQX2M \mem_reg[6][5]  ( .D(n139), .SI(\mem[6][4] ), .SE(test_se), .CK(
        CLK), .RN(n165), .Q(\mem[6][5] ) );
  SDFFRQX2M \mem_reg[6][4]  ( .D(n138), .SI(\mem[6][3] ), .SE(test_se), .CK(
        CLK), .RN(n165), .Q(\mem[6][4] ) );
  SDFFRQX2M \mem_reg[6][3]  ( .D(n137), .SI(test_si2), .SE(test_se), .CK(CLK), 
        .RN(n166), .Q(\mem[6][3] ) );
  SDFFRQX2M \mem_reg[6][2]  ( .D(n136), .SI(\mem[6][1] ), .SE(test_se), .CK(
        CLK), .RN(n166), .Q(\mem[6][2] ) );
  SDFFRQX2M \mem_reg[6][1]  ( .D(n135), .SI(\mem[6][0] ), .SE(test_se), .CK(
        CLK), .RN(n166), .Q(\mem[6][1] ) );
  SDFFRQX2M \mem_reg[6][0]  ( .D(n134), .SI(\mem[5][7] ), .SE(test_se), .CK(
        CLK), .RN(n166), .Q(\mem[6][0] ) );
  SDFFRQX2M \mem_reg[2][7]  ( .D(n109), .SI(\mem[2][6] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][7] ) );
  SDFFRQX2M \mem_reg[2][6]  ( .D(n108), .SI(\mem[2][5] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][6] ) );
  SDFFRQX2M \mem_reg[2][5]  ( .D(n107), .SI(\mem[2][4] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][5] ) );
  SDFFRQX2M \mem_reg[2][4]  ( .D(n106), .SI(\mem[2][3] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][4] ) );
  SDFFRQX2M \mem_reg[2][3]  ( .D(n105), .SI(\mem[2][2] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][3] ) );
  SDFFRQX2M \mem_reg[2][2]  ( .D(n104), .SI(\mem[2][1] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][2] ) );
  SDFFRQX2M \mem_reg[2][1]  ( .D(n103), .SI(\mem[2][0] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][1] ) );
  SDFFRQX2M \mem_reg[2][0]  ( .D(n102), .SI(\mem[1][7] ), .SE(test_se), .CK(
        CLK), .RN(n168), .Q(\mem[2][0] ) );
  SDFFRQX2M \mem_reg[4][7]  ( .D(n125), .SI(\mem[4][6] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][7] ) );
  SDFFRQX2M \mem_reg[4][6]  ( .D(n124), .SI(\mem[4][5] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][6] ) );
  SDFFRQX2M \mem_reg[4][5]  ( .D(n123), .SI(\mem[4][4] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][5] ) );
  SDFFRQX2M \mem_reg[4][4]  ( .D(n122), .SI(\mem[4][3] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][4] ) );
  SDFFRQX2M \mem_reg[4][3]  ( .D(n121), .SI(\mem[4][2] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][3] ) );
  SDFFRQX2M \mem_reg[4][2]  ( .D(n120), .SI(\mem[4][1] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][2] ) );
  SDFFRQX2M \mem_reg[4][1]  ( .D(n119), .SI(\mem[4][0] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][1] ) );
  SDFFRQX2M \mem_reg[4][0]  ( .D(n118), .SI(\mem[3][7] ), .SE(test_se), .CK(
        CLK), .RN(n167), .Q(\mem[4][0] ) );
  SDFFRQX2M \mem_reg[0][7]  ( .D(n93), .SI(\mem[0][6] ), .SE(test_se), .CK(CLK), .RN(n169), .Q(\mem[0][7] ) );
  SDFFRQX2M \mem_reg[0][6]  ( .D(n92), .SI(\mem[0][5] ), .SE(test_se), .CK(CLK), .RN(n169), .Q(\mem[0][6] ) );
  SDFFRQX2M \mem_reg[0][5]  ( .D(n91), .SI(\mem[0][4] ), .SE(test_se), .CK(CLK), .RN(n169), .Q(\mem[0][5] ) );
  SDFFRQX2M \mem_reg[0][4]  ( .D(n90), .SI(\mem[0][3] ), .SE(test_se), .CK(CLK), .RN(n169), .Q(\mem[0][4] ) );
  SDFFRQX2M \mem_reg[0][3]  ( .D(n89), .SI(\mem[0][2] ), .SE(test_se), .CK(CLK), .RN(n170), .Q(\mem[0][3] ) );
  SDFFRQX2M \mem_reg[0][2]  ( .D(n88), .SI(\mem[0][1] ), .SE(test_se), .CK(CLK), .RN(n170), .Q(\mem[0][2] ) );
  SDFFRQX2M \mem_reg[0][1]  ( .D(n87), .SI(\mem[0][0] ), .SE(test_se), .CK(CLK), .RN(n170), .Q(\mem[0][1] ) );
  SDFFRQX2M \mem_reg[0][0]  ( .D(n86), .SI(test_si1), .SE(test_se), .CK(CLK), 
        .RN(n170), .Q(\mem[0][0] ) );
  BUFX2M U66 ( .A(n83), .Y(n159) );
  BUFX2M U67 ( .A(n84), .Y(n158) );
  BUFX2M U68 ( .A(n85), .Y(n157) );
  BUFX2M U69 ( .A(n79), .Y(n160) );
  BUFX2M U70 ( .A(n77), .Y(n162) );
  BUFX2M U71 ( .A(n78), .Y(n161) );
  BUFX2M U72 ( .A(n164), .Y(n169) );
  BUFX2M U73 ( .A(n164), .Y(n168) );
  BUFX2M U74 ( .A(n163), .Y(n167) );
  BUFX2M U75 ( .A(n163), .Y(n166) );
  BUFX2M U76 ( .A(n163), .Y(n165) );
  BUFX2M U77 ( .A(n164), .Y(n170) );
  NOR2BX2M U78 ( .AN(w_inc), .B(w_full), .Y(n80) );
  BUFX2M U79 ( .A(RST), .Y(n164) );
  BUFX2M U80 ( .A(RST), .Y(n163) );
  NAND3X2M U81 ( .A(n179), .B(n180), .C(n82), .Y(n81) );
  NAND3X2M U82 ( .A(n179), .B(n180), .C(n76), .Y(n75) );
  NOR2BX2M U83 ( .AN(n80), .B(w_addr[2]), .Y(n76) );
  INVX2M U84 ( .A(WR_DATA[0]), .Y(n178) );
  OAI2BB2X1M U85 ( .B0(n75), .B1(n178), .A0N(\mem[0][0] ), .A1N(n75), .Y(n86)
         );
  OAI2BB2X1M U86 ( .B0(n75), .B1(n177), .A0N(\mem[0][1] ), .A1N(n75), .Y(n87)
         );
  OAI2BB2X1M U87 ( .B0(n75), .B1(n176), .A0N(\mem[0][2] ), .A1N(n75), .Y(n88)
         );
  OAI2BB2X1M U88 ( .B0(n75), .B1(n175), .A0N(\mem[0][3] ), .A1N(n75), .Y(n89)
         );
  OAI2BB2X1M U89 ( .B0(n75), .B1(n174), .A0N(\mem[0][4] ), .A1N(n75), .Y(n90)
         );
  OAI2BB2X1M U90 ( .B0(n75), .B1(n173), .A0N(\mem[0][5] ), .A1N(n75), .Y(n91)
         );
  OAI2BB2X1M U91 ( .B0(n75), .B1(n172), .A0N(\mem[0][6] ), .A1N(n75), .Y(n92)
         );
  OAI2BB2X1M U92 ( .B0(n75), .B1(n171), .A0N(\mem[0][7] ), .A1N(n75), .Y(n93)
         );
  OAI2BB2X1M U93 ( .B0(n178), .B1(n81), .A0N(\mem[4][0] ), .A1N(n81), .Y(n118)
         );
  OAI2BB2X1M U94 ( .B0(n177), .B1(n81), .A0N(\mem[4][1] ), .A1N(n81), .Y(n119)
         );
  OAI2BB2X1M U95 ( .B0(n176), .B1(n81), .A0N(\mem[4][2] ), .A1N(n81), .Y(n120)
         );
  OAI2BB2X1M U96 ( .B0(n175), .B1(n81), .A0N(\mem[4][3] ), .A1N(n81), .Y(n121)
         );
  OAI2BB2X1M U97 ( .B0(n174), .B1(n81), .A0N(\mem[4][4] ), .A1N(n81), .Y(n122)
         );
  OAI2BB2X1M U98 ( .B0(n173), .B1(n81), .A0N(\mem[4][5] ), .A1N(n81), .Y(n123)
         );
  OAI2BB2X1M U99 ( .B0(n172), .B1(n81), .A0N(\mem[4][6] ), .A1N(n81), .Y(n124)
         );
  OAI2BB2X1M U100 ( .B0(n171), .B1(n81), .A0N(\mem[4][7] ), .A1N(n81), .Y(n125) );
  BUFX4M U101 ( .A(N10), .Y(n156) );
  INVX2M U102 ( .A(WR_DATA[1]), .Y(n177) );
  INVX2M U103 ( .A(WR_DATA[2]), .Y(n176) );
  INVX2M U104 ( .A(WR_DATA[3]), .Y(n175) );
  INVX2M U105 ( .A(WR_DATA[4]), .Y(n174) );
  INVX2M U106 ( .A(WR_DATA[5]), .Y(n173) );
  INVX2M U107 ( .A(WR_DATA[6]), .Y(n172) );
  INVX2M U108 ( .A(WR_DATA[7]), .Y(n171) );
  OAI2BB2X1M U109 ( .B0(n178), .B1(n162), .A0N(\mem[1][0] ), .A1N(n162), .Y(
        n94) );
  OAI2BB2X1M U110 ( .B0(n177), .B1(n162), .A0N(\mem[1][1] ), .A1N(n162), .Y(
        n95) );
  OAI2BB2X1M U111 ( .B0(n176), .B1(n162), .A0N(\mem[1][2] ), .A1N(n162), .Y(
        n96) );
  OAI2BB2X1M U112 ( .B0(n175), .B1(n162), .A0N(\mem[1][3] ), .A1N(n162), .Y(
        n97) );
  OAI2BB2X1M U113 ( .B0(n174), .B1(n162), .A0N(\mem[1][4] ), .A1N(n162), .Y(
        n98) );
  OAI2BB2X1M U114 ( .B0(n173), .B1(n162), .A0N(\mem[1][5] ), .A1N(n162), .Y(
        n99) );
  OAI2BB2X1M U115 ( .B0(n172), .B1(n162), .A0N(\mem[1][6] ), .A1N(n162), .Y(
        n100) );
  OAI2BB2X1M U116 ( .B0(n171), .B1(n162), .A0N(\mem[1][7] ), .A1N(n162), .Y(
        n101) );
  OAI2BB2X1M U117 ( .B0(n178), .B1(n161), .A0N(\mem[2][0] ), .A1N(n161), .Y(
        n102) );
  OAI2BB2X1M U118 ( .B0(n177), .B1(n161), .A0N(\mem[2][1] ), .A1N(n161), .Y(
        n103) );
  OAI2BB2X1M U119 ( .B0(n176), .B1(n161), .A0N(\mem[2][2] ), .A1N(n161), .Y(
        n104) );
  OAI2BB2X1M U120 ( .B0(n175), .B1(n161), .A0N(\mem[2][3] ), .A1N(n161), .Y(
        n105) );
  OAI2BB2X1M U121 ( .B0(n174), .B1(n161), .A0N(\mem[2][4] ), .A1N(n161), .Y(
        n106) );
  OAI2BB2X1M U122 ( .B0(n173), .B1(n161), .A0N(\mem[2][5] ), .A1N(n161), .Y(
        n107) );
  OAI2BB2X1M U123 ( .B0(n172), .B1(n161), .A0N(\mem[2][6] ), .A1N(n161), .Y(
        n108) );
  OAI2BB2X1M U124 ( .B0(n171), .B1(n161), .A0N(\mem[2][7] ), .A1N(n161), .Y(
        n109) );
  OAI2BB2X1M U125 ( .B0(n178), .B1(n160), .A0N(\mem[3][0] ), .A1N(n160), .Y(
        n110) );
  OAI2BB2X1M U126 ( .B0(n177), .B1(n160), .A0N(\mem[3][1] ), .A1N(n160), .Y(
        n111) );
  OAI2BB2X1M U127 ( .B0(n176), .B1(n160), .A0N(\mem[3][2] ), .A1N(n160), .Y(
        n112) );
  OAI2BB2X1M U128 ( .B0(n175), .B1(n160), .A0N(\mem[3][3] ), .A1N(n160), .Y(
        n113) );
  OAI2BB2X1M U129 ( .B0(n174), .B1(n160), .A0N(\mem[3][4] ), .A1N(n160), .Y(
        n114) );
  OAI2BB2X1M U130 ( .B0(n173), .B1(n160), .A0N(\mem[3][5] ), .A1N(n160), .Y(
        n115) );
  OAI2BB2X1M U131 ( .B0(n172), .B1(n160), .A0N(\mem[3][6] ), .A1N(n160), .Y(
        n116) );
  OAI2BB2X1M U132 ( .B0(n171), .B1(n160), .A0N(\mem[3][7] ), .A1N(n160), .Y(
        n117) );
  OAI2BB2X1M U133 ( .B0(n178), .B1(n159), .A0N(\mem[5][0] ), .A1N(n159), .Y(
        n126) );
  OAI2BB2X1M U134 ( .B0(n177), .B1(n159), .A0N(\mem[5][1] ), .A1N(n159), .Y(
        n127) );
  OAI2BB2X1M U135 ( .B0(n176), .B1(n159), .A0N(\mem[5][2] ), .A1N(n159), .Y(
        n128) );
  OAI2BB2X1M U136 ( .B0(n175), .B1(n159), .A0N(\mem[5][3] ), .A1N(n159), .Y(
        n129) );
  OAI2BB2X1M U137 ( .B0(n174), .B1(n159), .A0N(\mem[5][4] ), .A1N(n159), .Y(
        n130) );
  OAI2BB2X1M U138 ( .B0(n173), .B1(n159), .A0N(\mem[5][5] ), .A1N(n159), .Y(
        n131) );
  OAI2BB2X1M U139 ( .B0(n172), .B1(n159), .A0N(\mem[5][6] ), .A1N(n159), .Y(
        n132) );
  OAI2BB2X1M U140 ( .B0(n171), .B1(n159), .A0N(\mem[5][7] ), .A1N(n159), .Y(
        n133) );
  OAI2BB2X1M U141 ( .B0(n178), .B1(n158), .A0N(\mem[6][0] ), .A1N(n158), .Y(
        n134) );
  OAI2BB2X1M U142 ( .B0(n177), .B1(n158), .A0N(\mem[6][1] ), .A1N(n158), .Y(
        n135) );
  OAI2BB2X1M U143 ( .B0(n176), .B1(n158), .A0N(\mem[6][2] ), .A1N(n158), .Y(
        n136) );
  OAI2BB2X1M U144 ( .B0(n175), .B1(n158), .A0N(\mem[6][3] ), .A1N(n158), .Y(
        n137) );
  OAI2BB2X1M U145 ( .B0(n174), .B1(n158), .A0N(\mem[6][4] ), .A1N(n158), .Y(
        n138) );
  OAI2BB2X1M U146 ( .B0(n173), .B1(n158), .A0N(\mem[6][5] ), .A1N(n158), .Y(
        n139) );
  OAI2BB2X1M U147 ( .B0(n172), .B1(n158), .A0N(\mem[6][6] ), .A1N(n158), .Y(
        n140) );
  OAI2BB2X1M U148 ( .B0(n171), .B1(n158), .A0N(\mem[6][7] ), .A1N(n158), .Y(
        n141) );
  OAI2BB2X1M U149 ( .B0(n178), .B1(n157), .A0N(\mem[7][0] ), .A1N(n157), .Y(
        n142) );
  OAI2BB2X1M U150 ( .B0(n177), .B1(n157), .A0N(\mem[7][1] ), .A1N(n157), .Y(
        n143) );
  OAI2BB2X1M U151 ( .B0(n176), .B1(n157), .A0N(\mem[7][2] ), .A1N(n157), .Y(
        n144) );
  OAI2BB2X1M U152 ( .B0(n175), .B1(n157), .A0N(\mem[7][3] ), .A1N(n157), .Y(
        n145) );
  OAI2BB2X1M U153 ( .B0(n174), .B1(n157), .A0N(\mem[7][4] ), .A1N(n157), .Y(
        n146) );
  OAI2BB2X1M U154 ( .B0(n173), .B1(n157), .A0N(\mem[7][5] ), .A1N(n157), .Y(
        n147) );
  OAI2BB2X1M U155 ( .B0(n172), .B1(n157), .A0N(\mem[7][6] ), .A1N(n157), .Y(
        n148) );
  OAI2BB2X1M U156 ( .B0(n171), .B1(n157), .A0N(\mem[7][7] ), .A1N(n157), .Y(
        n149) );
  AND2X2M U157 ( .A(w_addr[2]), .B(n80), .Y(n82) );
  MX2X2M U158 ( .A(n153), .B(n152), .S0(N12), .Y(R_DATA[6]) );
  MX4X1M U159 ( .A(\mem[0][6] ), .B(\mem[1][6] ), .C(\mem[2][6] ), .D(
        \mem[3][6] ), .S0(n156), .S1(N11), .Y(n153) );
  MX4X1M U160 ( .A(\mem[4][6] ), .B(\mem[5][6] ), .C(\mem[6][6] ), .D(
        \mem[7][6] ), .S0(n156), .S1(N11), .Y(n152) );
  NAND3X2M U161 ( .A(n76), .B(n180), .C(w_addr[0]), .Y(n77) );
  NAND3X2M U162 ( .A(n76), .B(n179), .C(w_addr[1]), .Y(n78) );
  NAND3X2M U163 ( .A(w_addr[0]), .B(n76), .C(w_addr[1]), .Y(n79) );
  NAND3X2M U164 ( .A(w_addr[1]), .B(w_addr[0]), .C(n82), .Y(n85) );
  NAND3X2M U165 ( .A(w_addr[0]), .B(n180), .C(n82), .Y(n83) );
  NAND3X2M U166 ( .A(w_addr[1]), .B(n179), .C(n82), .Y(n84) );
  MX2X2M U167 ( .A(n72), .B(n71), .S0(N12), .Y(R_DATA[3]) );
  MX4X1M U168 ( .A(\mem[0][3] ), .B(\mem[1][3] ), .C(\mem[2][3] ), .D(
        \mem[3][3] ), .S0(n156), .S1(N11), .Y(n72) );
  MX4X1M U169 ( .A(\mem[4][3] ), .B(\mem[5][3] ), .C(\mem[6][3] ), .D(
        \mem[7][3] ), .S0(n156), .S1(N11), .Y(n71) );
  MX2X2M U170 ( .A(n151), .B(n150), .S0(N12), .Y(R_DATA[5]) );
  MX4X1M U171 ( .A(\mem[0][5] ), .B(\mem[1][5] ), .C(\mem[2][5] ), .D(
        \mem[3][5] ), .S0(n156), .S1(N11), .Y(n151) );
  MX4X1M U172 ( .A(\mem[4][5] ), .B(\mem[5][5] ), .C(\mem[6][5] ), .D(
        \mem[7][5] ), .S0(n156), .S1(N11), .Y(n150) );
  MX2X2M U173 ( .A(n68), .B(n67), .S0(N12), .Y(R_DATA[1]) );
  MX4X1M U174 ( .A(\mem[0][1] ), .B(\mem[1][1] ), .C(\mem[2][1] ), .D(
        \mem[3][1] ), .S0(n156), .S1(N11), .Y(n68) );
  MX4X1M U175 ( .A(\mem[4][1] ), .B(\mem[5][1] ), .C(\mem[6][1] ), .D(
        \mem[7][1] ), .S0(n156), .S1(N11), .Y(n67) );
  MX2X2M U176 ( .A(n155), .B(n154), .S0(N12), .Y(R_DATA[7]) );
  MX4X1M U177 ( .A(\mem[0][7] ), .B(\mem[1][7] ), .C(\mem[2][7] ), .D(
        \mem[3][7] ), .S0(n156), .S1(N11), .Y(n155) );
  MX4X1M U178 ( .A(\mem[4][7] ), .B(\mem[5][7] ), .C(\mem[6][7] ), .D(
        \mem[7][7] ), .S0(n156), .S1(N11), .Y(n154) );
  MX2X2M U179 ( .A(n70), .B(n69), .S0(N12), .Y(R_DATA[2]) );
  MX4X1M U180 ( .A(\mem[0][2] ), .B(\mem[1][2] ), .C(\mem[2][2] ), .D(
        \mem[3][2] ), .S0(n156), .S1(N11), .Y(n70) );
  MX4X1M U181 ( .A(\mem[4][2] ), .B(\mem[5][2] ), .C(\mem[6][2] ), .D(
        \mem[7][2] ), .S0(n156), .S1(N11), .Y(n69) );
  MX2X2M U182 ( .A(n74), .B(n73), .S0(N12), .Y(R_DATA[4]) );
  MX4X1M U183 ( .A(\mem[0][4] ), .B(\mem[1][4] ), .C(\mem[2][4] ), .D(
        \mem[3][4] ), .S0(n156), .S1(N11), .Y(n74) );
  MX4X1M U184 ( .A(\mem[4][4] ), .B(\mem[5][4] ), .C(\mem[6][4] ), .D(
        \mem[7][4] ), .S0(n156), .S1(N11), .Y(n73) );
  MX2X2M U185 ( .A(n66), .B(n65), .S0(N12), .Y(R_DATA[0]) );
  MX4X1M U186 ( .A(\mem[0][0] ), .B(\mem[1][0] ), .C(\mem[2][0] ), .D(
        \mem[3][0] ), .S0(n156), .S1(N11), .Y(n66) );
  MX4X1M U187 ( .A(\mem[4][0] ), .B(\mem[5][0] ), .C(\mem[6][0] ), .D(
        \mem[7][0] ), .S0(n156), .S1(N11), .Y(n65) );
  INVX2M U188 ( .A(w_addr[0]), .Y(n179) );
  INVX2M U189 ( .A(w_addr[1]), .Y(n180) );
  DLY1X1M U190 ( .A(test_se), .Y(n184) );
endmodule


module DF_SYNC_Adrr_width3_test_0 ( CLK, RST, A_SYNC, SYNC, test_si, test_se
 );
  input [3:0] A_SYNC;
  output [3:0] SYNC;
  input CLK, RST, test_si, test_se;

  wire   [3:0] f1;

  SDFFRQX2M \f2_reg[1]  ( .D(f1[1]), .SI(SYNC[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(SYNC[1]) );
  SDFFRQX2M \f2_reg[0]  ( .D(f1[0]), .SI(f1[3]), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(SYNC[0]) );
  SDFFRQX2M \f2_reg[3]  ( .D(f1[3]), .SI(SYNC[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(SYNC[3]) );
  SDFFRQX2M \f2_reg[2]  ( .D(f1[2]), .SI(SYNC[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(SYNC[2]) );
  SDFFRQX2M \f1_reg[3]  ( .D(A_SYNC[3]), .SI(f1[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[3]) );
  SDFFRQX2M \f1_reg[2]  ( .D(A_SYNC[2]), .SI(f1[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[2]) );
  SDFFRQX2M \f1_reg[1]  ( .D(A_SYNC[1]), .SI(f1[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[1]) );
  SDFFRQX2M \f1_reg[0]  ( .D(A_SYNC[0]), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[0]) );
endmodule


module DF_SYNC_Adrr_width3_test_1 ( CLK, RST, A_SYNC, SYNC, test_si, test_se
 );
  input [3:0] A_SYNC;
  output [3:0] SYNC;
  input CLK, RST, test_si, test_se;

  wire   [3:0] f1;

  SDFFRQX2M \f2_reg[3]  ( .D(f1[3]), .SI(SYNC[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(SYNC[3]) );
  SDFFRQX2M \f2_reg[2]  ( .D(f1[2]), .SI(SYNC[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(SYNC[2]) );
  SDFFRQX2M \f2_reg[1]  ( .D(f1[1]), .SI(SYNC[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(SYNC[1]) );
  SDFFRQX2M \f2_reg[0]  ( .D(f1[0]), .SI(f1[3]), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(SYNC[0]) );
  SDFFRQX2M \f1_reg[3]  ( .D(A_SYNC[3]), .SI(f1[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[3]) );
  SDFFRQX2M \f1_reg[2]  ( .D(A_SYNC[2]), .SI(f1[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[2]) );
  SDFFRQX2M \f1_reg[1]  ( .D(A_SYNC[1]), .SI(f1[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[1]) );
  SDFFRQX2M \f1_reg[0]  ( .D(A_SYNC[0]), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(f1[0]) );
endmodule


module FIFO_TOP_DATA_WIDTH8_test_1 ( W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, 
        WR_DATA, RD_DATA, FULL, EMPTY, test_si2, test_si1, test_so2, test_so1, 
        test_se );
  input [7:0] WR_DATA;
  output [7:0] RD_DATA;
  input W_CLK, W_RST, W_INC, R_CLK, R_RST, R_INC, test_si2, test_si1, test_se;
  output FULL, EMPTY, test_so2, test_so1;
  wire   n1, n2, n3;
  wire   [2:0] waddr;
  wire   [2:0] raddr;
  wire   [3:0] wptr;
  wire   [3:0] rq2_wptr;
  wire   [3:0] rptr;
  wire   [3:0] rq2_rptr;
  assign test_so2 = rq2_wptr[3];

  FIFO_Mem_DATA_WIDTH8_DEPTH_width8_Adrr_width3_test_1 DUT_MEM ( .CLK(W_CLK), 
        .RST(n1), .WR_DATA(WR_DATA), .w_inc(W_INC), .w_full(FULL), .w_addr(
        waddr), .r_addr(raddr), .R_DATA(RD_DATA), .test_si2(test_si2), 
        .test_si1(wptr[3]), .test_so2(n3), .test_so1(test_so1), .test_se(
        test_se) );
  DF_SYNC_Adrr_width3_test_1 DUT_SYNC_WR ( .CLK(R_CLK), .RST(R_RST), .A_SYNC(
        wptr), .SYNC(rq2_wptr), .test_si(rq2_rptr[3]), .test_se(test_se) );
  DF_SYNC_Adrr_width3_test_0 DUT_SYNC_RD ( .CLK(W_CLK), .RST(n1), .A_SYNC(rptr), .SYNC(rq2_rptr), .test_si(n3), .test_se(test_se) );
  FIFO_WR_Adrr_width3_test_1 DUT_FIFO_WR ( .CLK(W_CLK), .RST(n1), .w_inc(W_INC), .rptr(rq2_rptr), .wptr(wptr), .w_addr(waddr), .w_full(FULL), .test_si(
        rptr[3]), .test_se(test_se) );
  FIFO_RD_Adrr_width3_test_1 DUT_FIFO_RD ( .CLK(R_CLK), .RST(R_RST), .r_inc(
        R_INC), .wptr(rq2_wptr), .rptr(rptr), .r_addr(raddr), .empty(EMPTY), 
        .test_si(test_si1), .test_se(test_se) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(W_RST), .Y(n2) );
endmodule


module RST_SYNC_NUM_STAGES2_test_0 ( RST, CLK, SYNC_RST, test_si, test_so, 
        test_se );
  input RST, CLK, test_si, test_se;
  output SYNC_RST, test_so;
  wire   \SYNC[1] ;
  assign test_so = \SYNC[1] ;

  SDFFRQX2M \SYNC_reg[1]  ( .D(1'b1), .SI(SYNC_RST), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(\SYNC[1] ) );
  SDFFRQX1M \SYNC_reg[0]  ( .D(\SYNC[1] ), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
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


module ClkDiv_WIDTH8_test_0 ( I_ref_clk, I_rst_n, I_clk_en, I_div_ratio, 
        o_div_clk, test_si, test_so, test_se );
  input [7:0] I_div_ratio;
  input I_ref_clk, I_rst_n, I_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, o_div_clk_temp, N11, N12, N13, N14, N15, N16, N17, N18, N19, N23,
         N24, N25, N26, N27, N28, N29, N30, N41, N42, N43, N44, N45, N46, N47,
         N48, n16, n26, n28, n30, n32, n34, n36, n38, n40, n1, n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n42, n43, n44, n45, n46, n47,
         n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61,
         n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75,
         n76, n77, n78, n79, n80, n81, n82, n83;
  wire   [7:0] div_ratio_temp;
  wire   [7:0] CLK_COUNTER;
  assign test_so = N0;

  ClkDiv_WIDTH8_0_DW01_inc_0 add_42 ( .A(CLK_COUNTER), .SUM({N30, N29, N28, 
        N27, N26, N25, N24, N23}) );
  SDFFRQX2M o_div_clk_temp_reg ( .D(n16), .SI(div_ratio_temp[7]), .SE(test_se), 
        .CK(I_ref_clk), .RN(I_rst_n), .Q(o_div_clk_temp) );
  SDFFRQX2M \div_ratio_temp_reg[7]  ( .D(n40), .SI(div_ratio_temp[6]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[7]) );
  SDFFRQX2M \div_ratio_temp_reg[6]  ( .D(n38), .SI(div_ratio_temp[5]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[6]) );
  SDFFRQX2M \div_ratio_temp_reg[5]  ( .D(n36), .SI(div_ratio_temp[4]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[5]) );
  SDFFRQX2M \div_ratio_temp_reg[4]  ( .D(n34), .SI(div_ratio_temp[3]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[4]) );
  SDFFRQX2M \div_ratio_temp_reg[3]  ( .D(n32), .SI(div_ratio_temp[2]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[3]) );
  SDFFRQX2M \div_ratio_temp_reg[2]  ( .D(n30), .SI(div_ratio_temp[1]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[2]) );
  SDFFRQX2M \div_ratio_temp_reg[1]  ( .D(n28), .SI(div_ratio_temp[0]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[1]) );
  SDFFRQX2M \div_ratio_temp_reg[0]  ( .D(n26), .SI(CLK_COUNTER[7]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[0]) );
  SDFFRQX2M \CLK_COUNTER_reg[7]  ( .D(N48), .SI(CLK_COUNTER[6]), .SE(test_se), 
        .CK(I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[7]) );
  SDFFRQX2M \CLK_COUNTER_reg[6]  ( .D(N47), .SI(n56), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[6]) );
  SDFFRQX2M \CLK_COUNTER_reg[5]  ( .D(N46), .SI(n55), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[5]) );
  SDFFRQX2M \CLK_COUNTER_reg[3]  ( .D(N44), .SI(n61), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[3]) );
  SDFFRQX2M \CLK_COUNTER_reg[4]  ( .D(N45), .SI(n62), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[4]) );
  SDFFRQX2M \CLK_COUNTER_reg[0]  ( .D(N41), .SI(test_si), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[0]) );
  SDFFRQX2M \CLK_COUNTER_reg[1]  ( .D(N42), .SI(n67), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[1]) );
  SDFFRQX2M \CLK_COUNTER_reg[2]  ( .D(N43), .SI(n68), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[2]) );
  SDFFRQX2M temp_reg ( .D(n83), .SI(o_div_clk_temp), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(N0) );
  OR4X1M U3 ( .A(n46), .B(n45), .C(n44), .D(n43), .Y(n1) );
  OR2X2M U4 ( .A(I_div_ratio[1]), .B(I_div_ratio[0]), .Y(n2) );
  NAND2X2M U5 ( .A(I_clk_en), .B(n71), .Y(n47) );
  MX2X2M U6 ( .A(I_ref_clk), .B(o_div_clk_temp), .S0(N0), .Y(o_div_clk) );
  CLKINVX1M U7 ( .A(I_div_ratio[0]), .Y(N11) );
  OAI2BB1X1M U8 ( .A0N(I_div_ratio[0]), .A1N(I_div_ratio[1]), .B0(n2), .Y(N12)
         );
  OR2X1M U9 ( .A(n2), .B(I_div_ratio[2]), .Y(n3) );
  OAI2BB1X1M U10 ( .A0N(n2), .A1N(I_div_ratio[2]), .B0(n3), .Y(N13) );
  OR2X1M U11 ( .A(n3), .B(I_div_ratio[3]), .Y(n4) );
  OAI2BB1X1M U12 ( .A0N(n3), .A1N(I_div_ratio[3]), .B0(n4), .Y(N14) );
  OR2X1M U13 ( .A(n4), .B(I_div_ratio[4]), .Y(n5) );
  OAI2BB1X1M U14 ( .A0N(n4), .A1N(I_div_ratio[4]), .B0(n5), .Y(N15) );
  OR2X1M U15 ( .A(n5), .B(I_div_ratio[5]), .Y(n6) );
  OAI2BB1X1M U16 ( .A0N(n5), .A1N(I_div_ratio[5]), .B0(n6), .Y(N16) );
  OR2X1M U17 ( .A(n6), .B(I_div_ratio[6]), .Y(n7) );
  OAI2BB1X1M U18 ( .A0N(n6), .A1N(I_div_ratio[6]), .B0(n7), .Y(N17) );
  NOR2X1M U19 ( .A(n7), .B(I_div_ratio[7]), .Y(N19) );
  AO21XLM U20 ( .A0(n7), .A1(I_div_ratio[7]), .B0(N19), .Y(N18) );
  XNOR2X1M U21 ( .A(N17), .B(CLK_COUNTER[6]), .Y(n11) );
  XNOR2X1M U22 ( .A(N16), .B(CLK_COUNTER[5]), .Y(n10) );
  XNOR2X1M U23 ( .A(N15), .B(CLK_COUNTER[4]), .Y(n9) );
  XNOR2X1M U24 ( .A(N14), .B(CLK_COUNTER[3]), .Y(n8) );
  NAND4X1M U25 ( .A(n11), .B(n10), .C(n9), .D(n8), .Y(n46) );
  NOR2BX1M U26 ( .AN(N11), .B(CLK_COUNTER[0]), .Y(n12) );
  OAI2B2X1M U27 ( .A1N(CLK_COUNTER[1]), .A0(n12), .B0(N12), .B1(n12), .Y(n42)
         );
  NOR2BX1M U28 ( .AN(CLK_COUNTER[0]), .B(N11), .Y(n13) );
  OAI2B2X1M U29 ( .A1N(N12), .A0(n13), .B0(CLK_COUNTER[1]), .B1(n13), .Y(n14)
         );
  NAND3BX1M U30 ( .AN(N19), .B(n42), .C(n14), .Y(n45) );
  CLKXOR2X2M U49 ( .A(N18), .B(CLK_COUNTER[7]), .Y(n44) );
  CLKXOR2X2M U50 ( .A(N13), .B(CLK_COUNTER[2]), .Y(n43) );
  CLKMX2X2M U51 ( .A(I_div_ratio[7]), .B(div_ratio_temp[7]), .S0(n47), .Y(n40)
         );
  CLKMX2X2M U52 ( .A(I_div_ratio[6]), .B(div_ratio_temp[6]), .S0(n47), .Y(n38)
         );
  CLKMX2X2M U53 ( .A(I_div_ratio[5]), .B(div_ratio_temp[5]), .S0(n47), .Y(n36)
         );
  CLKMX2X2M U54 ( .A(I_div_ratio[4]), .B(div_ratio_temp[4]), .S0(n47), .Y(n34)
         );
  CLKMX2X2M U55 ( .A(I_div_ratio[3]), .B(div_ratio_temp[3]), .S0(n47), .Y(n32)
         );
  CLKMX2X2M U56 ( .A(I_div_ratio[2]), .B(div_ratio_temp[2]), .S0(n47), .Y(n30)
         );
  CLKMX2X2M U57 ( .A(I_div_ratio[1]), .B(div_ratio_temp[1]), .S0(n47), .Y(n28)
         );
  CLKMX2X2M U58 ( .A(I_div_ratio[0]), .B(div_ratio_temp[0]), .S0(n47), .Y(n26)
         );
  CLKMX2X2M U59 ( .A(o_div_clk_temp), .B(n48), .S0(n83), .Y(n16) );
  OAI21X1M U60 ( .A0(CLK_COUNTER[7]), .A1(n49), .B0(n50), .Y(n48) );
  AOI2B1X1M U61 ( .A1N(CLK_COUNTER[6]), .A0(I_div_ratio[7]), .B0(n51), .Y(n49)
         );
  AOI221XLM U62 ( .A0(CLK_COUNTER[5]), .A1(n52), .B0(CLK_COUNTER[6]), .B1(n53), 
        .C0(n54), .Y(n51) );
  AOI221XLM U63 ( .A0(I_div_ratio[5]), .A1(n55), .B0(I_div_ratio[6]), .B1(n56), 
        .C0(n57), .Y(n54) );
  AOI221XLM U64 ( .A0(CLK_COUNTER[3]), .A1(n58), .B0(CLK_COUNTER[4]), .B1(n59), 
        .C0(n60), .Y(n57) );
  AOI221XLM U65 ( .A0(I_div_ratio[3]), .A1(n61), .B0(I_div_ratio[4]), .B1(n62), 
        .C0(n63), .Y(n60) );
  AOI211X1M U66 ( .A0(CLK_COUNTER[2]), .A1(n64), .B0(n65), .C0(n66), .Y(n63)
         );
  AOI31X1M U67 ( .A0(n67), .A1(n68), .A2(I_div_ratio[1]), .B0(I_div_ratio[2]), 
        .Y(n66) );
  AOI21X1M U68 ( .A0(I_div_ratio[1]), .A1(n67), .B0(n68), .Y(n65) );
  CLKINVX1M U69 ( .A(CLK_COUNTER[1]), .Y(n68) );
  CLKINVX1M U70 ( .A(CLK_COUNTER[0]), .Y(n67) );
  CLKINVX1M U71 ( .A(CLK_COUNTER[3]), .Y(n62) );
  CLKINVX1M U72 ( .A(CLK_COUNTER[2]), .Y(n61) );
  CLKINVX1M U73 ( .A(I_div_ratio[5]), .Y(n59) );
  CLKINVX1M U74 ( .A(I_div_ratio[4]), .Y(n58) );
  CLKINVX1M U75 ( .A(CLK_COUNTER[5]), .Y(n56) );
  CLKINVX1M U76 ( .A(CLK_COUNTER[4]), .Y(n55) );
  CLKINVX1M U77 ( .A(I_div_ratio[7]), .Y(n53) );
  CLKINVX1M U78 ( .A(I_div_ratio[6]), .Y(n52) );
  NOR2BX1M U79 ( .AN(N30), .B(n69), .Y(N48) );
  NOR2BX1M U80 ( .AN(N29), .B(n69), .Y(N47) );
  NOR2BX1M U81 ( .AN(N28), .B(n69), .Y(N46) );
  NOR2BX1M U82 ( .AN(N27), .B(n69), .Y(N45) );
  NOR2BX1M U83 ( .AN(N26), .B(n69), .Y(N44) );
  NOR2BX1M U84 ( .AN(N25), .B(n69), .Y(N43) );
  NOR2BX1M U85 ( .AN(N24), .B(n69), .Y(N42) );
  NAND3X1M U86 ( .A(n83), .B(n1), .C(n50), .Y(n69) );
  CLKINVX1M U87 ( .A(n47), .Y(n83) );
  AOI21X1M U88 ( .A0(n50), .A1(n70), .B0(n47), .Y(N41) );
  NAND4BBX1M U89 ( .AN(I_div_ratio[2]), .BN(I_div_ratio[1]), .C(n64), .D(n72), 
        .Y(n71) );
  NOR4X1M U90 ( .A(I_div_ratio[7]), .B(I_div_ratio[6]), .C(I_div_ratio[5]), 
        .D(I_div_ratio[4]), .Y(n72) );
  CLKINVX1M U91 ( .A(I_div_ratio[3]), .Y(n64) );
  CLKNAND2X2M U92 ( .A(N23), .B(n1), .Y(n70) );
  AND2X1M U93 ( .A(n73), .B(n74), .Y(n50) );
  NOR4X1M U94 ( .A(n75), .B(n76), .C(n77), .D(n78), .Y(n74) );
  CLKXOR2X2M U95 ( .A(div_ratio_temp[3]), .B(I_div_ratio[3]), .Y(n78) );
  CLKXOR2X2M U96 ( .A(div_ratio_temp[2]), .B(I_div_ratio[2]), .Y(n77) );
  CLKXOR2X2M U97 ( .A(div_ratio_temp[1]), .B(I_div_ratio[1]), .Y(n76) );
  CLKXOR2X2M U98 ( .A(div_ratio_temp[0]), .B(I_div_ratio[0]), .Y(n75) );
  NOR4X1M U99 ( .A(n79), .B(n80), .C(n81), .D(n82), .Y(n73) );
  CLKXOR2X2M U100 ( .A(div_ratio_temp[7]), .B(I_div_ratio[7]), .Y(n82) );
  CLKXOR2X2M U101 ( .A(div_ratio_temp[6]), .B(I_div_ratio[6]), .Y(n81) );
  CLKXOR2X2M U102 ( .A(div_ratio_temp[5]), .B(I_div_ratio[5]), .Y(n80) );
  CLKXOR2X2M U103 ( .A(div_ratio_temp[4]), .B(I_div_ratio[4]), .Y(n79) );
endmodule


module Register_File_WIDTH8_test_1 ( CLK, RST, WrEn, RdEn, WrData, Address, 
        RdData, RdData_Valid, REG0, REG1, REG2, REG3, test_si3, test_si2, 
        test_si1, test_so2, test_so1, test_se );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input CLK, RST, WrEn, RdEn, test_si3, test_si2, test_si1, test_se;
  output RdData_Valid, test_so2, test_so1;
  wire   N11, N12, N13, N14, n373, \Register[15][7] , \Register[15][6] ,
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
         \Register[4][0] , N36, N37, N38, N39, N40, N41, N42, N43, n149, n150,
         n151, n152, n154, n155, n156, n157, n158, n159, n160, n161, n162,
         n163, n164, n165, n166, n167, n168, n169, n170, n171, n172, n173,
         n174, n175, n176, n177, n178, n179, n180, n181, n182, n183, n184,
         n185, n186, n187, n188, n189, n190, n191, n192, n193, n194, n195,
         n196, n197, n198, n199, n200, n201, n202, n203, n204, n205, n206,
         n207, n208, n209, n210, n211, n212, n213, n214, n215, n216, n217,
         n218, n219, n220, n221, n222, n223, n224, n225, n226, n227, n228,
         n229, n230, n231, n232, n233, n234, n235, n236, n237, n238, n239,
         n240, n241, n242, n243, n244, n245, n246, n247, n248, n249, n250,
         n251, n252, n253, n254, n255, n256, n257, n258, n259, n260, n261,
         n262, n263, n264, n265, n266, n267, n268, n269, n270, n271, n272,
         n273, n274, n275, n276, n277, n278, n279, n280, n281, n282, n283,
         n284, n285, n286, n287, n288, n289, n290, n291, n292, n293, n294,
         n295, n296, n297, n298, n299, n300, n301, n302, n303, n304, n305,
         n306, n307, n308, n309, n310, n311, n312, n138, n141, n143, n145,
         n146, n147, n148, n153, n313, n314, n315, n316, n317, n318, n319,
         n320, n321, n322, n323, n324, n325, n326, n327, n328, n329, n330,
         n331, n332, n333, n334, n335, n336, n337, n338, n339, n340, n341,
         n342, n343, n344, n345, n346, n347, n348, n349, n350, n351, n352,
         n353, n354, n355, n356, n357, n358, n359, n360, n361, n362, n363,
         n364, n365, n366, n367, n368, n369, n370, n371, n372, n374, n379,
         n380, n381, n382, n383, n384;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign N14 = Address[3];
  assign test_so2 = \Register[15][7] ;
  assign test_so1 = \Register[14][3] ;

  SDFFRQX2M \RdData_reg[0]  ( .D(n177), .SI(RdData_Valid), .SE(n384), .CK(CLK), 
        .RN(n346), .Q(RdData[0]) );
  SDFFRQX2M \Register_reg[13][7]  ( .D(n296), .SI(\Register[13][6] ), .SE(n380), .CK(CLK), .RN(n354), .Q(\Register[13][7] ) );
  SDFFRQX2M \Register_reg[13][6]  ( .D(n295), .SI(\Register[13][5] ), .SE(n382), .CK(CLK), .RN(n354), .Q(\Register[13][6] ) );
  SDFFRQX2M \Register_reg[13][5]  ( .D(n294), .SI(\Register[13][4] ), .SE(n381), .CK(CLK), .RN(n354), .Q(\Register[13][5] ) );
  SDFFRQX2M \Register_reg[13][4]  ( .D(n293), .SI(\Register[13][3] ), .SE(n384), .CK(CLK), .RN(n354), .Q(\Register[13][4] ) );
  SDFFRQX2M \Register_reg[13][3]  ( .D(n292), .SI(\Register[13][2] ), .SE(n380), .CK(CLK), .RN(n354), .Q(\Register[13][3] ) );
  SDFFRQX2M \Register_reg[13][2]  ( .D(n291), .SI(\Register[13][1] ), .SE(n382), .CK(CLK), .RN(n354), .Q(\Register[13][2] ) );
  SDFFRQX2M \Register_reg[13][1]  ( .D(n290), .SI(\Register[13][0] ), .SE(n381), .CK(CLK), .RN(n354), .Q(\Register[13][1] ) );
  SDFFRQX2M \Register_reg[13][0]  ( .D(n289), .SI(\Register[12][7] ), .SE(n384), .CK(CLK), .RN(n354), .Q(\Register[13][0] ) );
  SDFFRQX2M \Register_reg[9][7]  ( .D(n264), .SI(\Register[9][6] ), .SE(n380), 
        .CK(CLK), .RN(n352), .Q(\Register[9][7] ) );
  SDFFRQX2M \Register_reg[9][6]  ( .D(n263), .SI(\Register[9][5] ), .SE(n382), 
        .CK(CLK), .RN(n352), .Q(\Register[9][6] ) );
  SDFFRQX2M \Register_reg[9][5]  ( .D(n262), .SI(\Register[9][4] ), .SE(n381), 
        .CK(CLK), .RN(n352), .Q(\Register[9][5] ) );
  SDFFRQX2M \Register_reg[9][4]  ( .D(n261), .SI(\Register[9][3] ), .SE(n384), 
        .CK(CLK), .RN(n352), .Q(\Register[9][4] ) );
  SDFFRQX2M \Register_reg[9][3]  ( .D(n260), .SI(\Register[9][2] ), .SE(n380), 
        .CK(CLK), .RN(n352), .Q(\Register[9][3] ) );
  SDFFRQX2M \Register_reg[9][2]  ( .D(n259), .SI(\Register[9][1] ), .SE(n382), 
        .CK(CLK), .RN(n352), .Q(\Register[9][2] ) );
  SDFFRQX2M \Register_reg[9][1]  ( .D(n258), .SI(\Register[9][0] ), .SE(n381), 
        .CK(CLK), .RN(n352), .Q(\Register[9][1] ) );
  SDFFRQX2M \Register_reg[9][0]  ( .D(n257), .SI(\Register[8][7] ), .SE(n384), 
        .CK(CLK), .RN(n351), .Q(\Register[9][0] ) );
  SDFFRQX2M \Register_reg[5][7]  ( .D(n232), .SI(\Register[5][6] ), .SE(n380), 
        .CK(CLK), .RN(n350), .Q(\Register[5][7] ) );
  SDFFRQX2M \Register_reg[5][6]  ( .D(n231), .SI(\Register[5][5] ), .SE(n382), 
        .CK(CLK), .RN(n350), .Q(\Register[5][6] ) );
  SDFFRQX2M \Register_reg[5][5]  ( .D(n230), .SI(\Register[5][4] ), .SE(n381), 
        .CK(CLK), .RN(n349), .Q(\Register[5][5] ) );
  SDFFRQX2M \Register_reg[5][4]  ( .D(n229), .SI(\Register[5][3] ), .SE(n384), 
        .CK(CLK), .RN(n349), .Q(\Register[5][4] ) );
  SDFFRQX2M \Register_reg[5][3]  ( .D(n228), .SI(\Register[5][2] ), .SE(n380), 
        .CK(CLK), .RN(n349), .Q(\Register[5][3] ) );
  SDFFRQX2M \Register_reg[5][2]  ( .D(n227), .SI(\Register[5][1] ), .SE(n382), 
        .CK(CLK), .RN(n349), .Q(\Register[5][2] ) );
  SDFFRQX2M \Register_reg[5][1]  ( .D(n226), .SI(\Register[5][0] ), .SE(n381), 
        .CK(CLK), .RN(n349), .Q(\Register[5][1] ) );
  SDFFRQX2M \Register_reg[5][0]  ( .D(n225), .SI(\Register[4][7] ), .SE(n384), 
        .CK(CLK), .RN(n349), .Q(\Register[5][0] ) );
  SDFFRQX2M \Register_reg[15][7]  ( .D(n312), .SI(\Register[15][6] ), .SE(n380), .CK(CLK), .RN(n346), .Q(\Register[15][7] ) );
  SDFFRQX2M \Register_reg[15][6]  ( .D(n311), .SI(\Register[15][5] ), .SE(n382), .CK(CLK), .RN(n355), .Q(\Register[15][6] ) );
  SDFFRQX2M \Register_reg[15][5]  ( .D(n310), .SI(\Register[15][4] ), .SE(n381), .CK(CLK), .RN(n355), .Q(\Register[15][5] ) );
  SDFFRQX2M \Register_reg[15][4]  ( .D(n309), .SI(\Register[15][3] ), .SE(n384), .CK(CLK), .RN(n355), .Q(\Register[15][4] ) );
  SDFFRQX2M \Register_reg[15][3]  ( .D(n308), .SI(\Register[15][2] ), .SE(n380), .CK(CLK), .RN(n355), .Q(\Register[15][3] ) );
  SDFFRQX2M \Register_reg[15][2]  ( .D(n307), .SI(\Register[15][1] ), .SE(n382), .CK(CLK), .RN(n355), .Q(\Register[15][2] ) );
  SDFFRQX2M \Register_reg[15][1]  ( .D(n306), .SI(\Register[15][0] ), .SE(n381), .CK(CLK), .RN(n355), .Q(\Register[15][1] ) );
  SDFFRQX2M \Register_reg[15][0]  ( .D(n305), .SI(\Register[14][7] ), .SE(n384), .CK(CLK), .RN(n355), .Q(\Register[15][0] ) );
  SDFFRQX2M \Register_reg[11][7]  ( .D(n280), .SI(\Register[11][6] ), .SE(n380), .CK(CLK), .RN(n353), .Q(\Register[11][7] ) );
  SDFFRQX2M \Register_reg[11][6]  ( .D(n279), .SI(\Register[11][5] ), .SE(n382), .CK(CLK), .RN(n353), .Q(\Register[11][6] ) );
  SDFFRQX2M \Register_reg[11][5]  ( .D(n278), .SI(\Register[11][4] ), .SE(n381), .CK(CLK), .RN(n353), .Q(\Register[11][5] ) );
  SDFFRQX2M \Register_reg[11][4]  ( .D(n277), .SI(\Register[11][3] ), .SE(n384), .CK(CLK), .RN(n353), .Q(\Register[11][4] ) );
  SDFFRQX2M \Register_reg[11][3]  ( .D(n276), .SI(\Register[11][2] ), .SE(n380), .CK(CLK), .RN(n353), .Q(\Register[11][3] ) );
  SDFFRQX2M \Register_reg[11][2]  ( .D(n275), .SI(\Register[11][1] ), .SE(n382), .CK(CLK), .RN(n353), .Q(\Register[11][2] ) );
  SDFFRQX2M \Register_reg[11][1]  ( .D(n274), .SI(\Register[11][0] ), .SE(n381), .CK(CLK), .RN(n353), .Q(\Register[11][1] ) );
  SDFFRQX2M \Register_reg[11][0]  ( .D(n273), .SI(\Register[10][7] ), .SE(n384), .CK(CLK), .RN(n353), .Q(\Register[11][0] ) );
  SDFFRQX2M \Register_reg[7][7]  ( .D(n248), .SI(\Register[7][6] ), .SE(n380), 
        .CK(CLK), .RN(n351), .Q(\Register[7][7] ) );
  SDFFRQX2M \Register_reg[7][6]  ( .D(n247), .SI(\Register[7][5] ), .SE(n382), 
        .CK(CLK), .RN(n351), .Q(\Register[7][6] ) );
  SDFFRQX2M \Register_reg[7][5]  ( .D(n246), .SI(\Register[7][4] ), .SE(n381), 
        .CK(CLK), .RN(n351), .Q(\Register[7][5] ) );
  SDFFRQX2M \Register_reg[7][4]  ( .D(n245), .SI(\Register[7][3] ), .SE(n384), 
        .CK(CLK), .RN(n351), .Q(\Register[7][4] ) );
  SDFFRQX2M \Register_reg[7][3]  ( .D(n244), .SI(\Register[7][2] ), .SE(n380), 
        .CK(CLK), .RN(n350), .Q(\Register[7][3] ) );
  SDFFRQX2M \Register_reg[7][2]  ( .D(n243), .SI(\Register[7][1] ), .SE(n382), 
        .CK(CLK), .RN(n350), .Q(\Register[7][2] ) );
  SDFFRQX2M \Register_reg[7][1]  ( .D(n242), .SI(\Register[7][0] ), .SE(n381), 
        .CK(CLK), .RN(n350), .Q(\Register[7][1] ) );
  SDFFRQX2M \Register_reg[7][0]  ( .D(n241), .SI(\Register[6][7] ), .SE(n384), 
        .CK(CLK), .RN(n350), .Q(\Register[7][0] ) );
  SDFFRQX2M \Register_reg[14][7]  ( .D(n304), .SI(\Register[14][6] ), .SE(n380), .CK(CLK), .RN(n355), .Q(\Register[14][7] ) );
  SDFFRQX2M \Register_reg[14][6]  ( .D(n303), .SI(\Register[14][5] ), .SE(n382), .CK(CLK), .RN(n355), .Q(\Register[14][6] ) );
  SDFFRQX2M \Register_reg[14][5]  ( .D(n302), .SI(\Register[14][4] ), .SE(n381), .CK(CLK), .RN(n355), .Q(\Register[14][5] ) );
  SDFFRQX2M \Register_reg[14][4]  ( .D(n301), .SI(test_si3), .SE(n384), .CK(
        CLK), .RN(n355), .Q(\Register[14][4] ) );
  SDFFRQX2M \Register_reg[14][3]  ( .D(n300), .SI(\Register[14][2] ), .SE(n380), .CK(CLK), .RN(n355), .Q(\Register[14][3] ) );
  SDFFRQX2M \Register_reg[14][2]  ( .D(n299), .SI(\Register[14][1] ), .SE(n382), .CK(CLK), .RN(n354), .Q(\Register[14][2] ) );
  SDFFRQX2M \Register_reg[14][1]  ( .D(n298), .SI(\Register[14][0] ), .SE(n381), .CK(CLK), .RN(n354), .Q(\Register[14][1] ) );
  SDFFRQX2M \Register_reg[14][0]  ( .D(n297), .SI(\Register[13][7] ), .SE(n384), .CK(CLK), .RN(n354), .Q(\Register[14][0] ) );
  SDFFRQX2M \Register_reg[10][7]  ( .D(n272), .SI(\Register[10][6] ), .SE(n379), .CK(CLK), .RN(n353), .Q(\Register[10][7] ) );
  SDFFRQX2M \Register_reg[10][6]  ( .D(n271), .SI(\Register[10][5] ), .SE(n382), .CK(CLK), .RN(n352), .Q(\Register[10][6] ) );
  SDFFRQX2M \Register_reg[10][5]  ( .D(n270), .SI(\Register[10][4] ), .SE(n381), .CK(CLK), .RN(n352), .Q(\Register[10][5] ) );
  SDFFRQX2M \Register_reg[10][4]  ( .D(n269), .SI(\Register[10][3] ), .SE(n384), .CK(CLK), .RN(n352), .Q(\Register[10][4] ) );
  SDFFRQX2M \Register_reg[10][3]  ( .D(n268), .SI(\Register[10][2] ), .SE(n379), .CK(CLK), .RN(n352), .Q(\Register[10][3] ) );
  SDFFRQX2M \Register_reg[10][2]  ( .D(n267), .SI(\Register[10][1] ), .SE(n382), .CK(CLK), .RN(n352), .Q(\Register[10][2] ) );
  SDFFRQX2M \Register_reg[10][1]  ( .D(n266), .SI(\Register[10][0] ), .SE(n381), .CK(CLK), .RN(n352), .Q(\Register[10][1] ) );
  SDFFRQX2M \Register_reg[10][0]  ( .D(n265), .SI(\Register[9][7] ), .SE(n384), 
        .CK(CLK), .RN(n352), .Q(\Register[10][0] ) );
  SDFFRQX2M \Register_reg[6][7]  ( .D(n240), .SI(\Register[6][6] ), .SE(n379), 
        .CK(CLK), .RN(n350), .Q(\Register[6][7] ) );
  SDFFRQX2M \Register_reg[6][6]  ( .D(n239), .SI(\Register[6][5] ), .SE(n382), 
        .CK(CLK), .RN(n350), .Q(\Register[6][6] ) );
  SDFFRQX2M \Register_reg[6][5]  ( .D(n238), .SI(\Register[6][4] ), .SE(n381), 
        .CK(CLK), .RN(n350), .Q(\Register[6][5] ) );
  SDFFRQX2M \Register_reg[6][4]  ( .D(n237), .SI(\Register[6][3] ), .SE(n384), 
        .CK(CLK), .RN(n350), .Q(\Register[6][4] ) );
  SDFFRQX2M \Register_reg[6][3]  ( .D(n236), .SI(\Register[6][2] ), .SE(n379), 
        .CK(CLK), .RN(n350), .Q(\Register[6][3] ) );
  SDFFRQX2M \Register_reg[6][2]  ( .D(n235), .SI(\Register[6][1] ), .SE(n382), 
        .CK(CLK), .RN(n350), .Q(\Register[6][2] ) );
  SDFFRQX2M \Register_reg[6][1]  ( .D(n234), .SI(\Register[6][0] ), .SE(n381), 
        .CK(CLK), .RN(n350), .Q(\Register[6][1] ) );
  SDFFRQX2M \Register_reg[6][0]  ( .D(n233), .SI(\Register[5][7] ), .SE(n384), 
        .CK(CLK), .RN(n350), .Q(\Register[6][0] ) );
  SDFFRQX2M \Register_reg[12][7]  ( .D(n288), .SI(\Register[12][6] ), .SE(n379), .CK(CLK), .RN(n354), .Q(\Register[12][7] ) );
  SDFFRQX2M \Register_reg[12][6]  ( .D(n287), .SI(\Register[12][5] ), .SE(n382), .CK(CLK), .RN(n354), .Q(\Register[12][6] ) );
  SDFFRQX2M \Register_reg[12][5]  ( .D(n286), .SI(\Register[12][4] ), .SE(n381), .CK(CLK), .RN(n354), .Q(\Register[12][5] ) );
  SDFFRQX2M \Register_reg[12][4]  ( .D(n285), .SI(\Register[12][3] ), .SE(n384), .CK(CLK), .RN(n353), .Q(\Register[12][4] ) );
  SDFFRQX2M \Register_reg[12][3]  ( .D(n284), .SI(\Register[12][2] ), .SE(n379), .CK(CLK), .RN(n353), .Q(\Register[12][3] ) );
  SDFFRQX2M \Register_reg[12][2]  ( .D(n283), .SI(\Register[12][1] ), .SE(n382), .CK(CLK), .RN(n353), .Q(\Register[12][2] ) );
  SDFFRQX2M \Register_reg[12][1]  ( .D(n282), .SI(\Register[12][0] ), .SE(n381), .CK(CLK), .RN(n353), .Q(\Register[12][1] ) );
  SDFFRQX2M \Register_reg[12][0]  ( .D(n281), .SI(\Register[11][7] ), .SE(n384), .CK(CLK), .RN(n353), .Q(\Register[12][0] ) );
  SDFFRQX2M \Register_reg[8][7]  ( .D(n256), .SI(\Register[8][6] ), .SE(n379), 
        .CK(CLK), .RN(n351), .Q(\Register[8][7] ) );
  SDFFRQX2M \Register_reg[8][6]  ( .D(n255), .SI(\Register[8][5] ), .SE(n382), 
        .CK(CLK), .RN(n351), .Q(\Register[8][6] ) );
  SDFFRQX2M \Register_reg[8][5]  ( .D(n254), .SI(\Register[8][4] ), .SE(n381), 
        .CK(CLK), .RN(n351), .Q(\Register[8][5] ) );
  SDFFRQX2M \Register_reg[8][4]  ( .D(n253), .SI(\Register[8][3] ), .SE(n384), 
        .CK(CLK), .RN(n351), .Q(\Register[8][4] ) );
  SDFFRQX2M \Register_reg[8][3]  ( .D(n252), .SI(\Register[8][2] ), .SE(n379), 
        .CK(CLK), .RN(n351), .Q(\Register[8][3] ) );
  SDFFRQX2M \Register_reg[8][2]  ( .D(n251), .SI(\Register[8][1] ), .SE(n382), 
        .CK(CLK), .RN(n351), .Q(\Register[8][2] ) );
  SDFFRQX2M \Register_reg[8][1]  ( .D(n250), .SI(\Register[8][0] ), .SE(n381), 
        .CK(CLK), .RN(n351), .Q(\Register[8][1] ) );
  SDFFRQX2M \Register_reg[8][0]  ( .D(n249), .SI(\Register[7][7] ), .SE(n384), 
        .CK(CLK), .RN(n351), .Q(\Register[8][0] ) );
  SDFFRQX2M \Register_reg[4][7]  ( .D(n224), .SI(\Register[4][6] ), .SE(n379), 
        .CK(CLK), .RN(n349), .Q(\Register[4][7] ) );
  SDFFRQX2M \Register_reg[4][6]  ( .D(n223), .SI(\Register[4][5] ), .SE(n382), 
        .CK(CLK), .RN(n349), .Q(\Register[4][6] ) );
  SDFFRQX2M \Register_reg[4][5]  ( .D(n222), .SI(\Register[4][4] ), .SE(n381), 
        .CK(CLK), .RN(n349), .Q(\Register[4][5] ) );
  SDFFRQX2M \Register_reg[4][4]  ( .D(n221), .SI(\Register[4][3] ), .SE(n384), 
        .CK(CLK), .RN(n349), .Q(\Register[4][4] ) );
  SDFFRQX2M \Register_reg[4][3]  ( .D(n220), .SI(\Register[4][2] ), .SE(n379), 
        .CK(CLK), .RN(n349), .Q(\Register[4][3] ) );
  SDFFRQX2M \Register_reg[4][2]  ( .D(n219), .SI(\Register[4][1] ), .SE(n382), 
        .CK(CLK), .RN(n349), .Q(\Register[4][2] ) );
  SDFFRQX2M \Register_reg[4][1]  ( .D(n218), .SI(\Register[4][0] ), .SE(n381), 
        .CK(CLK), .RN(n349), .Q(\Register[4][1] ) );
  SDFFRQX2M \Register_reg[4][0]  ( .D(n217), .SI(REG3[7]), .SE(n384), .CK(CLK), 
        .RN(n349), .Q(\Register[4][0] ) );
  SDFFRQX2M \RdData_reg[7]  ( .D(n184), .SI(RdData[6]), .SE(n379), .CK(CLK), 
        .RN(n347), .Q(RdData[7]) );
  SDFFRQX2M \RdData_reg[6]  ( .D(n183), .SI(RdData[5]), .SE(n382), .CK(CLK), 
        .RN(n346), .Q(RdData[6]) );
  SDFFRQX2M \RdData_reg[5]  ( .D(n182), .SI(RdData[4]), .SE(n381), .CK(CLK), 
        .RN(n346), .Q(RdData[5]) );
  SDFFRQX2M \RdData_reg[4]  ( .D(n181), .SI(RdData[3]), .SE(n384), .CK(CLK), 
        .RN(n346), .Q(RdData[4]) );
  SDFFRQX2M \RdData_reg[3]  ( .D(n180), .SI(RdData[2]), .SE(n379), .CK(CLK), 
        .RN(n348), .Q(RdData[3]) );
  SDFFRQX2M \RdData_reg[2]  ( .D(n179), .SI(RdData[1]), .SE(n382), .CK(CLK), 
        .RN(n346), .Q(RdData[2]) );
  SDFFRQX2M \RdData_reg[1]  ( .D(n178), .SI(RdData[0]), .SE(n381), .CK(CLK), 
        .RN(n346), .Q(RdData[1]) );
  SDFFRQX2M RdData_Valid_reg ( .D(n368), .SI(test_si1), .SE(n384), .CK(CLK), 
        .RN(n351), .Q(RdData_Valid) );
  SDFFRQX2M \Register_reg[2][1]  ( .D(n202), .SI(REG2[0]), .SE(n379), .CK(CLK), 
        .RN(n348), .Q(REG2[1]) );
  SDFFSQX2M \Register_reg[2][0]  ( .D(n201), .SI(REG1[7]), .SE(n382), .CK(CLK), 
        .SN(n346), .Q(REG2[0]) );
  SDFFSQX2M \Register_reg[3][5]  ( .D(n214), .SI(test_si2), .SE(n381), .CK(CLK), .SN(n346), .Q(REG3[5]) );
  SDFFRQX2M \Register_reg[3][3]  ( .D(n212), .SI(REG3[2]), .SE(n382), .CK(CLK), 
        .RN(n348), .Q(REG3[3]) );
  SDFFRQX2M \Register_reg[3][4]  ( .D(n213), .SI(REG3[3]), .SE(n381), .CK(CLK), 
        .RN(n348), .Q(REG3[4]) );
  SDFFRQX2M \Register_reg[3][6]  ( .D(n215), .SI(REG3[5]), .SE(n384), .CK(CLK), 
        .RN(n348), .Q(REG3[6]) );
  SDFFRQX2M \Register_reg[3][7]  ( .D(n216), .SI(REG3[6]), .SE(n379), .CK(CLK), 
        .RN(n348), .Q(REG3[7]) );
  SDFFRQX2M \Register_reg[3][2]  ( .D(n211), .SI(REG3[1]), .SE(n382), .CK(CLK), 
        .RN(n348), .Q(REG3[2]) );
  SDFFRQX2M \Register_reg[3][1]  ( .D(n210), .SI(REG3[0]), .SE(n381), .CK(CLK), 
        .RN(n348), .Q(REG3[1]) );
  SDFFRQX2M \Register_reg[3][0]  ( .D(n209), .SI(REG2[7]), .SE(n384), .CK(CLK), 
        .RN(n348), .Q(REG3[0]) );
  SDFFRQX2M \Register_reg[0][2]  ( .D(n187), .SI(REG0[1]), .SE(n379), .CK(CLK), 
        .RN(n347), .Q(REG0[2]) );
  SDFFRQX2M \Register_reg[0][1]  ( .D(n186), .SI(REG0[0]), .SE(n382), .CK(CLK), 
        .RN(n347), .Q(REG0[1]) );
  SDFFRQX2M \Register_reg[2][6]  ( .D(n207), .SI(REG2[5]), .SE(n381), .CK(CLK), 
        .RN(n348), .Q(REG2[6]) );
  SDFFRQX2M \Register_reg[2][5]  ( .D(n206), .SI(REG2[4]), .SE(n384), .CK(CLK), 
        .RN(n348), .Q(REG2[5]) );
  SDFFRQX2M \Register_reg[2][3]  ( .D(n204), .SI(REG2[2]), .SE(n379), .CK(CLK), 
        .RN(n348), .Q(REG2[3]) );
  SDFFRQX2M \Register_reg[2][2]  ( .D(n203), .SI(REG2[1]), .SE(n382), .CK(CLK), 
        .RN(n348), .Q(REG2[2]) );
  SDFFRQX2M \Register_reg[2][4]  ( .D(n205), .SI(REG2[3]), .SE(n384), .CK(CLK), 
        .RN(n348), .Q(REG2[4]) );
  SDFFRQX2M \Register_reg[0][0]  ( .D(n185), .SI(RdData[7]), .SE(n379), .CK(
        CLK), .RN(n347), .Q(REG0[0]) );
  SDFFRQX2M \Register_reg[0][3]  ( .D(n188), .SI(REG0[2]), .SE(n382), .CK(CLK), 
        .RN(n347), .Q(REG0[3]) );
  SDFFRQX2M \Register_reg[0][4]  ( .D(n189), .SI(REG0[3]), .SE(n384), .CK(CLK), 
        .RN(n347), .Q(REG0[4]) );
  SDFFRQX2M \Register_reg[0][5]  ( .D(n190), .SI(REG0[4]), .SE(n379), .CK(CLK), 
        .RN(n347), .Q(REG0[5]) );
  SDFFRHQX4M \Register_reg[1][0]  ( .D(n193), .SI(REG0[7]), .SE(n380), .CK(CLK), .RN(n346), .Q(REG1[0]) );
  SDFFRQX2M \Register_reg[0][6]  ( .D(n191), .SI(REG0[5]), .SE(n382), .CK(CLK), 
        .RN(n347), .Q(REG0[6]) );
  SDFFSQX1M \Register_reg[2][7]  ( .D(n208), .SI(REG2[6]), .SE(n381), .CK(CLK), 
        .SN(RST), .Q(REG2[7]) );
  SDFFRHQX1M \Register_reg[0][7]  ( .D(n192), .SI(REG0[6]), .SE(n380), .CK(CLK), .RN(RST), .Q(REG0[7]) );
  SDFFRHQX2M \Register_reg[1][2]  ( .D(n195), .SI(REG1[1]), .SE(n381), .CK(CLK), .RN(n347), .Q(REG1[2]) );
  SDFFRHQX2M \Register_reg[1][1]  ( .D(n194), .SI(REG1[0]), .SE(n382), .CK(CLK), .RN(n347), .Q(REG1[1]) );
  SDFFRHQX2M \Register_reg[1][5]  ( .D(n198), .SI(REG1[4]), .SE(n381), .CK(CLK), .RN(n347), .Q(REG1[5]) );
  SDFFRHQX2M \Register_reg[1][6]  ( .D(n199), .SI(REG1[5]), .SE(n384), .CK(CLK), .RN(n346), .Q(REG1[6]) );
  SDFFRHQX2M \Register_reg[1][4]  ( .D(n197), .SI(n374), .SE(n380), .CK(CLK), 
        .RN(n347), .Q(REG1[4]) );
  SDFFRX1M \Register_reg[1][3]  ( .D(n196), .SI(REG1[2]), .SE(n381), .CK(CLK), 
        .RN(n347), .Q(n374), .QN(n143) );
  SDFFRHQX2M \Register_reg[1][7]  ( .D(n200), .SI(REG1[6]), .SE(n384), .CK(CLK), .RN(n346), .Q(n373) );
  INVX6M U140 ( .A(n141), .Y(REG1[7]) );
  INVX2M U141 ( .A(n373), .Y(n141) );
  NOR2X2M U142 ( .A(n363), .B(n362), .Y(n138) );
  INVX2M U143 ( .A(n143), .Y(REG1[3]) );
  NOR2BX2M U146 ( .AN(n175), .B(n344), .Y(n169) );
  NOR2BX2M U147 ( .AN(n163), .B(n344), .Y(n154) );
  NOR2BX2M U148 ( .AN(N13), .B(N12), .Y(n159) );
  NOR2BX2M U149 ( .AN(N13), .B(n345), .Y(n162) );
  NOR2X2M U150 ( .A(n345), .B(N13), .Y(n156) );
  MX2XLM U151 ( .A(REG0[5]), .B(WrData[5]), .S0(n361), .Y(n190) );
  MX2XLM U152 ( .A(REG0[6]), .B(WrData[6]), .S0(n361), .Y(n191) );
  INVX2M U153 ( .A(n344), .Y(n342) );
  INVX2M U154 ( .A(n150), .Y(n361) );
  INVX2M U155 ( .A(n340), .Y(n341) );
  NAND2BX2M U156 ( .AN(n363), .B(n152), .Y(n150) );
  INVX2M U157 ( .A(n344), .Y(n343) );
  BUFX2M U158 ( .A(n345), .Y(n340) );
  INVX2M U159 ( .A(n149), .Y(n368) );
  NOR2BX2M U160 ( .AN(n175), .B(n342), .Y(n167) );
  NOR2BX2M U161 ( .AN(n163), .B(n342), .Y(n152) );
  NAND2X2M U162 ( .A(n167), .B(n156), .Y(n170) );
  NAND2X2M U163 ( .A(n169), .B(n156), .Y(n171) );
  NAND2X2M U164 ( .A(n167), .B(n151), .Y(n166) );
  NAND2X2M U165 ( .A(n169), .B(n151), .Y(n168) );
  NAND2X2M U166 ( .A(n167), .B(n159), .Y(n172) );
  NAND2X2M U167 ( .A(n169), .B(n159), .Y(n173) );
  NAND2X2M U168 ( .A(n167), .B(n162), .Y(n174) );
  NAND2X2M U169 ( .A(n169), .B(n162), .Y(n176) );
  NAND2X2M U170 ( .A(n156), .B(n152), .Y(n155) );
  NAND2X2M U171 ( .A(n156), .B(n154), .Y(n157) );
  NOR2BX2M U172 ( .AN(WrEn), .B(RdEn), .Y(n165) );
  INVX2M U173 ( .A(n154), .Y(n362) );
  NAND2X2M U174 ( .A(n159), .B(n152), .Y(n158) );
  NAND2X2M U175 ( .A(n159), .B(n154), .Y(n160) );
  NAND2X2M U176 ( .A(n162), .B(n152), .Y(n161) );
  NAND2X2M U177 ( .A(n162), .B(n154), .Y(n164) );
  INVX2M U178 ( .A(WrData[0]), .Y(n364) );
  INVX2M U179 ( .A(WrData[1]), .Y(n365) );
  INVX2M U180 ( .A(WrData[2]), .Y(n366) );
  INVX2M U181 ( .A(WrData[3]), .Y(n367) );
  INVX2M U182 ( .A(WrData[4]), .Y(n372) );
  INVX2M U183 ( .A(WrData[7]), .Y(n369) );
  NAND2BX2M U184 ( .AN(WrEn), .B(RdEn), .Y(n149) );
  INVX2M U185 ( .A(n151), .Y(n363) );
  BUFX2M U186 ( .A(n360), .Y(n347) );
  BUFX2M U187 ( .A(n359), .Y(n348) );
  BUFX2M U188 ( .A(n359), .Y(n349) );
  BUFX2M U189 ( .A(n358), .Y(n350) );
  BUFX2M U190 ( .A(n358), .Y(n351) );
  BUFX2M U191 ( .A(n357), .Y(n352) );
  BUFX2M U192 ( .A(n357), .Y(n353) );
  BUFX2M U193 ( .A(n356), .Y(n354) );
  BUFX2M U194 ( .A(n360), .Y(n346) );
  BUFX2M U195 ( .A(n356), .Y(n355) );
  NOR2BX2M U196 ( .AN(n165), .B(N14), .Y(n163) );
  AND2X2M U197 ( .A(N14), .B(n165), .Y(n175) );
  NOR2X2M U198 ( .A(N12), .B(N13), .Y(n151) );
  INVX2M U199 ( .A(WrData[5]), .Y(n371) );
  INVX2M U200 ( .A(WrData[6]), .Y(n370) );
  BUFX2M U201 ( .A(RST), .Y(n359) );
  BUFX2M U202 ( .A(RST), .Y(n358) );
  BUFX2M U203 ( .A(RST), .Y(n357) );
  BUFX2M U204 ( .A(RST), .Y(n356) );
  BUFX2M U205 ( .A(RST), .Y(n360) );
  OAI2BB2X1M U206 ( .B0(n364), .B1(n166), .A0N(\Register[8][0] ), .A1N(n166), 
        .Y(n249) );
  OAI2BB2X1M U207 ( .B0(n365), .B1(n166), .A0N(\Register[8][1] ), .A1N(n166), 
        .Y(n250) );
  OAI2BB2X1M U208 ( .B0(n366), .B1(n166), .A0N(\Register[8][2] ), .A1N(n166), 
        .Y(n251) );
  OAI2BB2X1M U209 ( .B0(n367), .B1(n166), .A0N(\Register[8][3] ), .A1N(n166), 
        .Y(n252) );
  OAI2BB2X1M U210 ( .B0(n372), .B1(n166), .A0N(\Register[8][4] ), .A1N(n166), 
        .Y(n253) );
  OAI2BB2X1M U211 ( .B0(n371), .B1(n166), .A0N(\Register[8][5] ), .A1N(n166), 
        .Y(n254) );
  OAI2BB2X1M U212 ( .B0(n370), .B1(n166), .A0N(\Register[8][6] ), .A1N(n166), 
        .Y(n255) );
  OAI2BB2X1M U213 ( .B0(n369), .B1(n166), .A0N(\Register[8][7] ), .A1N(n166), 
        .Y(n256) );
  OAI2BB2X1M U214 ( .B0(n364), .B1(n168), .A0N(\Register[9][0] ), .A1N(n168), 
        .Y(n257) );
  OAI2BB2X1M U215 ( .B0(n365), .B1(n168), .A0N(\Register[9][1] ), .A1N(n168), 
        .Y(n258) );
  OAI2BB2X1M U216 ( .B0(n366), .B1(n168), .A0N(\Register[9][2] ), .A1N(n168), 
        .Y(n259) );
  OAI2BB2X1M U217 ( .B0(n367), .B1(n168), .A0N(\Register[9][3] ), .A1N(n168), 
        .Y(n260) );
  OAI2BB2X1M U218 ( .B0(n372), .B1(n168), .A0N(\Register[9][4] ), .A1N(n168), 
        .Y(n261) );
  OAI2BB2X1M U219 ( .B0(n371), .B1(n168), .A0N(\Register[9][5] ), .A1N(n168), 
        .Y(n262) );
  OAI2BB2X1M U220 ( .B0(n370), .B1(n168), .A0N(\Register[9][6] ), .A1N(n168), 
        .Y(n263) );
  OAI2BB2X1M U221 ( .B0(n369), .B1(n168), .A0N(\Register[9][7] ), .A1N(n168), 
        .Y(n264) );
  OAI2BB2X1M U222 ( .B0(n364), .B1(n170), .A0N(\Register[10][0] ), .A1N(n170), 
        .Y(n265) );
  OAI2BB2X1M U223 ( .B0(n365), .B1(n170), .A0N(\Register[10][1] ), .A1N(n170), 
        .Y(n266) );
  OAI2BB2X1M U224 ( .B0(n366), .B1(n170), .A0N(\Register[10][2] ), .A1N(n170), 
        .Y(n267) );
  OAI2BB2X1M U225 ( .B0(n367), .B1(n170), .A0N(\Register[10][3] ), .A1N(n170), 
        .Y(n268) );
  OAI2BB2X1M U226 ( .B0(n372), .B1(n170), .A0N(\Register[10][4] ), .A1N(n170), 
        .Y(n269) );
  OAI2BB2X1M U227 ( .B0(n371), .B1(n170), .A0N(\Register[10][5] ), .A1N(n170), 
        .Y(n270) );
  OAI2BB2X1M U228 ( .B0(n370), .B1(n170), .A0N(\Register[10][6] ), .A1N(n170), 
        .Y(n271) );
  OAI2BB2X1M U229 ( .B0(n369), .B1(n170), .A0N(\Register[10][7] ), .A1N(n170), 
        .Y(n272) );
  OAI2BB2X1M U230 ( .B0(n364), .B1(n171), .A0N(\Register[11][0] ), .A1N(n171), 
        .Y(n273) );
  OAI2BB2X1M U231 ( .B0(n365), .B1(n171), .A0N(\Register[11][1] ), .A1N(n171), 
        .Y(n274) );
  OAI2BB2X1M U232 ( .B0(n366), .B1(n171), .A0N(\Register[11][2] ), .A1N(n171), 
        .Y(n275) );
  OAI2BB2X1M U233 ( .B0(n367), .B1(n171), .A0N(\Register[11][3] ), .A1N(n171), 
        .Y(n276) );
  OAI2BB2X1M U234 ( .B0(n372), .B1(n171), .A0N(\Register[11][4] ), .A1N(n171), 
        .Y(n277) );
  OAI2BB2X1M U235 ( .B0(n371), .B1(n171), .A0N(\Register[11][5] ), .A1N(n171), 
        .Y(n278) );
  OAI2BB2X1M U236 ( .B0(n370), .B1(n171), .A0N(\Register[11][6] ), .A1N(n171), 
        .Y(n279) );
  OAI2BB2X1M U237 ( .B0(n369), .B1(n171), .A0N(\Register[11][7] ), .A1N(n171), 
        .Y(n280) );
  OAI2BB2X1M U238 ( .B0(n364), .B1(n172), .A0N(\Register[12][0] ), .A1N(n172), 
        .Y(n281) );
  OAI2BB2X1M U239 ( .B0(n365), .B1(n172), .A0N(\Register[12][1] ), .A1N(n172), 
        .Y(n282) );
  OAI2BB2X1M U240 ( .B0(n366), .B1(n172), .A0N(\Register[12][2] ), .A1N(n172), 
        .Y(n283) );
  OAI2BB2X1M U241 ( .B0(n367), .B1(n172), .A0N(\Register[12][3] ), .A1N(n172), 
        .Y(n284) );
  OAI2BB2X1M U242 ( .B0(n372), .B1(n172), .A0N(\Register[12][4] ), .A1N(n172), 
        .Y(n285) );
  OAI2BB2X1M U243 ( .B0(n371), .B1(n172), .A0N(\Register[12][5] ), .A1N(n172), 
        .Y(n286) );
  OAI2BB2X1M U244 ( .B0(n370), .B1(n172), .A0N(\Register[12][6] ), .A1N(n172), 
        .Y(n287) );
  OAI2BB2X1M U245 ( .B0(n369), .B1(n172), .A0N(\Register[12][7] ), .A1N(n172), 
        .Y(n288) );
  OAI2BB2X1M U246 ( .B0(n364), .B1(n173), .A0N(\Register[13][0] ), .A1N(n173), 
        .Y(n289) );
  OAI2BB2X1M U247 ( .B0(n365), .B1(n173), .A0N(\Register[13][1] ), .A1N(n173), 
        .Y(n290) );
  OAI2BB2X1M U248 ( .B0(n366), .B1(n173), .A0N(\Register[13][2] ), .A1N(n173), 
        .Y(n291) );
  OAI2BB2X1M U249 ( .B0(n367), .B1(n173), .A0N(\Register[13][3] ), .A1N(n173), 
        .Y(n292) );
  OAI2BB2X1M U250 ( .B0(n372), .B1(n173), .A0N(\Register[13][4] ), .A1N(n173), 
        .Y(n293) );
  OAI2BB2X1M U251 ( .B0(n371), .B1(n173), .A0N(\Register[13][5] ), .A1N(n173), 
        .Y(n294) );
  OAI2BB2X1M U252 ( .B0(n370), .B1(n173), .A0N(\Register[13][6] ), .A1N(n173), 
        .Y(n295) );
  OAI2BB2X1M U253 ( .B0(n369), .B1(n173), .A0N(\Register[13][7] ), .A1N(n173), 
        .Y(n296) );
  OAI2BB2X1M U254 ( .B0(n364), .B1(n174), .A0N(\Register[14][0] ), .A1N(n174), 
        .Y(n297) );
  OAI2BB2X1M U255 ( .B0(n365), .B1(n174), .A0N(\Register[14][1] ), .A1N(n174), 
        .Y(n298) );
  OAI2BB2X1M U256 ( .B0(n366), .B1(n174), .A0N(\Register[14][2] ), .A1N(n174), 
        .Y(n299) );
  OAI2BB2X1M U257 ( .B0(n367), .B1(n174), .A0N(\Register[14][3] ), .A1N(n174), 
        .Y(n300) );
  OAI2BB2X1M U258 ( .B0(n372), .B1(n174), .A0N(\Register[14][4] ), .A1N(n174), 
        .Y(n301) );
  OAI2BB2X1M U259 ( .B0(n371), .B1(n174), .A0N(\Register[14][5] ), .A1N(n174), 
        .Y(n302) );
  OAI2BB2X1M U260 ( .B0(n370), .B1(n174), .A0N(\Register[14][6] ), .A1N(n174), 
        .Y(n303) );
  OAI2BB2X1M U261 ( .B0(n369), .B1(n174), .A0N(\Register[14][7] ), .A1N(n174), 
        .Y(n304) );
  OAI2BB2X1M U262 ( .B0(n364), .B1(n176), .A0N(\Register[15][0] ), .A1N(n176), 
        .Y(n305) );
  OAI2BB2X1M U263 ( .B0(n365), .B1(n176), .A0N(\Register[15][1] ), .A1N(n176), 
        .Y(n306) );
  OAI2BB2X1M U264 ( .B0(n366), .B1(n176), .A0N(\Register[15][2] ), .A1N(n176), 
        .Y(n307) );
  OAI2BB2X1M U265 ( .B0(n367), .B1(n176), .A0N(\Register[15][3] ), .A1N(n176), 
        .Y(n308) );
  OAI2BB2X1M U266 ( .B0(n372), .B1(n176), .A0N(\Register[15][4] ), .A1N(n176), 
        .Y(n309) );
  OAI2BB2X1M U267 ( .B0(n371), .B1(n176), .A0N(\Register[15][5] ), .A1N(n176), 
        .Y(n310) );
  OAI2BB2X1M U268 ( .B0(n370), .B1(n176), .A0N(\Register[15][6] ), .A1N(n176), 
        .Y(n311) );
  OAI2BB2X1M U269 ( .B0(n369), .B1(n176), .A0N(\Register[15][7] ), .A1N(n176), 
        .Y(n312) );
  OAI2BB2X1M U270 ( .B0(n364), .B1(n155), .A0N(REG2[0]), .A1N(n155), .Y(n201)
         );
  OAI2BB2X1M U271 ( .B0(n369), .B1(n155), .A0N(REG2[7]), .A1N(n155), .Y(n208)
         );
  OAI2BB2X1M U272 ( .B0(n371), .B1(n157), .A0N(REG3[5]), .A1N(n157), .Y(n214)
         );
  OAI2BB2X1M U273 ( .B0(n150), .B1(n364), .A0N(REG0[0]), .A1N(n150), .Y(n185)
         );
  OAI2BB2X1M U274 ( .B0(n150), .B1(n365), .A0N(REG0[1]), .A1N(n150), .Y(n186)
         );
  OAI2BB2X1M U275 ( .B0(n150), .B1(n366), .A0N(REG0[2]), .A1N(n150), .Y(n187)
         );
  OAI2BB2X1M U276 ( .B0(n150), .B1(n367), .A0N(REG0[3]), .A1N(n150), .Y(n188)
         );
  OAI2BB2X1M U277 ( .B0(n150), .B1(n372), .A0N(REG0[4]), .A1N(n150), .Y(n189)
         );
  AO22X1M U278 ( .A0(N43), .A1(n368), .B0(RdData[0]), .B1(n149), .Y(n177) );
  MX4X1M U279 ( .A(n148), .B(n146), .C(n147), .D(n145), .S0(N14), .S1(N13), 
        .Y(N43) );
  MX4X1M U280 ( .A(\Register[8][0] ), .B(\Register[9][0] ), .C(
        \Register[10][0] ), .D(\Register[11][0] ), .S0(N11), .S1(N12), .Y(n146) );
  MX4X1M U281 ( .A(\Register[4][0] ), .B(\Register[5][0] ), .C(
        \Register[6][0] ), .D(\Register[7][0] ), .S0(N11), .S1(N12), .Y(n147)
         );
  AO22X1M U282 ( .A0(N42), .A1(n368), .B0(RdData[1]), .B1(n149), .Y(n178) );
  MX4X1M U283 ( .A(n315), .B(n313), .C(n314), .D(n153), .S0(N14), .S1(N13), 
        .Y(N42) );
  MX4X1M U284 ( .A(\Register[8][1] ), .B(\Register[9][1] ), .C(
        \Register[10][1] ), .D(\Register[11][1] ), .S0(N11), .S1(N12), .Y(n313) );
  MX4X1M U285 ( .A(\Register[12][1] ), .B(\Register[13][1] ), .C(
        \Register[14][1] ), .D(\Register[15][1] ), .S0(n342), .S1(n341), .Y(
        n153) );
  AO22X1M U286 ( .A0(N41), .A1(n368), .B0(RdData[2]), .B1(n149), .Y(n179) );
  MX4X1M U287 ( .A(n319), .B(n317), .C(n318), .D(n316), .S0(N14), .S1(N13), 
        .Y(N41) );
  MX4XLM U288 ( .A(REG0[2]), .B(REG1[2]), .C(REG2[2]), .D(REG3[2]), .S0(n342), 
        .S1(n341), .Y(n319) );
  MX4X1M U289 ( .A(\Register[8][2] ), .B(\Register[9][2] ), .C(
        \Register[10][2] ), .D(\Register[11][2] ), .S0(n342), .S1(n341), .Y(
        n317) );
  AO22X1M U290 ( .A0(N40), .A1(n368), .B0(RdData[3]), .B1(n149), .Y(n180) );
  MX4X1M U291 ( .A(n323), .B(n321), .C(n322), .D(n320), .S0(N14), .S1(N13), 
        .Y(N40) );
  MX4X1M U292 ( .A(\Register[8][3] ), .B(\Register[9][3] ), .C(
        \Register[10][3] ), .D(\Register[11][3] ), .S0(n342), .S1(n341), .Y(
        n321) );
  MX4X1M U293 ( .A(\Register[4][3] ), .B(\Register[5][3] ), .C(
        \Register[6][3] ), .D(\Register[7][3] ), .S0(n342), .S1(n341), .Y(n322) );
  AO22X1M U294 ( .A0(N39), .A1(n368), .B0(RdData[4]), .B1(n149), .Y(n181) );
  MX4X1M U295 ( .A(n327), .B(n325), .C(n326), .D(n324), .S0(N14), .S1(N13), 
        .Y(N39) );
  MX4X1M U296 ( .A(\Register[8][4] ), .B(\Register[9][4] ), .C(
        \Register[10][4] ), .D(\Register[11][4] ), .S0(n342), .S1(n341), .Y(
        n325) );
  MX4X1M U297 ( .A(\Register[4][4] ), .B(\Register[5][4] ), .C(
        \Register[6][4] ), .D(\Register[7][4] ), .S0(n342), .S1(n341), .Y(n326) );
  AO22X1M U298 ( .A0(N38), .A1(n368), .B0(RdData[5]), .B1(n149), .Y(n182) );
  MX4X1M U299 ( .A(n331), .B(n329), .C(n330), .D(n328), .S0(N14), .S1(N13), 
        .Y(N38) );
  MX4XLM U300 ( .A(REG0[5]), .B(REG1[5]), .C(REG2[5]), .D(REG3[5]), .S0(n343), 
        .S1(N12), .Y(n331) );
  MX4X1M U301 ( .A(\Register[8][5] ), .B(\Register[9][5] ), .C(
        \Register[10][5] ), .D(\Register[11][5] ), .S0(n343), .S1(N12), .Y(
        n329) );
  AO22X1M U302 ( .A0(N37), .A1(n368), .B0(RdData[6]), .B1(n149), .Y(n183) );
  MX4X1M U303 ( .A(n335), .B(n333), .C(n334), .D(n332), .S0(N14), .S1(N13), 
        .Y(N37) );
  MX4X1M U304 ( .A(\Register[8][6] ), .B(\Register[9][6] ), .C(
        \Register[10][6] ), .D(\Register[11][6] ), .S0(n343), .S1(N12), .Y(
        n333) );
  MX4X1M U305 ( .A(\Register[4][6] ), .B(\Register[5][6] ), .C(
        \Register[6][6] ), .D(\Register[7][6] ), .S0(n343), .S1(N12), .Y(n334)
         );
  AO22X1M U306 ( .A0(N36), .A1(n368), .B0(RdData[7]), .B1(n149), .Y(n184) );
  MX4X1M U307 ( .A(n339), .B(n337), .C(n338), .D(n336), .S0(N14), .S1(N13), 
        .Y(N36) );
  MX4X1M U308 ( .A(\Register[8][7] ), .B(\Register[9][7] ), .C(
        \Register[10][7] ), .D(\Register[11][7] ), .S0(n343), .S1(N12), .Y(
        n337) );
  MX4X1M U309 ( .A(\Register[4][7] ), .B(\Register[5][7] ), .C(
        \Register[6][7] ), .D(\Register[7][7] ), .S0(n343), .S1(N12), .Y(n338)
         );
  MX4XLM U310 ( .A(REG0[1]), .B(REG1[1]), .C(REG2[1]), .D(REG3[1]), .S0(n342), 
        .S1(N12), .Y(n315) );
  MX4X1M U311 ( .A(\Register[4][1] ), .B(\Register[5][1] ), .C(
        \Register[6][1] ), .D(\Register[7][1] ), .S0(n342), .S1(N12), .Y(n314)
         );
  MX4X1M U312 ( .A(\Register[4][2] ), .B(\Register[5][2] ), .C(
        \Register[6][2] ), .D(\Register[7][2] ), .S0(n342), .S1(n341), .Y(n318) );
  MX4X1M U313 ( .A(\Register[4][5] ), .B(\Register[5][5] ), .C(
        \Register[6][5] ), .D(\Register[7][5] ), .S0(n343), .S1(N12), .Y(n330)
         );
  MX4X1M U314 ( .A(\Register[12][0] ), .B(\Register[13][0] ), .C(
        \Register[14][0] ), .D(\Register[15][0] ), .S0(n342), .S1(n341), .Y(
        n145) );
  MX4X1M U315 ( .A(\Register[12][2] ), .B(\Register[13][2] ), .C(
        \Register[14][2] ), .D(\Register[15][2] ), .S0(n342), .S1(n341), .Y(
        n316) );
  MX4X1M U316 ( .A(\Register[12][3] ), .B(\Register[13][3] ), .C(
        \Register[14][3] ), .D(\Register[15][3] ), .S0(n342), .S1(n341), .Y(
        n320) );
  MX4X1M U317 ( .A(\Register[12][4] ), .B(\Register[13][4] ), .C(
        \Register[14][4] ), .D(\Register[15][4] ), .S0(n342), .S1(n341), .Y(
        n324) );
  MX4X1M U318 ( .A(\Register[12][5] ), .B(\Register[13][5] ), .C(
        \Register[14][5] ), .D(\Register[15][5] ), .S0(n343), .S1(N12), .Y(
        n328) );
  MX4X1M U319 ( .A(\Register[12][6] ), .B(\Register[13][6] ), .C(
        \Register[14][6] ), .D(\Register[15][6] ), .S0(n343), .S1(N12), .Y(
        n332) );
  MX4X1M U320 ( .A(\Register[12][7] ), .B(\Register[13][7] ), .C(
        \Register[14][7] ), .D(\Register[15][7] ), .S0(n343), .S1(N12), .Y(
        n336) );
  MX2XLM U321 ( .A(REG1[5]), .B(WrData[5]), .S0(n138), .Y(n198) );
  MX2XLM U322 ( .A(REG1[1]), .B(WrData[1]), .S0(n138), .Y(n194) );
  MX2XLM U323 ( .A(REG1[2]), .B(WrData[2]), .S0(n138), .Y(n195) );
  INVX2M U324 ( .A(N11), .Y(n344) );
  INVX2M U325 ( .A(N12), .Y(n345) );
  OAI2BB2X1M U326 ( .B0(n364), .B1(n158), .A0N(\Register[4][0] ), .A1N(n158), 
        .Y(n217) );
  OAI2BB2X1M U327 ( .B0(n365), .B1(n158), .A0N(\Register[4][1] ), .A1N(n158), 
        .Y(n218) );
  OAI2BB2X1M U328 ( .B0(n366), .B1(n158), .A0N(\Register[4][2] ), .A1N(n158), 
        .Y(n219) );
  OAI2BB2X1M U329 ( .B0(n367), .B1(n158), .A0N(\Register[4][3] ), .A1N(n158), 
        .Y(n220) );
  OAI2BB2X1M U330 ( .B0(n372), .B1(n158), .A0N(\Register[4][4] ), .A1N(n158), 
        .Y(n221) );
  OAI2BB2X1M U331 ( .B0(n371), .B1(n158), .A0N(\Register[4][5] ), .A1N(n158), 
        .Y(n222) );
  OAI2BB2X1M U332 ( .B0(n370), .B1(n158), .A0N(\Register[4][6] ), .A1N(n158), 
        .Y(n223) );
  OAI2BB2X1M U333 ( .B0(n369), .B1(n158), .A0N(\Register[4][7] ), .A1N(n158), 
        .Y(n224) );
  OAI2BB2X1M U334 ( .B0(n364), .B1(n160), .A0N(\Register[5][0] ), .A1N(n160), 
        .Y(n225) );
  OAI2BB2X1M U335 ( .B0(n365), .B1(n160), .A0N(\Register[5][1] ), .A1N(n160), 
        .Y(n226) );
  OAI2BB2X1M U336 ( .B0(n366), .B1(n160), .A0N(\Register[5][2] ), .A1N(n160), 
        .Y(n227) );
  OAI2BB2X1M U337 ( .B0(n367), .B1(n160), .A0N(\Register[5][3] ), .A1N(n160), 
        .Y(n228) );
  OAI2BB2X1M U338 ( .B0(n372), .B1(n160), .A0N(\Register[5][4] ), .A1N(n160), 
        .Y(n229) );
  OAI2BB2X1M U339 ( .B0(n371), .B1(n160), .A0N(\Register[5][5] ), .A1N(n160), 
        .Y(n230) );
  OAI2BB2X1M U340 ( .B0(n370), .B1(n160), .A0N(\Register[5][6] ), .A1N(n160), 
        .Y(n231) );
  OAI2BB2X1M U341 ( .B0(n369), .B1(n160), .A0N(\Register[5][7] ), .A1N(n160), 
        .Y(n232) );
  OAI2BB2X1M U342 ( .B0(n364), .B1(n161), .A0N(\Register[6][0] ), .A1N(n161), 
        .Y(n233) );
  OAI2BB2X1M U343 ( .B0(n365), .B1(n161), .A0N(\Register[6][1] ), .A1N(n161), 
        .Y(n234) );
  OAI2BB2X1M U344 ( .B0(n366), .B1(n161), .A0N(\Register[6][2] ), .A1N(n161), 
        .Y(n235) );
  OAI2BB2X1M U345 ( .B0(n367), .B1(n161), .A0N(\Register[6][3] ), .A1N(n161), 
        .Y(n236) );
  OAI2BB2X1M U346 ( .B0(n372), .B1(n161), .A0N(\Register[6][4] ), .A1N(n161), 
        .Y(n237) );
  OAI2BB2X1M U347 ( .B0(n371), .B1(n161), .A0N(\Register[6][5] ), .A1N(n161), 
        .Y(n238) );
  OAI2BB2X1M U348 ( .B0(n370), .B1(n161), .A0N(\Register[6][6] ), .A1N(n161), 
        .Y(n239) );
  OAI2BB2X1M U349 ( .B0(n369), .B1(n161), .A0N(\Register[6][7] ), .A1N(n161), 
        .Y(n240) );
  OAI2BB2X1M U350 ( .B0(n364), .B1(n164), .A0N(\Register[7][0] ), .A1N(n164), 
        .Y(n241) );
  OAI2BB2X1M U351 ( .B0(n365), .B1(n164), .A0N(\Register[7][1] ), .A1N(n164), 
        .Y(n242) );
  OAI2BB2X1M U352 ( .B0(n366), .B1(n164), .A0N(\Register[7][2] ), .A1N(n164), 
        .Y(n243) );
  OAI2BB2X1M U353 ( .B0(n367), .B1(n164), .A0N(\Register[7][3] ), .A1N(n164), 
        .Y(n244) );
  OAI2BB2X1M U354 ( .B0(n372), .B1(n164), .A0N(\Register[7][4] ), .A1N(n164), 
        .Y(n245) );
  OAI2BB2X1M U355 ( .B0(n371), .B1(n164), .A0N(\Register[7][5] ), .A1N(n164), 
        .Y(n246) );
  OAI2BB2X1M U356 ( .B0(n370), .B1(n164), .A0N(\Register[7][6] ), .A1N(n164), 
        .Y(n247) );
  OAI2BB2X1M U357 ( .B0(n369), .B1(n164), .A0N(\Register[7][7] ), .A1N(n164), 
        .Y(n248) );
  OAI2BB2X1M U358 ( .B0(n365), .B1(n155), .A0N(REG2[1]), .A1N(n155), .Y(n202)
         );
  OAI2BB2X1M U359 ( .B0(n366), .B1(n155), .A0N(REG2[2]), .A1N(n155), .Y(n203)
         );
  OAI2BB2X1M U360 ( .B0(n367), .B1(n155), .A0N(REG2[3]), .A1N(n155), .Y(n204)
         );
  OAI2BB2X1M U361 ( .B0(n372), .B1(n155), .A0N(REG2[4]), .A1N(n155), .Y(n205)
         );
  OAI2BB2X1M U362 ( .B0(n371), .B1(n155), .A0N(REG2[5]), .A1N(n155), .Y(n206)
         );
  OAI2BB2X1M U363 ( .B0(n370), .B1(n155), .A0N(REG2[6]), .A1N(n155), .Y(n207)
         );
  OAI2BB2X1M U364 ( .B0(n364), .B1(n157), .A0N(REG3[0]), .A1N(n157), .Y(n209)
         );
  OAI2BB2X1M U365 ( .B0(n365), .B1(n157), .A0N(REG3[1]), .A1N(n157), .Y(n210)
         );
  OAI2BB2X1M U366 ( .B0(n366), .B1(n157), .A0N(REG3[2]), .A1N(n157), .Y(n211)
         );
  OAI2BB2X1M U367 ( .B0(n367), .B1(n157), .A0N(REG3[3]), .A1N(n157), .Y(n212)
         );
  OAI2BB2X1M U368 ( .B0(n372), .B1(n157), .A0N(REG3[4]), .A1N(n157), .Y(n213)
         );
  OAI2BB2X1M U369 ( .B0(n370), .B1(n157), .A0N(REG3[6]), .A1N(n157), .Y(n215)
         );
  OAI2BB2X1M U370 ( .B0(n369), .B1(n157), .A0N(REG3[7]), .A1N(n157), .Y(n216)
         );
  MX2XLM U371 ( .A(REG1[4]), .B(WrData[4]), .S0(n138), .Y(n197) );
  MX4XLM U372 ( .A(REG0[4]), .B(REG1[4]), .C(REG2[4]), .D(REG3[4]), .S0(n343), 
        .S1(n341), .Y(n327) );
  MX4XLM U373 ( .A(REG0[7]), .B(REG1[7]), .C(REG2[7]), .D(REG3[7]), .S0(n343), 
        .S1(N12), .Y(n339) );
  MX4XLM U374 ( .A(REG0[0]), .B(REG1[0]), .C(REG2[0]), .D(REG3[0]), .S0(n343), 
        .S1(N12), .Y(n148) );
  MX4XLM U375 ( .A(REG0[6]), .B(REG1[6]), .C(REG2[6]), .D(REG3[6]), .S0(n343), 
        .S1(N12), .Y(n335) );
  MX4XLM U376 ( .A(REG0[3]), .B(REG1[3]), .C(REG2[3]), .D(REG3[3]), .S0(n342), 
        .S1(n341), .Y(n323) );
  MX2XLM U377 ( .A(REG1[3]), .B(WrData[3]), .S0(n138), .Y(n196) );
  MX2XLM U378 ( .A(REG1[6]), .B(WrData[6]), .S0(n138), .Y(n199) );
  MX2XLM U379 ( .A(REG1[7]), .B(WrData[7]), .S0(n138), .Y(n200) );
  MX2XLM U380 ( .A(REG1[0]), .B(WrData[0]), .S0(n138), .Y(n193) );
  MX2XLM U381 ( .A(REG0[7]), .B(WrData[7]), .S0(n361), .Y(n192) );
  INVXLM U382 ( .A(test_se), .Y(n383) );
  INVXLM U383 ( .A(n383), .Y(n379) );
  INVXLM U384 ( .A(n383), .Y(n380) );
  DLY1X1M U385 ( .A(test_se), .Y(n381) );
  DLY1X1M U386 ( .A(test_se), .Y(n382) );
  DLY1X1M U387 ( .A(test_se), .Y(n384) );
endmodule


module SYS_CTRL_test_1 ( CLK, RST, ALU_OUT, OUT_Valid, ALU_FUN, EN, CLK_EN, 
        Address, WrEn, RdEn, WrData, RdData, RdData_Valid, RX_P_DATA, RX_D_VLD, 
        clk_div_en, FIFO_FULL, TX_D_VLD, TX_P_DATA, test_si, test_so, test_se
 );
  input [15:0] ALU_OUT;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  input [7:0] RdData;
  input [7:0] RX_P_DATA;
  output [7:0] TX_P_DATA;
  input CLK, RST, OUT_Valid, RdData_Valid, RX_D_VLD, FIFO_FULL, test_si,
         test_se;
  output EN, CLK_EN, WrEn, RdEn, clk_div_en, TX_D_VLD, test_so;
  wire   FIFO_ALU_RD_REG, n21, n22, n23, n24, n32, n33, n34, n35, n36, n37,
         n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51,
         n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65,
         n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79,
         n80, n81, n82, n14, n15, n16, n17, n18, n19, n20, n25, n26, n27, n28,
         n29, n30, n31, n83, n84, n85, n86, n87, n88, n89, n90;
  wire   [3:0] current_state;
  wire   [3:0] next_state;
  assign test_so = n19;

  SDFFRX1M \Address_REG_reg[0]  ( .D(n81), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(n90), .QN(n24) );
  SDFFRX1M \Address_REG_reg[2]  ( .D(n79), .SI(n89), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n88), .QN(n22) );
  SDFFRX1M \Address_REG_reg[1]  ( .D(n80), .SI(n90), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n89), .QN(n23) );
  SDFFRQX2M FIFO_ALU_RD_REG_reg ( .D(n82), .SI(n87), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(FIFO_ALU_RD_REG) );
  SDFFRQX2M \current_state_reg[3]  ( .D(next_state[3]), .SI(n28), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(current_state[3]) );
  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(current_state[1]), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[2]) );
  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(n30), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(FIFO_ALU_RD_REG), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[0]) );
  SDFFRX1M \Address_REG_reg[3]  ( .D(n78), .SI(n88), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n87), .QN(n21) );
  INVX2M U12 ( .A(1'b0), .Y(clk_div_en) );
  NOR2X2M U15 ( .A(n50), .B(n38), .Y(ALU_FUN[3]) );
  NOR2X2M U16 ( .A(n38), .B(n59), .Y(ALU_FUN[2]) );
  OAI22X2M U17 ( .A0(n35), .A1(n59), .B0(n22), .B1(n77), .Y(Address[2]) );
  INVX2M U18 ( .A(WrEn), .Y(n20) );
  INVX2M U19 ( .A(FIFO_FULL), .Y(n17) );
  INVX2M U20 ( .A(n73), .Y(n14) );
  INVX2M U21 ( .A(n74), .Y(n15) );
  NOR2X2M U22 ( .A(n38), .B(n60), .Y(ALU_FUN[1]) );
  NOR2X2M U23 ( .A(n38), .B(n61), .Y(ALU_FUN[0]) );
  NAND3X2M U24 ( .A(n30), .B(n28), .C(n62), .Y(n35) );
  NOR2X2M U25 ( .A(n31), .B(n58), .Y(WrEn) );
  AND2X2M U26 ( .A(n39), .B(n44), .Y(n58) );
  OR2X2M U27 ( .A(n63), .B(n31), .Y(n77) );
  AND2X2M U28 ( .A(n63), .B(n54), .Y(n39) );
  NOR2X2M U29 ( .A(n35), .B(n31), .Y(RdEn) );
  NAND2X2M U30 ( .A(n56), .B(n30), .Y(n43) );
  NOR2X2M U31 ( .A(n58), .B(n59), .Y(WrData[2]) );
  NOR2X2M U32 ( .A(n58), .B(n60), .Y(WrData[1]) );
  NOR2X2M U33 ( .A(n83), .B(n20), .Y(WrData[7]) );
  NOR2X2M U34 ( .A(n58), .B(n50), .Y(WrData[3]) );
  NOR2X2M U35 ( .A(n58), .B(n61), .Y(WrData[0]) );
  NOR2X2M U36 ( .A(n84), .B(n20), .Y(WrData[4]) );
  OAI21BX1M U37 ( .A0(RdEn), .A1(n18), .B0N(EN), .Y(n82) );
  NAND3X2M U38 ( .A(n18), .B(n17), .C(n75), .Y(n73) );
  NAND2X2M U39 ( .A(n32), .B(n17), .Y(n74) );
  NAND3X2M U40 ( .A(n72), .B(n74), .C(n73), .Y(TX_D_VLD) );
  INVX2M U41 ( .A(n72), .Y(n16) );
  AO21XLM U42 ( .A0(n32), .A1(FIFO_FULL), .B0(n16), .Y(next_state[3]) );
  OAI31X1M U43 ( .A0(n42), .A1(n43), .A2(n31), .B0(n44), .Y(n33) );
  NAND3X2M U44 ( .A(n86), .B(n84), .C(n45), .Y(n42) );
  INVX2M U45 ( .A(n57), .Y(n26) );
  OAI22X4M U46 ( .A0(n35), .A1(n50), .B0(n21), .B1(n77), .Y(Address[3]) );
  NOR3X2M U47 ( .A(current_state[1]), .B(current_state[3]), .C(n28), .Y(n76)
         );
  NOR2X2M U48 ( .A(n29), .B(current_state[3]), .Y(n62) );
  NAND2X2M U49 ( .A(current_state[0]), .B(n76), .Y(n38) );
  NAND2X2M U50 ( .A(RX_D_VLD), .B(RX_P_DATA[3]), .Y(n50) );
  INVX2M U51 ( .A(RX_D_VLD), .Y(n31) );
  NAND2X2M U52 ( .A(RX_D_VLD), .B(RX_P_DATA[2]), .Y(n59) );
  NAND2X2M U53 ( .A(RX_P_DATA[1]), .B(RX_D_VLD), .Y(n60) );
  NAND2X2M U54 ( .A(RX_P_DATA[0]), .B(RX_D_VLD), .Y(n61) );
  INVX2M U55 ( .A(current_state[0]), .Y(n30) );
  INVX2M U56 ( .A(current_state[2]), .Y(n28) );
  NAND3X2M U57 ( .A(current_state[0]), .B(current_state[2]), .C(n62), .Y(n54)
         );
  NAND3X2M U58 ( .A(current_state[0]), .B(n28), .C(n62), .Y(n63) );
  NAND3X2M U59 ( .A(current_state[2]), .B(n30), .C(n62), .Y(n44) );
  INVX2M U60 ( .A(current_state[1]), .Y(n29) );
  OAI222X1M U61 ( .A0(n31), .A1(n54), .B0(n24), .B1(n77), .C0(n35), .C1(n61), 
        .Y(Address[0]) );
  OAI22X1M U62 ( .A0(n35), .A1(n60), .B0(n23), .B1(n77), .Y(Address[1]) );
  OAI211X2M U63 ( .A0(n31), .A1(n44), .B0(n25), .C0(n46), .Y(next_state[0]) );
  AOI33X2M U64 ( .A0(n86), .A1(n84), .A2(n27), .B0(n47), .B1(n19), .B2(
        current_state[0]), .Y(n46) );
  OAI22X1M U65 ( .A0(current_state[1]), .A1(OUT_Valid), .B0(current_state[2]), 
        .B1(n48), .Y(n47) );
  NOR2X2M U66 ( .A(n31), .B(n29), .Y(n48) );
  NOR3X2M U67 ( .A(current_state[2]), .B(current_state[3]), .C(
        current_state[1]), .Y(n56) );
  NOR4X1M U68 ( .A(n19), .B(n28), .C(current_state[0]), .D(current_state[1]), 
        .Y(n32) );
  NOR2BX2M U69 ( .AN(n76), .B(current_state[0]), .Y(n75) );
  NOR2BX2M U70 ( .AN(RX_P_DATA[5]), .B(n20), .Y(WrData[5]) );
  NOR2BX2M U71 ( .AN(RX_P_DATA[6]), .B(n20), .Y(WrData[6]) );
  OAI211X2M U72 ( .A0(RX_D_VLD), .A1(n39), .B0(n40), .C0(n41), .Y(
        next_state[1]) );
  AOI2BB1X2M U73 ( .A0N(n35), .A1N(RdData_Valid), .B0(n33), .Y(n41) );
  AOI31X2M U74 ( .A0(RX_P_DATA[4]), .A1(RX_P_DATA[0]), .A2(n27), .B0(n26), .Y(
        n40) );
  OAI2BB1X2M U75 ( .A0N(ALU_OUT[9]), .A1N(n15), .B0(n70), .Y(TX_P_DATA[1]) );
  AOI22X1M U76 ( .A0(RdData[1]), .A1(n14), .B0(ALU_OUT[1]), .B1(n16), .Y(n70)
         );
  OAI2BB1X2M U77 ( .A0N(ALU_OUT[10]), .A1N(n15), .B0(n69), .Y(TX_P_DATA[2]) );
  AOI22X1M U78 ( .A0(RdData[2]), .A1(n14), .B0(ALU_OUT[2]), .B1(n16), .Y(n69)
         );
  OAI2BB1X2M U79 ( .A0N(ALU_OUT[11]), .A1N(n15), .B0(n68), .Y(TX_P_DATA[3]) );
  AOI22X1M U80 ( .A0(RdData[3]), .A1(n14), .B0(ALU_OUT[3]), .B1(n16), .Y(n68)
         );
  OAI2BB1X2M U81 ( .A0N(ALU_OUT[12]), .A1N(n15), .B0(n67), .Y(TX_P_DATA[4]) );
  AOI22X1M U82 ( .A0(RdData[4]), .A1(n14), .B0(ALU_OUT[4]), .B1(n16), .Y(n67)
         );
  OAI2BB1X2M U83 ( .A0N(ALU_OUT[13]), .A1N(n15), .B0(n66), .Y(TX_P_DATA[5]) );
  AOI22X1M U84 ( .A0(RdData[5]), .A1(n14), .B0(ALU_OUT[5]), .B1(n16), .Y(n66)
         );
  OAI2BB1X2M U85 ( .A0N(ALU_OUT[14]), .A1N(n15), .B0(n65), .Y(TX_P_DATA[6]) );
  AOI22X1M U86 ( .A0(RdData[6]), .A1(n14), .B0(ALU_OUT[6]), .B1(n16), .Y(n65)
         );
  OAI2BB1X2M U87 ( .A0N(ALU_OUT[15]), .A1N(n15), .B0(n64), .Y(TX_P_DATA[7]) );
  AOI22X1M U88 ( .A0(RdData[7]), .A1(n14), .B0(ALU_OUT[7]), .B1(n16), .Y(n64)
         );
  NAND3X2M U89 ( .A(n75), .B(n17), .C(FIFO_ALU_RD_REG), .Y(n72) );
  INVX2M U90 ( .A(n52), .Y(n25) );
  OAI31X1M U91 ( .A0(n53), .A1(n86), .A2(n84), .B0(n54), .Y(n52) );
  NAND3BX2M U92 ( .AN(n43), .B(n45), .C(RX_D_VLD), .Y(n53) );
  AND4X2M U93 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[3]), .C(RX_P_DATA[7]), .D(n55), 
        .Y(n45) );
  NOR3X2M U94 ( .A(n85), .B(RX_P_DATA[5]), .C(RX_P_DATA[1]), .Y(n55) );
  INVX2M U95 ( .A(current_state[3]), .Y(n19) );
  INVX2M U96 ( .A(RX_P_DATA[2]), .Y(n85) );
  NAND3BX2M U97 ( .AN(n33), .B(n25), .C(n34), .Y(next_state[2]) );
  AOI2B1X1M U98 ( .A1N(n35), .A0(RdData_Valid), .B0(n36), .Y(n34) );
  OAI31X1M U99 ( .A0(n28), .A1(current_state[1]), .A2(n37), .B0(n38), .Y(n36)
         );
  AOI22X1M U100 ( .A0(FIFO_ALU_RD_REG), .A1(n19), .B0(FIFO_FULL), .B1(n30), 
        .Y(n37) );
  INVX2M U101 ( .A(FIFO_ALU_RD_REG), .Y(n18) );
  INVX2M U102 ( .A(n49), .Y(n27) );
  NAND4BX1M U103 ( .AN(n50), .B(RX_P_DATA[1]), .C(RX_P_DATA[5]), .D(n51), .Y(
        n49) );
  NOR4X1M U104 ( .A(RX_P_DATA[6]), .B(RX_P_DATA[2]), .C(n83), .D(n43), .Y(n51)
         );
  OAI22X1M U105 ( .A0(n86), .A1(n57), .B0(n26), .B1(n24), .Y(n81) );
  OAI22X1M U106 ( .A0(n85), .A1(n57), .B0(n26), .B1(n22), .Y(n79) );
  NAND3X2M U107 ( .A(n56), .B(current_state[0]), .C(RX_D_VLD), .Y(n57) );
  OAI2BB2X1M U108 ( .B0(n26), .B1(n23), .A0N(RX_P_DATA[1]), .A1N(n26), .Y(n80)
         );
  OAI2BB2X1M U109 ( .B0(n26), .B1(n21), .A0N(RX_P_DATA[3]), .A1N(n26), .Y(n78)
         );
  INVX2M U110 ( .A(RX_P_DATA[0]), .Y(n86) );
  INVX2M U111 ( .A(RX_P_DATA[7]), .Y(n83) );
  INVX2M U112 ( .A(RX_P_DATA[4]), .Y(n84) );
  BUFX2M U113 ( .A(EN), .Y(CLK_EN) );
  NOR2X2M U114 ( .A(n38), .B(n31), .Y(EN) );
  AOI22X1M U115 ( .A0(RdData[0]), .A1(n14), .B0(ALU_OUT[0]), .B1(n16), .Y(n71)
         );
  OAI2BB1X2M U116 ( .A0N(ALU_OUT[8]), .A1N(n15), .B0(n71), .Y(TX_P_DATA[0]) );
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


module ClkDiv_WIDTH8_test_1 ( I_ref_clk, I_rst_n, I_clk_en, I_div_ratio, 
        o_div_clk, test_si, test_so, test_se );
  input [7:0] I_div_ratio;
  input I_ref_clk, I_rst_n, I_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N0, o_div_clk_temp, N11, N12, N13, N14, N15, N16, N17, N18, N19, N23,
         N24, N25, N26, N27, N28, N29, N30, N41, N42, N43, N44, N45, N46, N47,
         N48, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n42,
         n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56,
         n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70,
         n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n85,
         n87, n89, n91, n93, n95, n97, n99, n109;
  wire   [7:0] div_ratio_temp;
  wire   [7:0] CLK_COUNTER;
  assign test_so = N0;

  ClkDiv_WIDTH8_1_DW01_inc_0 add_42 ( .A(CLK_COUNTER), .SUM({N30, N29, N28, 
        N27, N26, N25, N24, N23}) );
  SDFFRQX2M o_div_clk_temp_reg ( .D(n109), .SI(div_ratio_temp[7]), .SE(test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(o_div_clk_temp) );
  SDFFRQX2M \div_ratio_temp_reg[7]  ( .D(n85), .SI(div_ratio_temp[6]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[7]) );
  SDFFRQX2M \div_ratio_temp_reg[6]  ( .D(n87), .SI(div_ratio_temp[5]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[6]) );
  SDFFRQX2M \div_ratio_temp_reg[5]  ( .D(n89), .SI(div_ratio_temp[4]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[5]) );
  SDFFRQX2M \div_ratio_temp_reg[4]  ( .D(n91), .SI(div_ratio_temp[3]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[4]) );
  SDFFRQX2M \div_ratio_temp_reg[3]  ( .D(n93), .SI(div_ratio_temp[2]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[3]) );
  SDFFRQX2M \div_ratio_temp_reg[2]  ( .D(n95), .SI(div_ratio_temp[1]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[2]) );
  SDFFRQX2M \div_ratio_temp_reg[1]  ( .D(n97), .SI(div_ratio_temp[0]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[1]) );
  SDFFRQX2M \div_ratio_temp_reg[0]  ( .D(n99), .SI(CLK_COUNTER[7]), .SE(
        test_se), .CK(I_ref_clk), .RN(I_rst_n), .Q(div_ratio_temp[0]) );
  SDFFRQX2M \CLK_COUNTER_reg[7]  ( .D(N48), .SI(CLK_COUNTER[6]), .SE(test_se), 
        .CK(I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[7]) );
  SDFFRQX2M \CLK_COUNTER_reg[6]  ( .D(N47), .SI(n56), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[6]) );
  SDFFRQX2M \CLK_COUNTER_reg[5]  ( .D(N46), .SI(n55), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[5]) );
  SDFFRQX2M \CLK_COUNTER_reg[0]  ( .D(N41), .SI(test_si), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[0]) );
  SDFFRQX2M \CLK_COUNTER_reg[1]  ( .D(N42), .SI(CLK_COUNTER[0]), .SE(test_se), 
        .CK(I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[1]) );
  SDFFRQX2M \CLK_COUNTER_reg[3]  ( .D(N44), .SI(n61), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[3]) );
  SDFFRQX2M \CLK_COUNTER_reg[4]  ( .D(N45), .SI(CLK_COUNTER[3]), .SE(test_se), 
        .CK(I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[4]) );
  SDFFRQX2M \CLK_COUNTER_reg[2]  ( .D(N43), .SI(CLK_COUNTER[1]), .SE(test_se), 
        .CK(I_ref_clk), .RN(I_rst_n), .Q(CLK_COUNTER[2]) );
  SDFFRQX2M temp_reg ( .D(n83), .SI(o_div_clk_temp), .SE(test_se), .CK(
        I_ref_clk), .RN(I_rst_n), .Q(N0) );
  OR4X1M U3 ( .A(n46), .B(n45), .C(n44), .D(n43), .Y(n1) );
  OR2X2M U4 ( .A(I_div_ratio[1]), .B(I_div_ratio[0]), .Y(n2) );
  NAND2X2M U5 ( .A(I_clk_en), .B(n71), .Y(n47) );
  MX2X2M U6 ( .A(I_ref_clk), .B(o_div_clk_temp), .S0(N0), .Y(o_div_clk) );
  CLKINVX1M U7 ( .A(I_div_ratio[0]), .Y(N11) );
  OAI2BB1X1M U8 ( .A0N(I_div_ratio[0]), .A1N(I_div_ratio[1]), .B0(n2), .Y(N12)
         );
  OR2X1M U9 ( .A(n2), .B(I_div_ratio[2]), .Y(n3) );
  OAI2BB1X1M U10 ( .A0N(n2), .A1N(I_div_ratio[2]), .B0(n3), .Y(N13) );
  OR2X1M U11 ( .A(n3), .B(I_div_ratio[3]), .Y(n4) );
  OAI2BB1X1M U12 ( .A0N(n3), .A1N(I_div_ratio[3]), .B0(n4), .Y(N14) );
  OR2X1M U13 ( .A(n4), .B(I_div_ratio[4]), .Y(n5) );
  OAI2BB1X1M U14 ( .A0N(n4), .A1N(I_div_ratio[4]), .B0(n5), .Y(N15) );
  OR2X1M U15 ( .A(n5), .B(I_div_ratio[5]), .Y(n6) );
  OAI2BB1X1M U16 ( .A0N(n5), .A1N(I_div_ratio[5]), .B0(n6), .Y(N16) );
  OR2X1M U17 ( .A(n6), .B(I_div_ratio[6]), .Y(n7) );
  OAI2BB1X1M U18 ( .A0N(n6), .A1N(I_div_ratio[6]), .B0(n7), .Y(N17) );
  NOR2X1M U19 ( .A(n7), .B(I_div_ratio[7]), .Y(N19) );
  AO21XLM U20 ( .A0(n7), .A1(I_div_ratio[7]), .B0(N19), .Y(N18) );
  XNOR2X1M U21 ( .A(N17), .B(CLK_COUNTER[6]), .Y(n11) );
  XNOR2X1M U22 ( .A(N16), .B(CLK_COUNTER[5]), .Y(n10) );
  XNOR2X1M U23 ( .A(N15), .B(CLK_COUNTER[4]), .Y(n9) );
  XNOR2X1M U24 ( .A(N14), .B(CLK_COUNTER[3]), .Y(n8) );
  NAND4X1M U25 ( .A(n11), .B(n10), .C(n9), .D(n8), .Y(n46) );
  NOR2BX1M U26 ( .AN(N11), .B(CLK_COUNTER[0]), .Y(n12) );
  OAI2B2X1M U27 ( .A1N(CLK_COUNTER[1]), .A0(n12), .B0(N12), .B1(n12), .Y(n42)
         );
  NOR2BX1M U28 ( .AN(CLK_COUNTER[0]), .B(N11), .Y(n13) );
  OAI2B2X1M U29 ( .A1N(N12), .A0(n13), .B0(CLK_COUNTER[1]), .B1(n13), .Y(n14)
         );
  NAND3BX1M U30 ( .AN(N19), .B(n42), .C(n14), .Y(n45) );
  CLKXOR2X2M U49 ( .A(N18), .B(CLK_COUNTER[7]), .Y(n44) );
  CLKXOR2X2M U50 ( .A(N13), .B(CLK_COUNTER[2]), .Y(n43) );
  CLKMX2X2M U51 ( .A(I_div_ratio[7]), .B(div_ratio_temp[7]), .S0(n47), .Y(n85)
         );
  CLKMX2X2M U52 ( .A(I_div_ratio[6]), .B(div_ratio_temp[6]), .S0(n47), .Y(n87)
         );
  CLKMX2X2M U53 ( .A(I_div_ratio[5]), .B(div_ratio_temp[5]), .S0(n47), .Y(n89)
         );
  CLKMX2X2M U54 ( .A(I_div_ratio[4]), .B(div_ratio_temp[4]), .S0(n47), .Y(n91)
         );
  CLKMX2X2M U55 ( .A(I_div_ratio[3]), .B(div_ratio_temp[3]), .S0(n47), .Y(n93)
         );
  CLKMX2X2M U56 ( .A(I_div_ratio[2]), .B(div_ratio_temp[2]), .S0(n47), .Y(n95)
         );
  CLKMX2X2M U57 ( .A(I_div_ratio[1]), .B(div_ratio_temp[1]), .S0(n47), .Y(n97)
         );
  CLKMX2X2M U58 ( .A(I_div_ratio[0]), .B(div_ratio_temp[0]), .S0(n47), .Y(n99)
         );
  CLKMX2X2M U59 ( .A(o_div_clk_temp), .B(n48), .S0(n83), .Y(n109) );
  OAI21X1M U60 ( .A0(CLK_COUNTER[7]), .A1(n49), .B0(n50), .Y(n48) );
  AOI2B1X1M U61 ( .A1N(CLK_COUNTER[6]), .A0(I_div_ratio[7]), .B0(n51), .Y(n49)
         );
  AOI221XLM U62 ( .A0(CLK_COUNTER[5]), .A1(n52), .B0(CLK_COUNTER[6]), .B1(n53), 
        .C0(n54), .Y(n51) );
  AOI221XLM U63 ( .A0(I_div_ratio[5]), .A1(n55), .B0(I_div_ratio[6]), .B1(n56), 
        .C0(n57), .Y(n54) );
  AOI221XLM U64 ( .A0(CLK_COUNTER[3]), .A1(n58), .B0(CLK_COUNTER[4]), .B1(n59), 
        .C0(n60), .Y(n57) );
  AOI221XLM U65 ( .A0(I_div_ratio[3]), .A1(n61), .B0(I_div_ratio[4]), .B1(n62), 
        .C0(n63), .Y(n60) );
  AOI211X1M U66 ( .A0(CLK_COUNTER[2]), .A1(n64), .B0(n65), .C0(n66), .Y(n63)
         );
  AOI31X1M U67 ( .A0(n67), .A1(n68), .A2(I_div_ratio[1]), .B0(I_div_ratio[2]), 
        .Y(n66) );
  AOI21X1M U68 ( .A0(I_div_ratio[1]), .A1(n67), .B0(n68), .Y(n65) );
  CLKINVX1M U69 ( .A(CLK_COUNTER[1]), .Y(n68) );
  CLKINVX1M U70 ( .A(CLK_COUNTER[0]), .Y(n67) );
  CLKINVX1M U71 ( .A(CLK_COUNTER[3]), .Y(n62) );
  CLKINVX1M U72 ( .A(CLK_COUNTER[2]), .Y(n61) );
  CLKINVX1M U73 ( .A(I_div_ratio[5]), .Y(n59) );
  CLKINVX1M U74 ( .A(I_div_ratio[4]), .Y(n58) );
  CLKINVX1M U75 ( .A(CLK_COUNTER[5]), .Y(n56) );
  CLKINVX1M U76 ( .A(CLK_COUNTER[4]), .Y(n55) );
  CLKINVX1M U77 ( .A(I_div_ratio[7]), .Y(n53) );
  CLKINVX1M U78 ( .A(I_div_ratio[6]), .Y(n52) );
  NOR2BX1M U79 ( .AN(N30), .B(n69), .Y(N48) );
  NOR2BX1M U80 ( .AN(N29), .B(n69), .Y(N47) );
  NOR2BX1M U81 ( .AN(N28), .B(n69), .Y(N46) );
  NOR2BX1M U82 ( .AN(N27), .B(n69), .Y(N45) );
  NOR2BX1M U83 ( .AN(N26), .B(n69), .Y(N44) );
  NOR2BX1M U84 ( .AN(N25), .B(n69), .Y(N43) );
  NOR2BX1M U85 ( .AN(N24), .B(n69), .Y(N42) );
  NAND3X1M U86 ( .A(n83), .B(n1), .C(n50), .Y(n69) );
  CLKINVX1M U87 ( .A(n47), .Y(n83) );
  AOI21X1M U88 ( .A0(n50), .A1(n70), .B0(n47), .Y(N41) );
  NAND4BBX1M U89 ( .AN(I_div_ratio[2]), .BN(I_div_ratio[1]), .C(n64), .D(n72), 
        .Y(n71) );
  NOR4X1M U90 ( .A(I_div_ratio[7]), .B(I_div_ratio[6]), .C(I_div_ratio[5]), 
        .D(I_div_ratio[4]), .Y(n72) );
  CLKINVX1M U91 ( .A(I_div_ratio[3]), .Y(n64) );
  CLKNAND2X2M U92 ( .A(N23), .B(n1), .Y(n70) );
  AND2X1M U93 ( .A(n73), .B(n74), .Y(n50) );
  NOR4X1M U94 ( .A(n75), .B(n76), .C(n77), .D(n78), .Y(n74) );
  CLKXOR2X2M U95 ( .A(div_ratio_temp[3]), .B(I_div_ratio[3]), .Y(n78) );
  CLKXOR2X2M U96 ( .A(div_ratio_temp[2]), .B(I_div_ratio[2]), .Y(n77) );
  CLKXOR2X2M U97 ( .A(div_ratio_temp[1]), .B(I_div_ratio[1]), .Y(n76) );
  CLKXOR2X2M U98 ( .A(div_ratio_temp[0]), .B(I_div_ratio[0]), .Y(n75) );
  NOR4X1M U99 ( .A(n79), .B(n80), .C(n81), .D(n82), .Y(n73) );
  CLKXOR2X2M U100 ( .A(div_ratio_temp[7]), .B(I_div_ratio[7]), .Y(n82) );
  CLKXOR2X2M U101 ( .A(div_ratio_temp[6]), .B(I_div_ratio[6]), .Y(n81) );
  CLKXOR2X2M U102 ( .A(div_ratio_temp[5]), .B(I_div_ratio[5]), .Y(n80) );
  CLKXOR2X2M U103 ( .A(div_ratio_temp[4]), .B(I_div_ratio[4]), .Y(n79) );
endmodule


module strt_check ( strt_chk_en, sampled_bit, strt_glitch );
  input strt_chk_en, sampled_bit;
  output strt_glitch;


  AND2X2M U2 ( .A(strt_chk_en), .B(sampled_bit), .Y(strt_glitch) );
endmodule


module FSM_test_1 ( CLK, RST, RX_IN, PAR_EN, edge_cnt, bit_cnt, par_err, 
        strt_glitch, stp_err, max_edge, half_edge_cnt, prescale, 
        counter_enable, dat_samp_en, deser_en, par_chk_en, strt_chk_en, 
        stp_chk_en, data_valid, stp_done_flag, par_done_flag, test_si, test_so, 
        test_se );
  input [4:0] edge_cnt;
  input [3:0] bit_cnt;
  input [4:0] half_edge_cnt;
  input [5:0] prescale;
  input CLK, RST, RX_IN, PAR_EN, par_err, strt_glitch, stp_err, max_edge,
         test_si, test_se;
  output counter_enable, dat_samp_en, deser_en, par_chk_en, strt_chk_en,
         stp_chk_en, data_valid, stp_done_flag, par_done_flag, test_so;
  wire   N18, N19, N20, N21, N22, N23, N45, N46, N47, N48, N49, N50, N51, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, \add_41/carry[4] , \add_41/carry[3] , \r79/carry[2] ,
         \r79/carry[3] , \r79/carry[4] , n1, n3, n4, n5, n6, n7, n8, n9, n10,
         n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n42, n43,
         n44, n45, n46, n47, n48;
  wire   [2:0] current_state;
  wire   [2:0] next_state;
  assign N18 = half_edge_cnt[0];
  assign test_so = current_state[2];

  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(current_state[1]), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[2]) );
  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(current_state[0]), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(test_si), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(current_state[0]) );
  NOR2X2M U6 ( .A(n23), .B(n43), .Y(n41) );
  INVX2M U7 ( .A(max_edge), .Y(n45) );
  NAND3XLM U8 ( .A(n23), .B(n48), .C(max_edge), .Y(n37) );
  NAND2BX2M U9 ( .AN(RX_IN), .B(n1), .Y(n28) );
  OAI211X2M U10 ( .A0(strt_glitch), .A1(n26), .B0(n25), .C0(n41), .Y(
        counter_enable) );
  INVX2M U11 ( .A(n39), .Y(n25) );
  NOR2BX2M U12 ( .AN(N51), .B(n26), .Y(strt_chk_en) );
  NAND2X2M U13 ( .A(strt_glitch), .B(N51), .Y(n36) );
  NOR3X2M U14 ( .A(n29), .B(n24), .C(n1), .Y(deser_en) );
  INVX2M U15 ( .A(half_edge_cnt[1]), .Y(N19) );
  NAND2X2M U16 ( .A(n41), .B(n26), .Y(dat_samp_en) );
  INVX2M U17 ( .A(n27), .Y(n23) );
  INVX2M U18 ( .A(n29), .Y(n43) );
  OAI32XLM U19 ( .A0(n27), .A1(stp_err), .A2(max_edge), .B0(n30), .B1(n29), 
        .Y(next_state[2]) );
  AOI32XLM U20 ( .A0(n24), .A1(n47), .A2(max_edge), .B0(n31), .B1(n46), .Y(n30) );
  NOR2X2M U21 ( .A(PAR_EN), .B(n24), .Y(n31) );
  INVX2M U22 ( .A(n32), .Y(n46) );
  NAND3XLM U23 ( .A(bit_cnt[3]), .B(max_edge), .C(n40), .Y(n32) );
  NOR3X2M U24 ( .A(bit_cnt[0]), .B(bit_cnt[2]), .C(bit_cnt[1]), .Y(n40) );
  NOR3X2M U25 ( .A(n29), .B(current_state[0]), .C(n1), .Y(par_chk_en) );
  NOR2X2M U26 ( .A(n27), .B(n1), .Y(stp_chk_en) );
  OAI221X1M U27 ( .A0(RX_IN), .A1(n37), .B0(n22), .B1(n26), .C0(n38), .Y(
        next_state[0]) );
  INVX2M U28 ( .A(n36), .Y(n22) );
  AOI32X1M U29 ( .A0(current_state[0]), .A1(n32), .A2(n43), .B0(n39), .B1(n42), 
        .Y(n38) );
  OAI211X2M U30 ( .A0(n33), .A1(n29), .B0(n34), .C0(n35), .Y(next_state[1]) );
  NAND4XLM U31 ( .A(max_edge), .B(current_state[0]), .C(n36), .D(n44), .Y(n35)
         );
  NAND4X2M U32 ( .A(current_state[1]), .B(n24), .C(n45), .D(n48), .Y(n34) );
  NOR3X2M U33 ( .A(n47), .B(current_state[0]), .C(n45), .Y(n33) );
  NOR2X2M U34 ( .A(par_err), .B(n37), .Y(data_valid) );
  OR4X1M U35 ( .A(n21), .B(n20), .C(n19), .D(n18), .Y(n1) );
  NOR3X2M U36 ( .A(current_state[0]), .B(current_state[2]), .C(RX_IN), .Y(n39)
         );
  NAND2X2M U37 ( .A(current_state[1]), .B(n44), .Y(n29) );
  NAND3X2M U38 ( .A(n42), .B(n44), .C(current_state[0]), .Y(n26) );
  INVX2M U39 ( .A(current_state[0]), .Y(n24) );
  NAND3X2M U40 ( .A(current_state[1]), .B(n24), .C(current_state[2]), .Y(n27)
         );
  INVX2M U41 ( .A(current_state[2]), .Y(n44) );
  INVX2M U42 ( .A(current_state[1]), .Y(n42) );
  INVX2M U43 ( .A(stp_err), .Y(n48) );
  INVX2M U44 ( .A(par_err), .Y(n47) );
  BUFX2M U45 ( .A(stp_done_flag), .Y(par_done_flag) );
  OAI31X1M U46 ( .A0(n28), .A1(n27), .A2(n45), .B0(n26), .Y(stp_done_flag) );
  AND2X1M U47 ( .A(\r79/carry[4] ), .B(prescale[5]), .Y(N50) );
  CLKXOR2X2M U48 ( .A(prescale[5]), .B(\r79/carry[4] ), .Y(N49) );
  AND2X1M U49 ( .A(\r79/carry[3] ), .B(prescale[4]), .Y(\r79/carry[4] ) );
  CLKXOR2X2M U50 ( .A(prescale[4]), .B(\r79/carry[3] ), .Y(N48) );
  AND2X1M U51 ( .A(\r79/carry[2] ), .B(prescale[3]), .Y(\r79/carry[3] ) );
  CLKXOR2X2M U52 ( .A(prescale[3]), .B(\r79/carry[2] ), .Y(N47) );
  OR2X1M U53 ( .A(prescale[2]), .B(prescale[1]), .Y(\r79/carry[2] ) );
  XNOR2X1M U54 ( .A(prescale[1]), .B(prescale[2]), .Y(N46) );
  AND2X1M U55 ( .A(\add_41/carry[4] ), .B(half_edge_cnt[4]), .Y(N23) );
  CLKXOR2X2M U56 ( .A(half_edge_cnt[4]), .B(\add_41/carry[4] ), .Y(N22) );
  AND2X1M U57 ( .A(\add_41/carry[3] ), .B(half_edge_cnt[3]), .Y(
        \add_41/carry[4] ) );
  CLKXOR2X2M U58 ( .A(half_edge_cnt[3]), .B(\add_41/carry[3] ), .Y(N21) );
  AND2X1M U59 ( .A(half_edge_cnt[1]), .B(half_edge_cnt[2]), .Y(
        \add_41/carry[3] ) );
  CLKXOR2X2M U60 ( .A(half_edge_cnt[2]), .B(half_edge_cnt[1]), .Y(N20) );
  CLKINVX1M U61 ( .A(prescale[1]), .Y(N45) );
  NOR2BX1M U62 ( .AN(N45), .B(edge_cnt[0]), .Y(n3) );
  OAI2B2X1M U63 ( .A1N(edge_cnt[1]), .A0(n3), .B0(N46), .B1(n3), .Y(n6) );
  NOR2BX1M U64 ( .AN(edge_cnt[0]), .B(N45), .Y(n4) );
  OAI2B2X1M U65 ( .A1N(N46), .A0(n4), .B0(edge_cnt[1]), .B1(n4), .Y(n5) );
  NAND3BX1M U66 ( .AN(N50), .B(n6), .C(n5), .Y(n10) );
  CLKXOR2X2M U67 ( .A(N49), .B(edge_cnt[4]), .Y(n9) );
  CLKXOR2X2M U68 ( .A(N47), .B(edge_cnt[2]), .Y(n8) );
  CLKXOR2X2M U69 ( .A(N48), .B(edge_cnt[3]), .Y(n7) );
  NOR4X1M U70 ( .A(n10), .B(n9), .C(n8), .D(n7), .Y(N51) );
  NOR2BX1M U71 ( .AN(N18), .B(edge_cnt[0]), .Y(n14) );
  OAI2B2X1M U72 ( .A1N(edge_cnt[1]), .A0(n14), .B0(N19), .B1(n14), .Y(n17) );
  NOR2BX1M U73 ( .AN(edge_cnt[0]), .B(N18), .Y(n15) );
  OAI2B2X1M U74 ( .A1N(N19), .A0(n15), .B0(edge_cnt[1]), .B1(n15), .Y(n16) );
  NAND3BX1M U75 ( .AN(N23), .B(n17), .C(n16), .Y(n21) );
  CLKXOR2X2M U76 ( .A(N22), .B(edge_cnt[4]), .Y(n20) );
  CLKXOR2X2M U77 ( .A(N20), .B(edge_cnt[2]), .Y(n19) );
  CLKXOR2X2M U78 ( .A(N21), .B(edge_cnt[3]), .Y(n18) );
endmodule


module edge_bit_coounter_test_1 ( CLK, RST, enable, parr_en, prescale, 
        edge_cnt, bit_cnt, High, test_si, test_so, test_se );
  input [5:0] prescale;
  output [4:0] edge_cnt;
  output [3:0] bit_cnt;
  input CLK, RST, enable, parr_en, test_si, test_se;
  output High, test_so;
  wire   N5, N6, N7, N8, N9, N10, N11, N24, N25, N26, N27, N41, N42, N43, N44,
         N45, n11, n12, n13, n17, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n42, n43, n44, n45, n46, n47, \add_41/carry[4] ,
         \add_41/carry[3] , \add_41/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n14, n15, n16, n18, n32, n48, n49, n50, n51, n52, n53;
  wire   [3:0] frame_size;
  assign test_so = frame_size[3];

  SDFFRQX2M \frame_size_reg[1]  ( .D(n42), .SI(frame_size[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(frame_size[1]) );
  SDFFRQX2M \frame_size_reg[3]  ( .D(n51), .SI(n53), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(frame_size[3]) );
  SDFFRQX2M \bit_cnt_reg[3]  ( .D(n44), .SI(bit_cnt[2]), .SE(test_se), .CK(CLK), .RN(RST), .Q(bit_cnt[3]) );
  SDFFRQX2M \bit_cnt_reg[2]  ( .D(n45), .SI(n49), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(bit_cnt[2]) );
  SDFFRQX2M \bit_cnt_reg[1]  ( .D(n46), .SI(n48), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(bit_cnt[1]) );
  SDFFRQX2M \frame_size_reg[0]  ( .D(n43), .SI(edge_cnt[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(frame_size[0]) );
  SDFFRQX2M \bit_cnt_reg[0]  ( .D(n47), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(bit_cnt[0]) );
  SDFFRQX2M \edge_cnt_reg[0]  ( .D(N41), .SI(n52), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[0]) );
  SDFFRQX2M \edge_cnt_reg[4]  ( .D(N45), .SI(edge_cnt[3]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[4]) );
  SDFFRQX2M \edge_cnt_reg[1]  ( .D(N42), .SI(N24), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[1]) );
  SDFFRQX2M \edge_cnt_reg[3]  ( .D(N44), .SI(edge_cnt[2]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[3]) );
  SDFFRQX2M \edge_cnt_reg[2]  ( .D(N43), .SI(edge_cnt[1]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(edge_cnt[2]) );
  INVX2M U3 ( .A(n19), .Y(n32) );
  OAI32X1M U4 ( .A0(n50), .A1(n11), .A2(n12), .B0(n13), .B1(n52), .Y(n44) );
  NAND2BX1M U5 ( .AN(High), .B(enable), .Y(n19) );
  INVX2M U6 ( .A(n11), .Y(n18) );
  AOI21X2M U7 ( .A0(n12), .A1(n18), .B0(n32), .Y(n13) );
  NOR2BX2M U8 ( .AN(N25), .B(n19), .Y(N42) );
  NOR2BX2M U9 ( .AN(N26), .B(n19), .Y(N43) );
  NOR2BX2M U10 ( .AN(N27), .B(n19), .Y(N44) );
  INVX2M U11 ( .A(n21), .Y(n51) );
  NAND4X1M U12 ( .A(enable), .B(High), .C(n20), .D(n51), .Y(n11) );
  OAI2BB1X2M U13 ( .A0N(n52), .A1N(frame_size[3]), .B0(n22), .Y(n20) );
  OAI32X1M U14 ( .A0(n11), .A1(bit_cnt[1]), .A2(n48), .B0(n17), .B1(n49), .Y(
        n46) );
  AOI21X2M U15 ( .A0(n18), .A1(n48), .B0(n32), .Y(n17) );
  OAI32X1M U16 ( .A0(n12), .A1(bit_cnt[2]), .A2(n11), .B0(n13), .B1(n50), .Y(
        n45) );
  OAI22X1M U17 ( .A0(n48), .A1(n19), .B0(bit_cnt[0]), .B1(n11), .Y(n47) );
  OAI2BB2X1M U18 ( .B0(n23), .B1(n24), .A0N(N24), .A1N(n32), .Y(N41) );
  OAI211X2M U19 ( .A0(frame_size[0]), .A1(n48), .B0(n22), .C0(n26), .Y(n23) );
  NAND3XLM U20 ( .A(enable), .B(High), .C(n25), .Y(n24) );
  OR2X2M U21 ( .A(prescale[1]), .B(prescale[0]), .Y(n2) );
  NOR2X2M U22 ( .A(n1), .B(n19), .Y(N45) );
  XNOR2X2M U23 ( .A(\add_41/carry[4] ), .B(edge_cnt[4]), .Y(n1) );
  OAI2B11X2M U24 ( .A1N(n27), .A0(n49), .B0(n28), .C0(n50), .Y(n22) );
  OAI21X2M U25 ( .A0(bit_cnt[1]), .A1(n27), .B0(n53), .Y(n28) );
  NAND2X2M U26 ( .A(frame_size[0]), .B(n48), .Y(n27) );
  INVX2M U27 ( .A(bit_cnt[0]), .Y(n48) );
  AOI22X1M U28 ( .A0(bit_cnt[1]), .A1(n53), .B0(frame_size[3]), .B1(n52), .Y(
        n25) );
  NOR2X2M U29 ( .A(n52), .B(frame_size[3]), .Y(n21) );
  OAI2BB2X1M U30 ( .B0(n52), .B1(n53), .A0N(n52), .A1N(parr_en), .Y(n42) );
  NAND2X2M U31 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .Y(n12) );
  NOR2X2M U32 ( .A(bit_cnt[2]), .B(n21), .Y(n26) );
  INVX2M U33 ( .A(bit_cnt[3]), .Y(n52) );
  INVX2M U34 ( .A(bit_cnt[1]), .Y(n49) );
  INVX2M U35 ( .A(bit_cnt[2]), .Y(n50) );
  ADDHX1M U36 ( .A(edge_cnt[2]), .B(\add_41/carry[2] ), .CO(\add_41/carry[3] ), 
        .S(N26) );
  ADDHX1M U37 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_41/carry[2] ), .S(
        N25) );
  INVX2M U50 ( .A(frame_size[1]), .Y(n53) );
  ADDHX1M U51 ( .A(edge_cnt[3]), .B(\add_41/carry[3] ), .CO(\add_41/carry[4] ), 
        .S(N27) );
  OAI2BB2X1M U52 ( .B0(parr_en), .B1(bit_cnt[3]), .A0N(bit_cnt[3]), .A1N(
        frame_size[0]), .Y(n43) );
  CLKINVX1M U53 ( .A(prescale[0]), .Y(N5) );
  OAI2BB1X1M U54 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n2), .Y(N6) );
  OR2X1M U55 ( .A(n2), .B(prescale[2]), .Y(n3) );
  OAI2BB1X1M U56 ( .A0N(n2), .A1N(prescale[2]), .B0(n3), .Y(N7) );
  OR2X1M U57 ( .A(n3), .B(prescale[3]), .Y(n4) );
  OAI2BB1X1M U58 ( .A0N(n3), .A1N(prescale[3]), .B0(n4), .Y(N8) );
  OR2X1M U59 ( .A(n4), .B(prescale[4]), .Y(n5) );
  OAI2BB1X1M U60 ( .A0N(n4), .A1N(prescale[4]), .B0(n5), .Y(N9) );
  NOR2X1M U61 ( .A(n5), .B(prescale[5]), .Y(N11) );
  AO21XLM U62 ( .A0(n5), .A1(prescale[5]), .B0(N11), .Y(N10) );
  CLKINVX1M U63 ( .A(edge_cnt[0]), .Y(N24) );
  NOR2BX1M U64 ( .AN(edge_cnt[0]), .B(N5), .Y(n6) );
  OAI2B2X1M U65 ( .A1N(N6), .A0(n6), .B0(edge_cnt[1]), .B1(n6), .Y(n9) );
  NOR2BX1M U66 ( .AN(N5), .B(edge_cnt[0]), .Y(n7) );
  OAI2B2X1M U67 ( .A1N(edge_cnt[1]), .A0(n7), .B0(N6), .B1(n7), .Y(n8) );
  NAND4BBX1M U68 ( .AN(N11), .BN(N10), .C(n9), .D(n8), .Y(n16) );
  CLKXOR2X2M U69 ( .A(N9), .B(edge_cnt[4]), .Y(n15) );
  CLKXOR2X2M U70 ( .A(N7), .B(edge_cnt[2]), .Y(n14) );
  CLKXOR2X2M U71 ( .A(N8), .B(edge_cnt[3]), .Y(n10) );
  NOR4X1M U72 ( .A(n16), .B(n15), .C(n14), .D(n10), .Y(High) );
endmodule


module deserializer_DATA_WIDTH8_test_1 ( CLK, RST, deser_en, sampled_bit, 
        P_DATA, test_si, test_so, test_se );
  output [7:0] P_DATA;
  input CLK, RST, deser_en, sampled_bit, test_si, test_se;
  output test_so;
  wire   n10, n12, n14, n16, n18, n20, n22, n24, n1, n2, n3, n4, n5, n6, n7,
         n8, n25;
  assign test_so = n3;

  SDFFRQX2M \P_DATA_reg[0]  ( .D(n10), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[0]) );
  SDFFRQX2M \P_DATA_reg[5]  ( .D(n20), .SI(n6), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[5]) );
  SDFFRQX2M \P_DATA_reg[1]  ( .D(n12), .SI(P_DATA[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[1]) );
  SDFFRQX2M \P_DATA_reg[4]  ( .D(n18), .SI(n7), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[4]) );
  SDFFRQX2M \P_DATA_reg[7]  ( .D(n24), .SI(n4), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[7]) );
  SDFFRQX2M \P_DATA_reg[3]  ( .D(n16), .SI(n8), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[3]) );
  SDFFRQX2M \P_DATA_reg[6]  ( .D(n22), .SI(n5), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[6]) );
  SDFFRQX2M \P_DATA_reg[2]  ( .D(n14), .SI(n25), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_DATA[2]) );
  INVX2M U2 ( .A(n1), .Y(n2) );
  OAI22X1M U3 ( .A0(n2), .A1(n8), .B0(n1), .B1(n25), .Y(n12) );
  OAI22X1M U4 ( .A0(n2), .A1(n7), .B0(n1), .B1(n8), .Y(n14) );
  OAI22X1M U5 ( .A0(n2), .A1(n6), .B0(n1), .B1(n7), .Y(n16) );
  OAI22X1M U6 ( .A0(n2), .A1(n5), .B0(n1), .B1(n6), .Y(n18) );
  OAI22X1M U7 ( .A0(n2), .A1(n4), .B0(n1), .B1(n5), .Y(n20) );
  OAI22X1M U8 ( .A0(n2), .A1(n3), .B0(n1), .B1(n4), .Y(n22) );
  OAI2BB2X1M U9 ( .B0(n1), .B1(n3), .A0N(sampled_bit), .A1N(n1), .Y(n24) );
  BUFX2M U10 ( .A(deser_en), .Y(n1) );
  OAI2BB2X1M U11 ( .B0(n25), .B1(n2), .A0N(P_DATA[0]), .A1N(n2), .Y(n10) );
  INVX2M U12 ( .A(P_DATA[2]), .Y(n8) );
  INVX2M U13 ( .A(P_DATA[6]), .Y(n4) );
  INVX2M U14 ( .A(P_DATA[7]), .Y(n3) );
  INVX2M U15 ( .A(P_DATA[3]), .Y(n7) );
  INVX2M U16 ( .A(P_DATA[1]), .Y(n25) );
  INVX2M U17 ( .A(P_DATA[4]), .Y(n6) );
  INVX2M U26 ( .A(P_DATA[5]), .Y(n5) );
endmodule


module Parity_Check_DATA_WIDTH8_test_1 ( CLK, RST, sampled_bit, par_chk_en, 
        PAR_TYP, done_flag, P_DATA, par_err, test_si, test_so, test_se );
  input [7:0] P_DATA;
  input CLK, RST, sampled_bit, par_chk_en, PAR_TYP, done_flag, test_si,
         test_se;
  output par_err, test_so;
  wire   n2, n4, n5, n6, n7, n8, n9, n10, n11;
  assign test_so = n2;

  SDFFRX2M par_err_reg ( .D(n10), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(par_err), .QN(n2) );
  OAI32X1M U5 ( .A0(n2), .A1(par_chk_en), .A2(done_flag), .B0(n4), .B1(n11), 
        .Y(n10) );
  INVX2M U6 ( .A(par_chk_en), .Y(n11) );
  XOR3XLM U7 ( .A(n5), .B(n6), .C(n7), .Y(n4) );
  XNOR2X2M U8 ( .A(sampled_bit), .B(PAR_TYP), .Y(n7) );
  XOR3XLM U9 ( .A(P_DATA[5]), .B(P_DATA[4]), .C(n8), .Y(n6) );
  XNOR2X2M U10 ( .A(P_DATA[7]), .B(P_DATA[6]), .Y(n8) );
  XOR3XLM U11 ( .A(P_DATA[1]), .B(P_DATA[0]), .C(n9), .Y(n5) );
  XNOR2X2M U12 ( .A(P_DATA[3]), .B(P_DATA[2]), .Y(n9) );
endmodule


module data_sampling_test_1 ( CLK, RST, RX_IN, dat_samp_en, edge_cnt, prescale, 
        half_edge_cnt, sampled_bit, test_si, test_so, test_se );
  input [4:0] edge_cnt;
  input [5:0] prescale;
  output [4:0] half_edge_cnt;
  input CLK, RST, RX_IN, dat_samp_en, test_si, test_se;
  output sampled_bit, test_so;
  wire   N8, N9, N10, N11, N13, N14, N16, N17, N19, N20, N28, n12, n13, n15,
         n19, n21, n23, \sub_23/carry[4] , \sub_23/carry[3] , \r65/carry[4] ,
         \r65/carry[3] , n1, n2, n8, n9, n10, n11, n14, n16, n17, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38;
  wire   [2:0] samples;
  assign test_so = samples[2];
  assign N14 = prescale[1];

  SDFFRQX2M \samples_reg[2]  ( .D(n19), .SI(n38), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(samples[2]) );
  SDFFRQX2M \samples_reg[1]  ( .D(n21), .SI(n37), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(samples[1]) );
  SDFFRQX2M \samples_reg[0]  ( .D(n23), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(samples[0]) );
  NOR2X2M U3 ( .A(prescale[5]), .B(\sub_23/carry[4] ), .Y(n1) );
  INVX2M U4 ( .A(N16), .Y(n25) );
  INVX2M U5 ( .A(N17), .Y(n26) );
  OAI22X1M U6 ( .A0(n36), .A1(n38), .B0(n37), .B1(n15), .Y(n21) );
  OAI2BB2X1M U7 ( .B0(n36), .B1(n37), .A0N(RX_IN), .A1N(n36), .Y(n23) );
  INVX2M U8 ( .A(N10), .Y(n35) );
  INVX2M U9 ( .A(N9), .Y(n34) );
  INVX2M U10 ( .A(n15), .Y(n36) );
  INVX2M U11 ( .A(edge_cnt[3]), .Y(n24) );
  INVX2M U12 ( .A(edge_cnt[2]), .Y(n17) );
  NAND4X2M U13 ( .A(dat_samp_en), .B(N28), .C(n12), .D(n13), .Y(sampled_bit)
         );
  NAND2X2M U14 ( .A(samples[1]), .B(samples[0]), .Y(n12) );
  OAI21X2M U15 ( .A0(samples[0]), .A1(samples[1]), .B0(samples[2]), .Y(n13) );
  OA21X2M U16 ( .A0(n9), .A1(edge_cnt[1]), .B0(prescale[2]), .Y(n8) );
  XNOR2X2M U20 ( .A(prescale[5]), .B(\r65/carry[4] ), .Y(n2) );
  INVX2M U21 ( .A(edge_cnt[4]), .Y(n33) );
  INVX2M U22 ( .A(prescale[2]), .Y(N8) );
  NAND3X2M U23 ( .A(N13), .B(dat_samp_en), .C(N20), .Y(n15) );
  OAI2BB2X1M U24 ( .B0(n38), .B1(n15), .A0N(n15), .A1N(samples[2]), .Y(n19) );
  INVX2M U25 ( .A(samples[0]), .Y(n37) );
  INVX2M U26 ( .A(samples[1]), .Y(n38) );
  BUFX2M U27 ( .A(prescale[5]), .Y(half_edge_cnt[4]) );
  BUFX2M U28 ( .A(prescale[4]), .Y(half_edge_cnt[3]) );
  BUFX2M U29 ( .A(prescale[3]), .Y(half_edge_cnt[2]) );
  BUFX2M U30 ( .A(prescale[2]), .Y(half_edge_cnt[1]) );
  BUFX2M U31 ( .A(N14), .Y(half_edge_cnt[0]) );
  XNOR2X1M U32 ( .A(\sub_23/carry[4] ), .B(prescale[5]), .Y(N11) );
  OR2X1M U33 ( .A(prescale[4]), .B(\sub_23/carry[3] ), .Y(\sub_23/carry[4] )
         );
  XNOR2X1M U34 ( .A(\sub_23/carry[3] ), .B(prescale[4]), .Y(N10) );
  OR2X1M U35 ( .A(prescale[3]), .B(prescale[2]), .Y(\sub_23/carry[3] ) );
  XNOR2X1M U36 ( .A(prescale[2]), .B(prescale[3]), .Y(N9) );
  AND2X1M U37 ( .A(\r65/carry[4] ), .B(prescale[5]), .Y(N19) );
  AND2X1M U38 ( .A(\r65/carry[3] ), .B(prescale[4]), .Y(\r65/carry[4] ) );
  CLKXOR2X2M U39 ( .A(prescale[4]), .B(\r65/carry[3] ), .Y(N17) );
  AND2X1M U40 ( .A(prescale[2]), .B(prescale[3]), .Y(\r65/carry[3] ) );
  CLKXOR2X2M U41 ( .A(prescale[3]), .B(prescale[2]), .Y(N16) );
  NAND2BX1M U42 ( .AN(edge_cnt[0]), .B(N14), .Y(n9) );
  AOI221XLM U43 ( .A0(edge_cnt[2]), .A1(n25), .B0(edge_cnt[1]), .B1(n9), .C0(
        n8), .Y(n10) );
  AOI221XLM U44 ( .A0(N17), .A1(n24), .B0(N16), .B1(n17), .C0(n10), .Y(n11) );
  AOI221XLM U45 ( .A0(edge_cnt[4]), .A1(n2), .B0(edge_cnt[3]), .B1(n26), .C0(
        n11), .Y(n14) );
  NOR2X1M U46 ( .A(N19), .B(n14), .Y(n16) );
  OAI21X1M U47 ( .A0(edge_cnt[4]), .A1(n2), .B0(n16), .Y(N20) );
  CLKINVX1M U48 ( .A(N20), .Y(N28) );
  NAND2BX1M U49 ( .AN(N14), .B(edge_cnt[0]), .Y(n28) );
  AOI2BB1X1M U50 ( .A0N(n28), .A1N(N8), .B0(edge_cnt[1]), .Y(n27) );
  AOI221XLM U51 ( .A0(N9), .A1(n17), .B0(N8), .B1(n28), .C0(n27), .Y(n29) );
  AOI221XLM U52 ( .A0(edge_cnt[3]), .A1(n35), .B0(edge_cnt[2]), .B1(n34), .C0(
        n29), .Y(n30) );
  AOI221XLM U53 ( .A0(N11), .A1(n33), .B0(N10), .B1(n24), .C0(n30), .Y(n31) );
  AOI2B1X1M U54 ( .A1N(N11), .A0(edge_cnt[4]), .B0(n31), .Y(n32) );
  NOR2X1M U55 ( .A(n1), .B(n32), .Y(N13) );
endmodule


module Stop_check_test_1 ( CLK, RST, stp_chk_en, sampled_bit, done_flag, 
        stp_err, test_si, test_se );
  input CLK, RST, stp_chk_en, sampled_bit, done_flag, test_si, test_se;
  output stp_err;
  wire   n2, n4, n5;

  SDFFRX2M stp_err_reg ( .D(n4), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(stp_err), .QN(n2) );
  OAI32X1M U5 ( .A0(n2), .A1(stp_chk_en), .A2(done_flag), .B0(sampled_bit), 
        .B1(n5), .Y(n4) );
  INVX2M U6 ( .A(stp_chk_en), .Y(n5) );
endmodule


module UART_RX_TOP_DATA_WIDTH8_test_1 ( CLK, RST, PAR_TYP, PAR_EN, Prescale, 
        RX_IN, P_DATA, Data_valid, Parity_Error, Stop_Error, test_si2, 
        test_si1, test_so1, test_se );
  input [5:0] Prescale;
  output [7:0] P_DATA;
  input CLK, RST, PAR_TYP, PAR_EN, RX_IN, test_si2, test_si1, test_se;
  output Data_valid, Parity_Error, Stop_Error, test_so1;
  wire   strt_chk_en, sampled_bit, strt_glitch, stp_chk_en, stp_done,
         par_chk_en, par_done, deser_en, dat_samp_en, enable, High, n1, n2, n4,
         n5, n6, n7, n11, n12;
  wire   [4:0] edge_cnt;
  wire   [4:0] half_edge_cnt;
  wire   [3:0] bit_cnt;

  strt_check DUT_start ( .strt_chk_en(strt_chk_en), .sampled_bit(sampled_bit), 
        .strt_glitch(strt_glitch) );
  Stop_check_test_1 DUT_stop ( .CLK(CLK), .RST(n1), .stp_chk_en(stp_chk_en), 
        .sampled_bit(sampled_bit), .done_flag(stp_done), .stp_err(Stop_Error), 
        .test_si(test_si2), .test_se(test_se) );
  Parity_Check_DATA_WIDTH8_test_1 DUT_parity ( .CLK(CLK), .RST(n1), 
        .sampled_bit(sampled_bit), .par_chk_en(par_chk_en), .PAR_TYP(PAR_TYP), 
        .done_flag(par_done), .P_DATA(P_DATA), .par_err(Parity_Error), 
        .test_si(n5), .test_so(n4), .test_se(test_se) );
  deserializer_DATA_WIDTH8_test_1 DUT_deserializer ( .CLK(CLK), .RST(n1), 
        .deser_en(deser_en), .sampled_bit(sampled_bit), .P_DATA(P_DATA), 
        .test_si(n6), .test_so(n5), .test_se(test_se) );
  data_sampling_test_1 DUT_sampling ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), 
        .dat_samp_en(dat_samp_en), .edge_cnt(edge_cnt), .prescale(Prescale), 
        .half_edge_cnt(half_edge_cnt), .sampled_bit(sampled_bit), .test_si(n4), 
        .test_so(test_so1), .test_se(test_se) );
  edge_bit_coounter_test_1 DUT_counter ( .CLK(CLK), .RST(n1), .enable(enable), 
        .parr_en(PAR_EN), .prescale(Prescale), .edge_cnt(edge_cnt), .bit_cnt(
        bit_cnt), .High(High), .test_si(n7), .test_so(n6), .test_se(test_se)
         );
  FSM_test_1 DUT_FSM ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), .PAR_EN(PAR_EN), 
        .edge_cnt(edge_cnt), .bit_cnt(bit_cnt), .par_err(Parity_Error), 
        .strt_glitch(strt_glitch), .stp_err(n12), .max_edge(High), 
        .half_edge_cnt(half_edge_cnt), .prescale(Prescale), .counter_enable(
        enable), .dat_samp_en(dat_samp_en), .deser_en(deser_en), .par_chk_en(
        par_chk_en), .strt_chk_en(strt_chk_en), .stp_chk_en(stp_chk_en), 
        .data_valid(Data_valid), .stp_done_flag(stp_done), .par_done_flag(
        par_done), .test_si(test_si1), .test_so(n7), .test_se(test_se) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  INVXLM U3 ( .A(Stop_Error), .Y(n11) );
  INVXLM U4 ( .A(n11), .Y(n12) );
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


module serializer_DATA_WIDTH8_test_1 ( CLK, RST, EN, P_Data, Serial_Data, Done, 
        test_si, test_so, test_se );
  input [7:0] P_Data;
  input CLK, RST, EN, test_si, test_se;
  output Serial_Data, Done, test_so;
  wire   start_flag, N12, N13, N14, N25, n18, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38,
         n39, n13, n14, n15, n16, n17, n42, n43;
  wire   [2:0] serial_counter;
  wire   [7:0] Parallel_Data;
  assign test_so = start_flag;
  assign Done = N25;

  SDFFRQX2M \Parallel_Data_reg[6]  ( .D(n33), .SI(Parallel_Data[5]), .SE(n43), 
        .CK(CLK), .RN(RST), .Q(Parallel_Data[6]) );
  SDFFRQX2M \Parallel_Data_reg[5]  ( .D(n34), .SI(Parallel_Data[4]), .SE(n43), 
        .CK(CLK), .RN(RST), .Q(Parallel_Data[5]) );
  SDFFRQX2M \Parallel_Data_reg[4]  ( .D(n35), .SI(Parallel_Data[3]), .SE(n43), 
        .CK(CLK), .RN(RST), .Q(Parallel_Data[4]) );
  SDFFRQX2M \Parallel_Data_reg[3]  ( .D(n36), .SI(Parallel_Data[2]), .SE(n43), 
        .CK(CLK), .RN(RST), .Q(Parallel_Data[3]) );
  SDFFRQX2M \Parallel_Data_reg[2]  ( .D(n37), .SI(Parallel_Data[1]), .SE(n43), 
        .CK(CLK), .RN(RST), .Q(Parallel_Data[2]) );
  SDFFRQX2M \Parallel_Data_reg[1]  ( .D(n38), .SI(Parallel_Data[0]), .SE(n43), 
        .CK(CLK), .RN(RST), .Q(Parallel_Data[1]) );
  SDFFRQX2M \Parallel_Data_reg[0]  ( .D(n39), .SI(test_si), .SE(n43), .CK(CLK), 
        .RN(RST), .Q(Parallel_Data[0]) );
  SDFFRQX2M Serial_Data_reg ( .D(n32), .SI(Parallel_Data[6]), .SE(n43), .CK(
        CLK), .RN(RST), .Q(Serial_Data) );
  SDFFRQX2M start_flag_reg ( .D(EN), .SI(n16), .SE(n43), .CK(CLK), .RN(RST), 
        .Q(start_flag) );
  SDFFRQX2M \serial_counter_reg[2]  ( .D(N14), .SI(n17), .SE(n43), .CK(CLK), 
        .RN(RST), .Q(serial_counter[2]) );
  SDFFRQX2M \serial_counter_reg[1]  ( .D(N13), .SI(serial_counter[0]), .SE(n43), .CK(CLK), .RN(RST), .Q(serial_counter[1]) );
  SDFFRQX2M \serial_counter_reg[0]  ( .D(N12), .SI(Serial_Data), .SE(n43), 
        .CK(CLK), .RN(RST), .Q(serial_counter[0]) );
  OAI31X1M U12 ( .A0(n31), .A1(start_flag), .A2(serial_counter[2]), .B0(n14), 
        .Y(n30) );
  INVX2M U16 ( .A(n30), .Y(n13) );
  NOR2X2M U17 ( .A(EN), .B(n13), .Y(n18) );
  NOR3X2M U18 ( .A(n16), .B(n15), .C(n17), .Y(N25) );
  INVX2M U19 ( .A(EN), .Y(n14) );
  NAND2X2M U20 ( .A(n15), .B(n17), .Y(n31) );
  NOR2X2M U21 ( .A(n30), .B(serial_counter[0]), .Y(N12) );
  OAI21X2M U22 ( .A0(n27), .A1(n16), .B0(n28), .Y(N14) );
  NAND4X2M U23 ( .A(serial_counter[1]), .B(serial_counter[0]), .C(n13), .D(n16), .Y(n28) );
  AOI21X2M U24 ( .A0(n13), .A1(n17), .B0(N12), .Y(n27) );
  INVX2M U25 ( .A(serial_counter[1]), .Y(n17) );
  INVX2M U26 ( .A(serial_counter[0]), .Y(n15) );
  OAI2BB1X2M U27 ( .A0N(Serial_Data), .A1N(n18), .B0(n19), .Y(n32) );
  AOI22X1M U28 ( .A0(Parallel_Data[0]), .A1(n13), .B0(P_Data[0]), .B1(EN), .Y(
        n19) );
  OAI2BB1X2M U29 ( .A0N(n18), .A1N(Parallel_Data[0]), .B0(n26), .Y(n39) );
  AOI22X1M U30 ( .A0(Parallel_Data[1]), .A1(n13), .B0(P_Data[1]), .B1(EN), .Y(
        n26) );
  OAI2BB1X2M U31 ( .A0N(n18), .A1N(Parallel_Data[1]), .B0(n25), .Y(n38) );
  AOI22X1M U32 ( .A0(Parallel_Data[2]), .A1(n13), .B0(P_Data[2]), .B1(EN), .Y(
        n25) );
  OAI2BB1X2M U33 ( .A0N(n18), .A1N(Parallel_Data[2]), .B0(n24), .Y(n37) );
  AOI22X1M U34 ( .A0(Parallel_Data[3]), .A1(n13), .B0(P_Data[3]), .B1(EN), .Y(
        n24) );
  OAI2BB1X2M U35 ( .A0N(n18), .A1N(Parallel_Data[3]), .B0(n23), .Y(n36) );
  AOI22X1M U36 ( .A0(Parallel_Data[4]), .A1(n13), .B0(P_Data[4]), .B1(EN), .Y(
        n23) );
  OAI2BB1X2M U37 ( .A0N(n18), .A1N(Parallel_Data[4]), .B0(n22), .Y(n35) );
  AOI22X1M U38 ( .A0(Parallel_Data[5]), .A1(n13), .B0(P_Data[5]), .B1(EN), .Y(
        n22) );
  OAI2BB1X2M U39 ( .A0N(n18), .A1N(Parallel_Data[5]), .B0(n21), .Y(n34) );
  AOI22X1M U40 ( .A0(Parallel_Data[6]), .A1(n13), .B0(P_Data[6]), .B1(EN), .Y(
        n21) );
  OAI2BB1X2M U41 ( .A0N(n18), .A1N(Parallel_Data[6]), .B0(n20), .Y(n33) );
  NAND2X2M U42 ( .A(P_Data[7]), .B(EN), .Y(n20) );
  NOR2X2M U43 ( .A(n29), .B(n30), .Y(N13) );
  XNOR2X2M U44 ( .A(serial_counter[0]), .B(serial_counter[1]), .Y(n29) );
  INVX2M U45 ( .A(serial_counter[2]), .Y(n16) );
  INVXLM U46 ( .A(test_se), .Y(n42) );
  INVXLM U47 ( .A(n42), .Y(n43) );
endmodule


module parity_calc_DATA_WIDTH8_test_1 ( CLK, RST, EN, Parallel_Data, PAR_TYP, 
        Par_bit, test_si, test_se );
  input [7:0] Parallel_Data;
  input CLK, RST, EN, PAR_TYP, test_si, test_se;
  output Par_bit;
  wire   n1, n3, n4, n5, n6, n8, n2;

  SDFFRQX2M Par_bit_reg ( .D(n8), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(Par_bit) );
  XNOR2X2M U2 ( .A(Parallel_Data[3]), .B(Parallel_Data[2]), .Y(n5) );
  XOR3XLM U3 ( .A(Parallel_Data[5]), .B(Parallel_Data[4]), .C(n6), .Y(n3) );
  CLKXOR2X2M U4 ( .A(Parallel_Data[7]), .B(Parallel_Data[6]), .Y(n6) );
  OAI2BB2X1M U5 ( .B0(n1), .B1(n2), .A0N(Par_bit), .A1N(n2), .Y(n8) );
  INVX2M U6 ( .A(EN), .Y(n2) );
  XOR3XLM U7 ( .A(n3), .B(PAR_TYP), .C(n4), .Y(n1) );
  XOR3XLM U8 ( .A(Parallel_Data[1]), .B(Parallel_Data[0]), .C(n5), .Y(n4) );
endmodule


module TX_FSM_test_1 ( RST, CLK, PAR_EN, Data_valid, SER_DONE, SER_EN, busy, 
        sel_mux, test_si, test_so, test_se );
  output [1:0] sel_mux;
  input RST, CLK, PAR_EN, Data_valid, SER_DONE, test_si, test_se;
  output SER_EN, busy, test_so;
  wire   n8, n9, n4, n5, n6, n7;
  wire   [2:0] current_state;
  wire   [2:0] next_state;
  assign test_so = current_state[2];

  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(n4), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(n7), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(current_state[2]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(test_si), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(current_state[0]) );
  INVX2M U6 ( .A(sel_mux[1]), .Y(n6) );
  NOR2X2M U7 ( .A(sel_mux[0]), .B(current_state[1]), .Y(SER_EN) );
  NAND2BX2M U8 ( .AN(current_state[2]), .B(current_state[0]), .Y(sel_mux[0])
         );
  NOR2X2M U9 ( .A(n7), .B(current_state[2]), .Y(sel_mux[1]) );
  OAI211X2M U10 ( .A0(SER_DONE), .A1(sel_mux[0]), .B0(n9), .C0(n5), .Y(
        next_state[0]) );
  INVX2M U11 ( .A(SER_EN), .Y(n5) );
  NAND3BX2M U12 ( .AN(current_state[2]), .B(n7), .C(Data_valid), .Y(n9) );
  OAI21X2M U13 ( .A0(current_state[0]), .A1(n7), .B0(sel_mux[0]), .Y(busy) );
  OAI21X2M U14 ( .A0(current_state[2]), .A1(n4), .B0(n6), .Y(next_state[1]) );
  NOR2X2M U15 ( .A(n8), .B(n6), .Y(next_state[2]) );
  AOI2B1X1M U16 ( .A1N(PAR_EN), .A0(SER_DONE), .B0(n4), .Y(n8) );
  INVX2M U17 ( .A(current_state[1]), .Y(n7) );
  INVX2M U18 ( .A(current_state[0]), .Y(n4) );
endmodule


module UART_TX_TOP_DATA_WIDTH8_test_1 ( P_Data, DATA_VALID, PAR_EN, PAR_TYP, 
        CLK, RST, TX_OUT, busy, test_si, test_so, test_se );
  input [7:0] P_Data;
  input DATA_VALID, PAR_EN, PAR_TYP, CLK, RST, test_si, test_se;
  output TX_OUT, busy, test_so;
  wire   SER_EN, SER_DATA, SER_DONE, PAR_BIT, n2;
  wire   [1:0] mux_sel;

  serializer_DATA_WIDTH8_test_1 DUT1 ( .CLK(CLK), .RST(RST), .EN(SER_EN), 
        .P_Data(P_Data), .Serial_Data(SER_DATA), .Done(SER_DONE), .test_si(
        test_si), .test_so(n2), .test_se(test_se) );
  parity_calc_DATA_WIDTH8_test_1 DUT2 ( .CLK(CLK), .RST(RST), .EN(SER_EN), 
        .Parallel_Data(P_Data), .PAR_TYP(PAR_TYP), .Par_bit(PAR_BIT), 
        .test_si(n2), .test_se(test_se) );
  TX_FSM_test_1 DUT3 ( .RST(RST), .CLK(CLK), .PAR_EN(PAR_EN), .Data_valid(
        DATA_VALID), .SER_DONE(SER_DONE), .SER_EN(SER_EN), .busy(busy), 
        .sel_mux(mux_sel), .test_si(PAR_BIT), .test_so(test_so), .test_se(
        test_se) );
  Output_Mux DUT4 ( .sel(mux_sel), .Ser_Data(SER_DATA), .Par_bit(PAR_BIT), 
        .TX_OUT(TX_OUT) );
endmodule


module UART_TOP_DATA_WIDTH8_test_1 ( TX_CLK, RX_CLK, RST, PAR_TYP, PAR_EN, 
        Prescale, TX_IN_P, TX_IN_V, RX_IN_S, TX_OUT_S, TX_OUT_V, RX_OUT_P, 
        RX_OUT_V, Parity_Error, Stop_Error, test_si2, test_si1, test_so1, 
        test_se );
  input [5:0] Prescale;
  input [7:0] TX_IN_P;
  output [7:0] RX_OUT_P;
  input TX_CLK, RX_CLK, RST, PAR_TYP, PAR_EN, TX_IN_V, RX_IN_S, test_si2,
         test_si1, test_se;
  output TX_OUT_S, TX_OUT_V, RX_OUT_V, Parity_Error, Stop_Error, test_so1;
  wire   n1, n2, n4;

  UART_TX_TOP_DATA_WIDTH8_test_1 DUT_TX ( .P_Data(TX_IN_P), .DATA_VALID(
        TX_IN_V), .PAR_EN(PAR_EN), .PAR_TYP(PAR_TYP), .CLK(TX_CLK), .RST(n1), 
        .TX_OUT(TX_OUT_S), .busy(TX_OUT_V), .test_si(n4), .test_so(test_so1), 
        .test_se(test_se) );
  UART_RX_TOP_DATA_WIDTH8_test_1 DUT_RX ( .CLK(RX_CLK), .RST(n1), .PAR_TYP(
        PAR_TYP), .PAR_EN(PAR_EN), .Prescale(Prescale), .RX_IN(RX_IN_S), 
        .P_DATA(RX_OUT_P), .Data_valid(RX_OUT_V), .Parity_Error(Parity_Error), 
        .Stop_Error(Stop_Error), .test_si2(test_si2), .test_si1(test_si1), 
        .test_so1(n4), .test_se(test_se) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module RST_SYNC_NUM_STAGES2_test_1 ( RST, CLK, SYNC_RST, test_si, test_so, 
        test_se );
  input RST, CLK, test_si, test_se;
  output SYNC_RST, test_so;
  wire   \SYNC[1] ;
  assign test_so = \SYNC[1] ;

  SDFFRQX2M \SYNC_reg[1]  ( .D(1'b1), .SI(SYNC_RST), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(\SYNC[1] ) );
  SDFFRQX1M \SYNC_reg[0]  ( .D(\SYNC[1] ), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
endmodule


module PULSE_GEN_test_1 ( CLK, RST, LVL_SIG, PULSE_SIG, test_si, test_so, 
        test_se );
  input CLK, RST, LVL_SIG, test_si, test_se;
  output PULSE_SIG, test_so;
  wire   pulse_reg, in_reg;
  assign test_so = pulse_reg;

  SDFFRQX2M in_reg_reg ( .D(LVL_SIG), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(in_reg) );
  SDFFRQX2M pulse_reg_reg ( .D(in_reg), .SI(in_reg), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(pulse_reg) );
  NOR2BX2M U5 ( .AN(in_reg), .B(pulse_reg), .Y(PULSE_SIG) );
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
  ADDFX2M U2_6 ( .A(A[6]), .B(n3), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  ADDFX2M U2_7 ( .A(A[7]), .B(n2), .CI(carry[7]), .CO(carry[8]), .S(DIFF[7])
         );
  INVXLM U1 ( .A(B[2]), .Y(n7) );
  INVXLM U2 ( .A(B[5]), .Y(n4) );
  INVXLM U3 ( .A(B[1]), .Y(n8) );
  NAND2X2M U4 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U5 ( .A(A[0]), .Y(n1) );
  XNOR2X2M U6 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVXLM U7 ( .A(B[4]), .Y(n5) );
  INVXLM U8 ( .A(B[3]), .Y(n6) );
  INVXLM U9 ( .A(B[6]), .Y(n3) );
  INVXLM U10 ( .A(B[7]), .Y(n2) );
  INVXLM U11 ( .A(B[0]), .Y(n9) );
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
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(carry[1]), .CO(carry[2]), .S(SUM[1])
         );
  ADDFX2M U1_7 ( .A(A[7]), .B(B[7]), .CI(carry[7]), .CO(SUM[8]), .S(SUM[7]) );
  ADDFX1M U1_0 ( .A(A[0]), .B(B[0]), .CI(1'b0), .CO(carry[1]), .S(SUM[0]) );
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
  INVX2M U7 ( .A(n9), .Y(SUM[6]) );
  INVX2M U8 ( .A(A[6]), .Y(n9) );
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
        \A1[2] , \A1[1] , \A1[0] }), .B({n10, n16, n15, n13, n14, n11, n12, 
        1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0}), .CI(1'b0), .SUM(
        PRODUCT[15:2]) );
  ADDFX2M S2_6_5 ( .A(\ab[6][5] ), .B(\CARRYB[5][5] ), .CI(\SUMB[5][6] ), .CO(
        \CARRYB[6][5] ), .S(\SUMB[6][5] ) );
  ADDFX2M S4_5 ( .A(\ab[7][5] ), .B(\CARRYB[6][5] ), .CI(\SUMB[6][6] ), .CO(
        \CARRYB[7][5] ), .S(\SUMB[7][5] ) );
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
  ADDFX2M S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .CI(\SUMB[3][4] ), .CO(
        \CARRYB[4][3] ), .S(\SUMB[4][3] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .CI(\SUMB[2][5] ), .CO(
        \CARRYB[3][4] ), .S(\SUMB[3][4] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n6), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n5), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_6_4 ( .A(\ab[6][4] ), .B(\CARRYB[5][4] ), .CI(\SUMB[5][5] ), .CO(
        \CARRYB[6][4] ), .S(\SUMB[6][4] ) );
  ADDFX2M S2_5_5 ( .A(\ab[5][5] ), .B(\CARRYB[4][5] ), .CI(\SUMB[4][6] ), .CO(
        \CARRYB[5][5] ), .S(\SUMB[5][5] ) );
  ADDFX2M S2_6_3 ( .A(\ab[6][3] ), .B(\CARRYB[5][3] ), .CI(\SUMB[5][4] ), .CO(
        \CARRYB[6][3] ), .S(\SUMB[6][3] ) );
  ADDFX2M S2_5_4 ( .A(\ab[5][4] ), .B(\CARRYB[4][4] ), .CI(\SUMB[4][5] ), .CO(
        \CARRYB[5][4] ), .S(\SUMB[5][4] ) );
  ADDFX2M S2_4_5 ( .A(\ab[4][5] ), .B(\CARRYB[3][5] ), .CI(\SUMB[3][6] ), .CO(
        \CARRYB[4][5] ), .S(\SUMB[4][5] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n3), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n4), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  ADDFX2M S2_2_5 ( .A(\ab[2][5] ), .B(n9), .CI(\SUMB[1][6] ), .CO(
        \CARRYB[2][5] ), .S(\SUMB[2][5] ) );
  ADDFX2M S4_4 ( .A(\ab[7][4] ), .B(\CARRYB[6][4] ), .CI(\SUMB[6][5] ), .CO(
        \CARRYB[7][4] ), .S(\SUMB[7][4] ) );
  ADDFX2M S4_3 ( .A(\ab[7][3] ), .B(\CARRYB[6][3] ), .CI(\SUMB[6][4] ), .CO(
        \CARRYB[7][3] ), .S(\SUMB[7][3] ) );
  ADDFX2M S4_2 ( .A(\ab[7][2] ), .B(\CARRYB[6][2] ), .CI(\SUMB[6][3] ), .CO(
        \CARRYB[7][2] ), .S(\SUMB[7][2] ) );
  ADDFX2M S4_1 ( .A(\ab[7][1] ), .B(\CARRYB[6][1] ), .CI(\SUMB[6][2] ), .CO(
        \CARRYB[7][1] ), .S(\SUMB[7][1] ) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(\A1[3] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(\A1[2] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(\A1[1] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n7), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(\A1[0] ) );
  ADDFX2M S3_6_6 ( .A(\ab[6][6] ), .B(\CARRYB[5][6] ), .CI(\ab[5][7] ), .CO(
        \CARRYB[6][6] ), .S(\SUMB[6][6] ) );
  ADDFX2M S3_5_6 ( .A(\ab[5][6] ), .B(\CARRYB[4][6] ), .CI(\ab[4][7] ), .CO(
        \CARRYB[5][6] ), .S(\SUMB[5][6] ) );
  ADDFX2M S5_6 ( .A(\ab[7][6] ), .B(\CARRYB[6][6] ), .CI(\ab[6][7] ), .CO(
        \CARRYB[7][6] ), .S(\SUMB[7][6] ) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(\A1[4] ) );
  ADDFX2M S3_4_6 ( .A(\ab[4][6] ), .B(\CARRYB[3][6] ), .CI(\ab[3][7] ), .CO(
        \CARRYB[4][6] ), .S(\SUMB[4][6] ) );
  ADDFX2M S3_3_6 ( .A(\ab[3][6] ), .B(\CARRYB[2][6] ), .CI(\ab[2][7] ), .CO(
        \CARRYB[3][6] ), .S(\SUMB[3][6] ) );
  ADDFX2M S3_2_6 ( .A(\ab[2][6] ), .B(n8), .CI(\ab[1][7] ), .CO(\CARRYB[2][6] ), .S(\SUMB[2][6] ) );
  ADDFX2M S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .CI(\SUMB[6][1] ), .CO(
        \CARRYB[7][0] ), .S(\SUMB[7][0] ) );
  AND2X2M U2 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][7] ), .B(\ab[1][6] ), .Y(n8) );
  AND2X2M U8 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n9) );
  AND2X2M U9 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(n10) );
  CLKXOR2X2M U10 ( .A(\CARRYB[7][6] ), .B(\ab[7][7] ), .Y(\A1[12] ) );
  CLKXOR2X2M U11 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(\A1[8] ) );
  CLKXOR2X2M U12 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(\A1[9] ) );
  INVX2M U13 ( .A(\ab[0][7] ), .Y(n23) );
  INVX2M U14 ( .A(\ab[0][6] ), .Y(n22) );
  INVX2M U15 ( .A(\ab[0][4] ), .Y(n20) );
  INVX2M U16 ( .A(\ab[0][3] ), .Y(n19) );
  INVX2M U17 ( .A(\ab[0][5] ), .Y(n21) );
  AND2X2M U18 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(n11) );
  AND2X2M U19 ( .A(\CARRYB[7][0] ), .B(\SUMB[7][1] ), .Y(n12) );
  CLKXOR2X2M U20 ( .A(\CARRYB[7][1] ), .B(\SUMB[7][2] ), .Y(\A1[7] ) );
  CLKXOR2X2M U21 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(\A1[10] ) );
  CLKXOR2X2M U22 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(\A1[11] ) );
  INVX2M U23 ( .A(\ab[0][2] ), .Y(n18) );
  XNOR2X2M U24 ( .A(\ab[1][1] ), .B(n18), .Y(\SUMB[1][1] ) );
  AND2X2M U25 ( .A(\CARRYB[7][3] ), .B(\SUMB[7][4] ), .Y(n13) );
  AND2X2M U26 ( .A(\CARRYB[7][2] ), .B(\SUMB[7][3] ), .Y(n14) );
  AND2X2M U27 ( .A(\CARRYB[7][4] ), .B(\SUMB[7][5] ), .Y(n15) );
  AND2X2M U28 ( .A(\CARRYB[7][5] ), .B(\SUMB[7][6] ), .Y(n16) );
  XNOR2X2M U29 ( .A(\CARRYB[7][0] ), .B(n17), .Y(\A1[6] ) );
  INVX2M U30 ( .A(\SUMB[7][1] ), .Y(n17) );
  CLKXOR2X2M U31 ( .A(\ab[1][0] ), .B(\ab[0][1] ), .Y(PRODUCT[1]) );
  XNOR2X2M U32 ( .A(\ab[1][6] ), .B(n23), .Y(\SUMB[1][6] ) );
  XNOR2X2M U33 ( .A(\ab[1][5] ), .B(n22), .Y(\SUMB[1][5] ) );
  XNOR2X2M U34 ( .A(\ab[1][4] ), .B(n21), .Y(\SUMB[1][4] ) );
  XNOR2X2M U35 ( .A(\ab[1][3] ), .B(n20), .Y(\SUMB[1][3] ) );
  XNOR2X2M U36 ( .A(\ab[1][2] ), .B(n19), .Y(\SUMB[1][2] ) );
  INVX2M U37 ( .A(A[1]), .Y(n38) );
  INVX2M U38 ( .A(A[2]), .Y(n37) );
  INVX2M U39 ( .A(A[3]), .Y(n36) );
  INVX2M U40 ( .A(A[4]), .Y(n35) );
  INVX2M U41 ( .A(A[6]), .Y(n33) );
  INVX2M U42 ( .A(A[5]), .Y(n34) );
  INVXLM U43 ( .A(B[2]), .Y(n29) );
  INVXLM U44 ( .A(B[5]), .Y(n26) );
  INVX2M U45 ( .A(A[0]), .Y(n39) );
  INVXLM U46 ( .A(B[1]), .Y(n30) );
  INVXLM U47 ( .A(B[4]), .Y(n27) );
  INVXLM U48 ( .A(A[7]), .Y(n32) );
  INVXLM U49 ( .A(B[3]), .Y(n28) );
  INVXLM U50 ( .A(B[6]), .Y(n25) );
  INVXLM U51 ( .A(B[7]), .Y(n24) );
  INVXLM U52 ( .A(B[0]), .Y(n31) );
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
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] ,
         \u_div/SumTmp[1][6] , \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] ,
         \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] ,
         \u_div/SumTmp[2][5] , \u_div/SumTmp[3][0] , \u_div/SumTmp[3][1] ,
         \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] , \u_div/SumTmp[3][4] ,
         \u_div/SumTmp[4][0] , \u_div/SumTmp[4][1] , \u_div/SumTmp[4][2] ,
         \u_div/SumTmp[4][3] , \u_div/SumTmp[5][0] , \u_div/SumTmp[5][1] ,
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
         \u_div/PartRem[2][1] , \u_div/PartRem[2][2] , \u_div/PartRem[2][3] ,
         \u_div/PartRem[2][4] , \u_div/PartRem[2][5] , \u_div/PartRem[2][6] ,
         \u_div/PartRem[3][1] , \u_div/PartRem[4][1] , \u_div/PartRem[5][1] ,
         \u_div/PartRem[6][1] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64, n65, n66, n67,
         n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78, n79, n80, n81,
         n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92, n93, n94, n95,
         n96, n97, n98, n99, n100, n101, n102, n103, n104, n105, n106, n107,
         n108, n109, n110, n111, n112;
  wire   [7:0] \u_div/BInv ;

  ADDFHX8M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), 
        .S(\u_div/SumTmp[5][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(
        \u_div/BInv [7]), .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_4  ( .A(n68), .B(\u_div/BInv [4]), .CI(
        \u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_3_3  ( .A(n66), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(
        \u_div/BInv [2]), .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(
        \u_div/BInv [5]), .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), 
        .S(\u_div/SumTmp[1][5] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(
        \u_div/BInv [6]), .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), 
        .S(\u_div/SumTmp[1][6] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(
        \u_div/BInv [3]), .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] )
         );
  ADDFHX4M \u_div/u_fa_PartRem_0_5_2  ( .A(n62), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_4_3  ( .A(n59), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_3  ( .A(n64), .B(\u_div/BInv [3]), .CI(
        \u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(
        \u_div/BInv [4]), .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), 
        .S(\u_div/SumTmp[1][4] ) );
  ADDFHX2M \u_div/u_fa_PartRem_0_4_2  ( .A(n63), .B(\u_div/BInv [2]), .CI(
        \u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(
        \u_div/BInv [1]), .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), 
        .S(\u_div/SumTmp[4][1] ) );
  ADDFHX4M \u_div/u_fa_PartRem_0_2_5  ( .A(n65), .B(\u_div/BInv [5]), .CI(
        \u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_0  ( .A(a[0]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[0][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_0  ( .A(a[3]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[3][1] ), .S(\u_div/SumTmp[3][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_0  ( .A(a[2]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[2][1] ), .S(\u_div/SumTmp[2][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_0  ( .A(a[1]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[1][1] ), .S(\u_div/SumTmp[1][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_0  ( .A(a[5]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[5][1] ), .S(\u_div/SumTmp[5][0] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_0  ( .A(a[4]), .B(\u_div/BInv [0]), .CI(1'b1), .CO(\u_div/CryTmp[4][1] ), .S(\u_div/SumTmp[4][0] ) );
  CLKNAND2X16M U1 ( .A(n1), .B(n2), .Y(\u_div/CryTmp[6][1] ) );
  XNOR2X8M U2 ( .A(\u_div/BInv [0]), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  CLKINVX16M U3 ( .A(\u_div/BInv [0]), .Y(n1) );
  CLKINVX16M U4 ( .A(a[6]), .Y(n2) );
  INVX4M U5 ( .A(b[7]), .Y(\u_div/BInv [7]) );
  NAND3X4M U6 ( .A(n41), .B(n42), .C(n43), .Y(\u_div/CryTmp[2][3] ) );
  NAND2X2M U7 ( .A(n4), .B(n34), .Y(n35) );
  INVX4M U8 ( .A(n104), .Y(quotient[6]) );
  CLKNAND2X2M U9 ( .A(\u_div/BInv [2]), .B(\u_div/CryTmp[1][2] ), .Y(n10) );
  CLKNAND2X2M U10 ( .A(n25), .B(n26), .Y(n66) );
  NAND2X4M U11 ( .A(\u_div/BInv [2]), .B(\u_div/CryTmp[3][2] ), .Y(n33) );
  CLKINVX6M U12 ( .A(n110), .Y(quotient[3]) );
  OR2X4M U13 ( .A(n94), .B(n93), .Y(n110) );
  CLKNAND2X2M U14 ( .A(n70), .B(\u_div/BInv [2]), .Y(n41) );
  CLKNAND2X2M U15 ( .A(n70), .B(\u_div/CryTmp[2][2] ), .Y(n42) );
  NAND2XLM U16 ( .A(\u_div/PartRem[6][1] ), .B(n105), .Y(n18) );
  INVX3M U17 ( .A(n77), .Y(\u_div/PartRem[2][2] ) );
  INVX4M U18 ( .A(n111), .Y(quotient[2]) );
  NAND2X2M U19 ( .A(n4), .B(\u_div/BInv [2]), .Y(n31) );
  INVX4M U20 ( .A(\u_div/CryTmp[2][6] ), .Y(n97) );
  NAND2X1M U21 ( .A(a[7]), .B(n101), .Y(n48) );
  MXI2X4M U22 ( .A(n82), .B(n83), .S0(n84), .Y(\u_div/PartRem[5][1] ) );
  NAND2X2M U23 ( .A(n69), .B(\u_div/BInv [1]), .Y(n54) );
  NAND2X3M U24 ( .A(n48), .B(n49), .Y(n69) );
  INVX4M U25 ( .A(n112), .Y(quotient[1]) );
  CLKNAND2X2M U26 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/CryTmp[1][2] ), .Y(n9) );
  XNOR3XLM U27 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/BInv [2]), .C(
        \u_div/CryTmp[1][2] ), .Y(n5) );
  NAND3X4M U28 ( .A(n17), .B(n16), .C(n15), .Y(\u_div/CryTmp[1][2] ) );
  NAND2X8M U29 ( .A(n108), .B(n109), .Y(n89) );
  NAND2X2M U30 ( .A(\u_div/SumTmp[6][0] ), .B(quotient[6]), .Y(n52) );
  NOR2X2M U31 ( .A(n86), .B(n85), .Y(n84) );
  INVX6M U32 ( .A(n91), .Y(\u_div/PartRem[3][1] ) );
  MXI2X6M U33 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(n92), .Y(n91) );
  MXI2X2M U34 ( .A(n64), .B(\u_div/SumTmp[2][3] ), .S0(quotient[2]), .Y(n75)
         );
  NAND2X4M U35 ( .A(n35), .B(n36), .Y(n64) );
  NAND2X6M U36 ( .A(n106), .B(\u_div/BInv [3]), .Y(n85) );
  CLKNAND2X2M U37 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/BInv [3]), .Y(n12) );
  INVX4M U38 ( .A(b[3]), .Y(\u_div/BInv [3]) );
  NOR2X6M U39 ( .A(n96), .B(n97), .Y(n95) );
  INVX4M U40 ( .A(n96), .Y(n109) );
  NAND2BX4M U41 ( .AN(b[6]), .B(\u_div/BInv [7]), .Y(n96) );
  CLKNAND2X2M U42 ( .A(\u_div/BInv [3]), .B(\u_div/CryTmp[1][3] ), .Y(n14) );
  NAND3X4M U43 ( .A(n8), .B(n9), .C(n10), .Y(\u_div/CryTmp[1][3] ) );
  XOR2XLM U44 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/BInv [3]), .Y(n11) );
  NAND3X4M U45 ( .A(n31), .B(n32), .C(n33), .Y(\u_div/CryTmp[3][3] ) );
  INVX5M U46 ( .A(n78), .Y(\u_div/PartRem[2][1] ) );
  CLKINVX8M U47 ( .A(n85), .Y(n103) );
  INVX4M U48 ( .A(\u_div/CryTmp[5][3] ), .Y(n86) );
  NAND2X4M U49 ( .A(\u_div/CryTmp[3][4] ), .B(\u_div/BInv [4]), .Y(n46) );
  NAND2X6M U50 ( .A(n51), .B(n52), .Y(\u_div/PartRem[6][1] ) );
  INVX2M U51 ( .A(quotient[6]), .Y(n50) );
  MXI2X2M U52 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(n77) );
  CLKINVX1M U53 ( .A(b[4]), .Y(\u_div/BInv [4]) );
  INVX6M U54 ( .A(b[0]), .Y(\u_div/BInv [0]) );
  NAND2X2M U55 ( .A(n18), .B(n19), .Y(n63) );
  NOR2X2M U56 ( .A(b[5]), .B(b[4]), .Y(n108) );
  MX2X2M U57 ( .A(n67), .B(\u_div/SumTmp[3][4] ), .S0(quotient[3]), .Y(n65) );
  CLKINVX8M U58 ( .A(n89), .Y(n106) );
  OR2X2M U59 ( .A(\u_div/BInv [0]), .B(a[7]), .Y(\u_div/CryTmp[7][1] ) );
  NAND2X2M U60 ( .A(\u_div/CryTmp[6][2] ), .B(n3), .Y(n104) );
  MX2X1M U61 ( .A(\u_div/SumTmp[3][1] ), .B(\u_div/PartRem[4][1] ), .S0(n110), 
        .Y(n70) );
  NAND2X3M U62 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/CryTmp[3][1] ), .Y(n28)
         );
  INVX4M U63 ( .A(b[1]), .Y(\u_div/BInv [1]) );
  AND3X6M U64 ( .A(\u_div/CryTmp[7][1] ), .B(\u_div/BInv [2]), .C(
        \u_div/BInv [1]), .Y(n102) );
  INVX4M U65 ( .A(b[2]), .Y(\u_div/BInv [2]) );
  XNOR3XLM U66 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/CryTmp[1][1] ), .C(
        \u_div/BInv [1]), .Y(n7) );
  NAND2XLM U67 ( .A(\u_div/CryTmp[1][1] ), .B(\u_div/BInv [1]), .Y(n17) );
  CLKNAND2X2M U68 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/BInv [1]), .Y(n16) );
  NAND2XLM U69 ( .A(\u_div/BInv [1]), .B(\u_div/CryTmp[2][1] ), .Y(n39) );
  NAND2X3M U70 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/BInv [1]), .Y(n27) );
  NAND2XLM U71 ( .A(\u_div/BInv [1]), .B(\u_div/CryTmp[3][1] ), .Y(n29) );
  XOR2XLM U72 ( .A(\u_div/CryTmp[6][1] ), .B(\u_div/BInv [1]), .Y(n53) );
  AND2X1M U73 ( .A(n103), .B(\u_div/BInv [2]), .Y(n3) );
  MX2X2M U74 ( .A(n72), .B(\u_div/SumTmp[4][1] ), .S0(quotient[4]), .Y(n4) );
  INVX2M U75 ( .A(n107), .Y(quotient[4]) );
  NAND2BX2M U76 ( .AN(n90), .B(n106), .Y(n107) );
  CLKINVX2M U77 ( .A(n101), .Y(quotient[7]) );
  NAND2X4M U78 ( .A(n102), .B(n103), .Y(n101) );
  XNOR2X2M U79 ( .A(n11), .B(\u_div/CryTmp[1][3] ), .Y(n6) );
  NAND2X2M U80 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/BInv [2]), .Y(n8) );
  NAND2X2M U81 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/CryTmp[1][3] ), .Y(n13)
         );
  NAND3X2M U82 ( .A(n12), .B(n13), .C(n14), .Y(\u_div/CryTmp[1][4] ) );
  NAND2X2M U83 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/CryTmp[1][1] ), .Y(n15)
         );
  NAND2X2M U84 ( .A(\u_div/SumTmp[5][1] ), .B(quotient[5]), .Y(n19) );
  NAND2X1M U85 ( .A(n63), .B(n107), .Y(n25) );
  NAND2XLM U86 ( .A(n69), .B(n20), .Y(n21) );
  NAND2XLM U87 ( .A(\u_div/SumTmp[6][1] ), .B(quotient[6]), .Y(n22) );
  NAND2X2M U88 ( .A(n21), .B(n22), .Y(n62) );
  INVXLM U89 ( .A(quotient[6]), .Y(n20) );
  NAND2XLM U90 ( .A(n66), .B(n110), .Y(n23) );
  NAND2XLM U91 ( .A(\u_div/SumTmp[3][3] ), .B(quotient[3]), .Y(n24) );
  NAND2X2M U92 ( .A(n23), .B(n24), .Y(n68) );
  NAND2X1M U93 ( .A(\u_div/SumTmp[4][2] ), .B(quotient[4]), .Y(n26) );
  XOR3XLM U94 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/BInv [1]), .C(
        \u_div/CryTmp[3][1] ), .Y(\u_div/SumTmp[3][1] ) );
  NAND3X4M U95 ( .A(n27), .B(n28), .C(n29), .Y(\u_div/CryTmp[3][2] ) );
  XOR2XLM U96 ( .A(n4), .B(\u_div/BInv [2]), .Y(n30) );
  XOR2XLM U97 ( .A(n30), .B(\u_div/CryTmp[3][2] ), .Y(\u_div/SumTmp[3][2] ) );
  NAND2X3M U98 ( .A(n4), .B(\u_div/CryTmp[3][2] ), .Y(n32) );
  NAND2X2M U99 ( .A(\u_div/SumTmp[3][2] ), .B(quotient[3]), .Y(n36) );
  CLKINVX2M U100 ( .A(quotient[3]), .Y(n34) );
  XOR3XLM U101 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/BInv [1]), .C(
        \u_div/CryTmp[2][1] ), .Y(\u_div/SumTmp[2][1] ) );
  NAND2X4M U102 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/BInv [1]), .Y(n37) );
  NAND2X4M U103 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/CryTmp[2][1] ), .Y(n38)
         );
  NAND3X4M U104 ( .A(n37), .B(n38), .C(n39), .Y(\u_div/CryTmp[2][2] ) );
  XOR2XLM U105 ( .A(n70), .B(\u_div/BInv [2]), .Y(n40) );
  XOR2XLM U106 ( .A(n40), .B(\u_div/CryTmp[2][2] ), .Y(\u_div/SumTmp[2][2] )
         );
  NAND2X2M U107 ( .A(\u_div/BInv [2]), .B(\u_div/CryTmp[2][2] ), .Y(n43) );
  XOR2XLM U108 ( .A(\u_div/BInv [4]), .B(n67), .Y(n44) );
  XOR2XLM U109 ( .A(n44), .B(\u_div/CryTmp[3][4] ), .Y(\u_div/SumTmp[3][4] )
         );
  NAND2X3M U110 ( .A(\u_div/CryTmp[3][4] ), .B(n67), .Y(n45) );
  CLKNAND2X2M U111 ( .A(n67), .B(\u_div/BInv [4]), .Y(n47) );
  NAND3X4M U112 ( .A(n47), .B(n46), .C(n45), .Y(\u_div/CryTmp[3][5] ) );
  MX2XLM U113 ( .A(n59), .B(\u_div/SumTmp[4][3] ), .S0(quotient[4]), .Y(n67)
         );
  INVX4M U114 ( .A(\u_div/CryTmp[3][5] ), .Y(n94) );
  NAND2X2M U115 ( .A(n58), .B(quotient[7]), .Y(n49) );
  XNOR2X1M U116 ( .A(\u_div/BInv [0]), .B(a[7]), .Y(n58) );
  NAND2X4M U117 ( .A(a[6]), .B(n50), .Y(n51) );
  NOR2X8M U118 ( .A(n93), .B(n94), .Y(n92) );
  NAND2BX1M U119 ( .AN(n86), .B(n103), .Y(n105) );
  XOR2XLM U120 ( .A(n53), .B(n69), .Y(\u_div/SumTmp[6][1] ) );
  NAND2X1M U121 ( .A(n69), .B(\u_div/CryTmp[6][1] ), .Y(n55) );
  NAND2BX1M U122 ( .AN(b[7]), .B(\u_div/CryTmp[1][7] ), .Y(n112) );
  NAND2XLM U123 ( .A(\u_div/BInv [1]), .B(\u_div/CryTmp[6][1] ), .Y(n56) );
  NAND3X2M U124 ( .A(n56), .B(n55), .C(n54), .Y(\u_div/CryTmp[6][2] ) );
  INVX2M U125 ( .A(\u_div/CryTmp[4][4] ), .Y(n90) );
  MXI2X6M U126 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(n95), .Y(n78) );
  MXI2XLM U127 ( .A(n60), .B(n61), .S0(quotient[5]), .Y(n59) );
  INVX2M U128 ( .A(\u_div/SumTmp[5][2] ), .Y(n61) );
  INVXLM U129 ( .A(n62), .Y(n60) );
  MXI2X6M U130 ( .A(n88), .B(n87), .S0(n57), .Y(\u_div/PartRem[4][1] ) );
  OR2X4M U131 ( .A(n90), .B(n89), .Y(n57) );
  INVX2M U132 ( .A(n76), .Y(\u_div/PartRem[2][3] ) );
  NAND2BX2M U133 ( .AN(n97), .B(n109), .Y(n111) );
  INVX2M U134 ( .A(n105), .Y(quotient[5]) );
  MXI2XLM U135 ( .A(n68), .B(\u_div/SumTmp[2][4] ), .S0(quotient[2]), .Y(n74)
         );
  MXI2XLM U136 ( .A(n65), .B(\u_div/SumTmp[2][5] ), .S0(quotient[2]), .Y(n73)
         );
  MXI2X1M U137 ( .A(n78), .B(n7), .S0(quotient[1]), .Y(\u_div/PartRem[1][2] )
         );
  MXI2X1M U138 ( .A(n76), .B(n6), .S0(quotient[1]), .Y(\u_div/PartRem[1][4] )
         );
  MXI2XLM U139 ( .A(n70), .B(\u_div/SumTmp[2][2] ), .S0(quotient[2]), .Y(n76)
         );
  MXI2X1M U140 ( .A(n74), .B(n80), .S0(quotient[1]), .Y(\u_div/PartRem[1][6] )
         );
  INVX2M U141 ( .A(\u_div/SumTmp[1][5] ), .Y(n80) );
  INVX2M U142 ( .A(n73), .Y(\u_div/PartRem[2][6] ) );
  MXI2X1M U143 ( .A(n73), .B(n79), .S0(quotient[1]), .Y(\u_div/PartRem[1][7] )
         );
  INVX2M U144 ( .A(\u_div/SumTmp[1][6] ), .Y(n79) );
  INVX2M U145 ( .A(a[4]), .Y(n87) );
  INVX2M U146 ( .A(\u_div/SumTmp[4][0] ), .Y(n88) );
  INVX2M U147 ( .A(a[5]), .Y(n82) );
  INVX2M U148 ( .A(\u_div/SumTmp[5][0] ), .Y(n83) );
  INVX2M U149 ( .A(n75), .Y(\u_div/PartRem[2][4] ) );
  INVX2M U150 ( .A(n74), .Y(\u_div/PartRem[2][5] ) );
  MXI2XLM U151 ( .A(n75), .B(n81), .S0(quotient[1]), .Y(\u_div/PartRem[1][5] )
         );
  INVX2M U152 ( .A(\u_div/SumTmp[1][4] ), .Y(n81) );
  MXI2XLM U153 ( .A(n77), .B(n5), .S0(quotient[1]), .Y(\u_div/PartRem[1][3] )
         );
  NAND2XLM U154 ( .A(n109), .B(\u_div/BInv [5]), .Y(n93) );
  INVX2M U155 ( .A(\u_div/SumTmp[1][0] ), .Y(n99) );
  INVX2M U156 ( .A(a[1]), .Y(n98) );
  CLKINVX1M U157 ( .A(b[5]), .Y(\u_div/BInv [5]) );
  INVXLM U158 ( .A(b[6]), .Y(\u_div/BInv [6]) );
  INVXLM U159 ( .A(\u_div/PartRem[5][1] ), .Y(n71) );
  INVX2M U160 ( .A(n71), .Y(n72) );
  MXI2X6M U161 ( .A(n98), .B(n99), .S0(n100), .Y(\u_div/PartRem[1][1] ) );
  NOR2BX8M U162 ( .AN(\u_div/CryTmp[1][7] ), .B(b[7]), .Y(n100) );
endmodule


module ALU_DATA_WIDTH8_test_1 ( CLK, RST, ALU_FUN, Enable, A, B, ALU_OUT, 
        OUT_VALID, test_si, test_se );
  input [3:0] ALU_FUN;
  input [7:0] A;
  input [7:0] B;
  output [15:0] ALU_OUT;
  input CLK, RST, Enable, test_si, test_se;
  output OUT_VALID;
  wire   N91, N92, N93, N94, N95, N96, N97, N98, N99, N100, N101, N102, N103,
         N104, N105, N106, N107, N108, N109, N110, N111, N112, N113, N114,
         N115, N116, N117, N118, N119, N120, N121, N122, N123, N124, N125,
         N126, N127, N128, N129, N130, N131, N132, N157, N158, N159, n48, n49,
         n50, n51, n53, n60, n61, n62, n63, n64, n65, n71, n72, n73, n77, n78,
         n79, n83, n84, n85, n89, n90, n91, n95, n96, n97, n100, n101, n102,
         n103, n104, n105, n106, n107, n109, n118, n120, n121, n123, n124, n3,
         n4, n5, n6, n7, n8, n9, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n52, n54,
         n55, n56, n57, n58, n59, n66, n67, n68, n69, n70, n74, n75, n76, n80,
         n81, n82, n86, n87, n88, n92, n93, n94, n98, n99, n108, n110, n111,
         n112, n113, n114, n115, n116, n117, n119, n122, n125, n126, n127,
         n128, n129, n130, n131, n132, n133, n134, n135, n136, n137, n138,
         n139, n140, n141, n142, n143, n144, n145, n146, n147, n148, n149,
         n150, n151, n152, n153, n154, n155, n156, n157, n158, n159, n160,
         n161, n162, n163, n164, n165, n166, n167, n168, n169, n170, n171,
         n172, n173, n174, n175, n176, n177, n178, n179, n180, n181, n182,
         n183, n184, n185;
  wire   [15:0] ALU_OUT_comb;

  ALU_DATA_WIDTH8_DW01_sub_0 sub_48 ( .A({1'b0, n31, n30, n29, n28, n27, n9, 
        n8, A[0]}), .B({1'b0, B[7], n7, B[5:0]}), .CI(1'b0), .DIFF({N108, N107, 
        N106, N105, N104, N103, N102, N101, N100}) );
  ALU_DATA_WIDTH8_DW01_add_0 add_43 ( .A({1'b0, n31, n30, n29, n28, n27, n9, 
        n8, A[0]}), .B({1'b0, B[7], n7, B[5:0]}), .CI(1'b0), .SUM({N99, N98, 
        N97, N96, N95, N94, N93, N92, N91}) );
  ALU_DATA_WIDTH8_DW02_mult_0 mult_53 ( .A({n31, n30, n29, n28, n27, n9, n8, 
        A[0]}), .B({B[7], n7, B[5:0]}), .TC(1'b0), .PRODUCT({N124, N123, N122, 
        N121, N120, N119, N118, N117, N116, N115, N114, N113, N112, N111, N110, 
        N109}) );
  ALU_DATA_WIDTH8_DW_div_uns_1 div_58 ( .a({n31, n30, n29, n28, n27, n9, n8, 
        A[0]}), .b({B[7], n7, B[5:0]}), .quotient({N132, N131, N130, N129, 
        N128, N127, N126, N125}) );
  SDFFRQX2M \ALU_OUT_reg[8]  ( .D(ALU_OUT_comb[8]), .SI(ALU_OUT[7]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[8]) );
  SDFFRQX2M \ALU_OUT_reg[15]  ( .D(ALU_OUT_comb[15]), .SI(ALU_OUT[14]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[15]) );
  SDFFRQX2M \ALU_OUT_reg[14]  ( .D(ALU_OUT_comb[14]), .SI(ALU_OUT[13]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[14]) );
  SDFFRQX2M \ALU_OUT_reg[13]  ( .D(ALU_OUT_comb[13]), .SI(ALU_OUT[12]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[13]) );
  SDFFRQX2M \ALU_OUT_reg[12]  ( .D(ALU_OUT_comb[12]), .SI(ALU_OUT[11]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[12]) );
  SDFFRQX2M \ALU_OUT_reg[11]  ( .D(ALU_OUT_comb[11]), .SI(ALU_OUT[10]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[11]) );
  SDFFRQX2M \ALU_OUT_reg[10]  ( .D(ALU_OUT_comb[10]), .SI(ALU_OUT[9]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[10]) );
  SDFFRQX2M \ALU_OUT_reg[9]  ( .D(ALU_OUT_comb[9]), .SI(ALU_OUT[8]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[9]) );
  SDFFRQX2M \ALU_OUT_reg[7]  ( .D(ALU_OUT_comb[7]), .SI(ALU_OUT[6]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[7]) );
  SDFFRQX2M \ALU_OUT_reg[6]  ( .D(ALU_OUT_comb[6]), .SI(ALU_OUT[5]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[6]) );
  SDFFRQX2M \ALU_OUT_reg[5]  ( .D(ALU_OUT_comb[5]), .SI(ALU_OUT[4]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[5]) );
  SDFFRQX2M \ALU_OUT_reg[4]  ( .D(ALU_OUT_comb[4]), .SI(ALU_OUT[3]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[4]) );
  SDFFRQX2M \ALU_OUT_reg[3]  ( .D(ALU_OUT_comb[3]), .SI(ALU_OUT[2]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[3]) );
  SDFFRQX2M \ALU_OUT_reg[2]  ( .D(ALU_OUT_comb[2]), .SI(ALU_OUT[1]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[2]) );
  SDFFRQX2M \ALU_OUT_reg[1]  ( .D(ALU_OUT_comb[1]), .SI(ALU_OUT[0]), .SE(
        test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[1]) );
  SDFFRQX2M OUT_VALID_reg ( .D(Enable), .SI(ALU_OUT[15]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(OUT_VALID) );
  SDFFRHQX1M \ALU_OUT_reg[0]  ( .D(ALU_OUT_comb[0]), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(ALU_OUT[0]) );
  BUFX2M U7 ( .A(A[5]), .Y(n29) );
  INVX2M U23 ( .A(Enable), .Y(n185) );
  NOR2X2M U24 ( .A(n114), .B(n113), .Y(n129) );
  AND2X2M U25 ( .A(n120), .B(n112), .Y(n3) );
  BUFX4M U26 ( .A(A[6]), .Y(n30) );
  BUFX4M U27 ( .A(B[6]), .Y(n7) );
  BUFX4M U28 ( .A(A[7]), .Y(n31) );
  AO21X4M U29 ( .A0(n130), .A1(n129), .B0(n128), .Y(n4) );
  NOR2X2M U30 ( .A(n4), .B(n185), .Y(ALU_OUT_comb[0]) );
  NOR2X4M U31 ( .A(N125), .B(n86), .Y(n130) );
  AOI21X1M U32 ( .A0(N101), .A1(n5), .B0(n37), .Y(n38) );
  OAI21XLM U33 ( .A0(B[1]), .A1(n104), .B0(n105), .Y(n101) );
  AOI21XLM U34 ( .A0(n141), .A1(n140), .B0(B[1]), .Y(n142) );
  INVX2M U35 ( .A(n92), .Y(n134) );
  INVX2M U36 ( .A(n99), .Y(n132) );
  INVX2M U37 ( .A(n119), .Y(n76) );
  OAI2BB1X2M U38 ( .A0N(N123), .A1N(n48), .B0(n49), .Y(ALU_OUT_comb[14]) );
  OAI2BB1X2M U39 ( .A0N(N124), .A1N(n48), .B0(n49), .Y(ALU_OUT_comb[15]) );
  OAI2BB1X2M U40 ( .A0N(N120), .A1N(n48), .B0(n49), .Y(ALU_OUT_comb[11]) );
  OAI2BB1X2M U41 ( .A0N(N121), .A1N(n48), .B0(n49), .Y(ALU_OUT_comb[12]) );
  OAI2BB1X2M U42 ( .A0N(N122), .A1N(n48), .B0(n49), .Y(ALU_OUT_comb[13]) );
  OAI2BB1X2M U43 ( .A0N(N118), .A1N(n48), .B0(n49), .Y(ALU_OUT_comb[9]) );
  OAI2BB1X2M U44 ( .A0N(N119), .A1N(n48), .B0(n49), .Y(ALU_OUT_comb[10]) );
  OAI2BB1X2M U45 ( .A0N(n184), .A1N(n137), .B0(n118), .Y(n64) );
  OAI2BB1X2M U46 ( .A0N(n136), .A1N(n133), .B0(n118), .Y(n65) );
  OR2X2M U47 ( .A(n35), .B(n41), .Y(n99) );
  OR2X2M U48 ( .A(n124), .B(n33), .Y(n92) );
  NOR2X2M U49 ( .A(n34), .B(n35), .Y(n5) );
  INVX2M U50 ( .A(n124), .Y(n184) );
  INVX2M U51 ( .A(n63), .Y(n98) );
  INVX2M U52 ( .A(n41), .Y(n133) );
  INVX2M U53 ( .A(n33), .Y(n136) );
  INVX2M U54 ( .A(n35), .Y(n137) );
  NAND3BX2M U55 ( .AN(n138), .B(n137), .C(n36), .Y(n119) );
  INVX2M U56 ( .A(n32), .Y(n135) );
  NAND3BX2M U57 ( .AN(n138), .B(n136), .C(n36), .Y(n32) );
  NOR2BX2M U58 ( .AN(n135), .B(n185), .Y(n48) );
  NOR2X2M U59 ( .A(n33), .B(n34), .Y(n6) );
  INVX2M U60 ( .A(n87), .Y(n131) );
  INVX2M U61 ( .A(n123), .Y(n34) );
  NOR2X2M U62 ( .A(n127), .B(n126), .Y(n128) );
  AOI21X2M U63 ( .A0(n50), .A1(n51), .B0(n185), .Y(ALU_OUT_comb[8]) );
  AOI21X2M U64 ( .A0(N99), .A1(n6), .B0(n173), .Y(n50) );
  AOI2BB2XLM U65 ( .B0(N117), .B1(n135), .A0N(n177), .A1N(n53), .Y(n51) );
  AOI31X2M U66 ( .A0(N158), .A1(ALU_FUN[3]), .A2(n106), .B0(n107), .Y(n105) );
  NOR3X2M U67 ( .A(n139), .B(ALU_FUN[2]), .C(n138), .Y(n106) );
  NAND2X2M U68 ( .A(Enable), .B(n173), .Y(n49) );
  NOR2X2M U69 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n123) );
  AND3X2M U70 ( .A(n123), .B(n139), .C(ALU_FUN[3]), .Y(n63) );
  NAND3BX2M U71 ( .AN(n139), .B(ALU_FUN[3]), .C(n133), .Y(n87) );
  OR2X2M U72 ( .A(n140), .B(n87), .Y(n115) );
  INVX2M U73 ( .A(ALU_FUN[0]), .Y(n139) );
  NAND2X2M U74 ( .A(ALU_FUN[2]), .B(ALU_FUN[1]), .Y(n124) );
  INVX2M U75 ( .A(n109), .Y(n173) );
  AOI211X2M U76 ( .A0(N108), .A1(n5), .B0(n134), .C0(n64), .Y(n109) );
  OR2X2M U77 ( .A(ALU_FUN[0]), .B(ALU_FUN[3]), .Y(n33) );
  OR2X2M U78 ( .A(ALU_FUN[3]), .B(n139), .Y(n35) );
  INVX2M U79 ( .A(ALU_FUN[2]), .Y(n36) );
  OR2X2M U80 ( .A(ALU_FUN[1]), .B(n36), .Y(n41) );
  NAND3X2M U81 ( .A(n123), .B(ALU_FUN[0]), .C(ALU_FUN[3]), .Y(n118) );
  AND4X2M U82 ( .A(N159), .B(n133), .C(ALU_FUN[3]), .D(n139), .Y(n107) );
  AO22X1M U83 ( .A0(N97), .A1(n6), .B0(n178), .B1(n134), .Y(n69) );
  NOR3X2M U84 ( .A(n138), .B(ALU_FUN[2]), .C(ALU_FUN[0]), .Y(n121) );
  NAND3X2M U85 ( .A(n184), .B(n139), .C(ALU_FUN[3]), .Y(n53) );
  INVX2M U86 ( .A(ALU_FUN[1]), .Y(n138) );
  INVX2M U87 ( .A(n125), .Y(n114) );
  AOI31X2M U88 ( .A0(n40), .A1(n39), .A2(n38), .B0(n185), .Y(ALU_OUT_comb[1])
         );
  AOI22X1M U89 ( .A0(N92), .A1(n6), .B0(N110), .B1(n135), .Y(n40) );
  MX2X2M U90 ( .A(n92), .B(n99), .S0(n8), .Y(n39) );
  AOI31X2M U91 ( .A0(n45), .A1(n44), .A2(n43), .B0(n185), .Y(ALU_OUT_comb[2])
         );
  AOI22X1M U92 ( .A0(N102), .A1(n5), .B0(n9), .B1(n132), .Y(n44) );
  AOI211X2M U93 ( .A0(N111), .A1(n135), .B0(n42), .C0(n95), .Y(n43) );
  AOI31X2M U94 ( .A0(n54), .A1(n52), .A2(n47), .B0(n185), .Y(ALU_OUT_comb[3])
         );
  AOI22X1M U95 ( .A0(N103), .A1(n5), .B0(n27), .B1(n132), .Y(n52) );
  AOI211X2M U96 ( .A0(N112), .A1(n135), .B0(n46), .C0(n89), .Y(n47) );
  AOI31X2M U97 ( .A0(n58), .A1(n57), .A2(n56), .B0(n185), .Y(ALU_OUT_comb[4])
         );
  AOI22X1M U98 ( .A0(N104), .A1(n5), .B0(n28), .B1(n132), .Y(n57) );
  AOI211X2M U99 ( .A0(N113), .A1(n135), .B0(n55), .C0(n83), .Y(n56) );
  AOI31X2M U100 ( .A0(n82), .A1(n81), .A2(n80), .B0(n185), .Y(ALU_OUT_comb[7])
         );
  OA22X2M U101 ( .A0(n99), .A1(n177), .B0(n92), .B1(n31), .Y(n81) );
  AOI221XLM U102 ( .A0(N98), .A1(n6), .B0(N116), .B1(n135), .C0(n60), .Y(n80)
         );
  AOI31X2M U103 ( .A0(n75), .A1(n74), .A2(n70), .B0(n185), .Y(ALU_OUT_comb[6])
         );
  AOI22X1M U104 ( .A0(N106), .A1(n5), .B0(n30), .B1(n132), .Y(n74) );
  AOI211X2M U105 ( .A0(N115), .A1(n135), .B0(n69), .C0(n71), .Y(n70) );
  AOI221XLM U106 ( .A0(n63), .A1(n140), .B0(n8), .B1(n65), .C0(n132), .Y(n103)
         );
  AOI221XLM U107 ( .A0(n8), .A1(n63), .B0(n64), .B1(n140), .C0(n134), .Y(n104)
         );
  AOI221XLM U108 ( .A0(n63), .A1(n178), .B0(n30), .B1(n65), .C0(n132), .Y(n72)
         );
  AOI221XLM U109 ( .A0(n30), .A1(n63), .B0(n64), .B1(n178), .C0(n134), .Y(n73)
         );
  NAND4X2M U110 ( .A(n119), .B(n117), .C(n116), .D(n115), .Y(n127) );
  AOI31X2M U111 ( .A0(n68), .A1(n67), .A2(n66), .B0(n185), .Y(ALU_OUT_comb[5])
         );
  AOI22X1M U112 ( .A0(N105), .A1(n5), .B0(n29), .B1(n132), .Y(n67) );
  AOI211X2M U113 ( .A0(N114), .A1(n135), .B0(n59), .C0(n77), .Y(n66) );
  NAND3X2M U114 ( .A(n116), .B(n122), .C(n117), .Y(n86) );
  NAND3X2M U115 ( .A(n125), .B(n3), .C(n122), .Y(n126) );
  NAND2X2M U116 ( .A(n115), .B(n3), .Y(n113) );
  INVX2M U117 ( .A(n8), .Y(n140) );
  AO22X1M U118 ( .A0(N96), .A1(n6), .B0(n179), .B1(n134), .Y(n59) );
  AND2X2M U119 ( .A(n93), .B(n92), .Y(n111) );
  INVX2M U120 ( .A(n64), .Y(n88) );
  AND2X2M U121 ( .A(n108), .B(n99), .Y(n110) );
  INVX2M U122 ( .A(n65), .Y(n94) );
  NAND2X2M U123 ( .A(N109), .B(n135), .Y(n125) );
  NAND2X2M U124 ( .A(N91), .B(n6), .Y(n122) );
  AO22X1M U125 ( .A0(N93), .A1(n6), .B0(n182), .B1(n134), .Y(n42) );
  AO22X1M U126 ( .A0(N94), .A1(n6), .B0(n181), .B1(n134), .Y(n46) );
  AO22X1M U127 ( .A0(N95), .A1(n6), .B0(n180), .B1(n134), .Y(n55) );
  INVX2M U128 ( .A(n28), .Y(n180) );
  INVX2M U129 ( .A(n30), .Y(n178) );
  INVX2M U130 ( .A(n27), .Y(n181) );
  INVX2M U131 ( .A(n9), .Y(n182) );
  INVX2M U132 ( .A(n29), .Y(n179) );
  OAI2BB1XLM U133 ( .A0N(N126), .A1N(n76), .B0(n100), .Y(n37) );
  AOI211X2M U134 ( .A0(n9), .A1(n131), .B0(n101), .C0(n102), .Y(n100) );
  OAI2B2X1M U135 ( .A1N(B[1]), .A0(n103), .B0(n53), .B1(n183), .Y(n102) );
  BUFX2M U136 ( .A(A[4]), .Y(n28) );
  BUFX2M U137 ( .A(A[3]), .Y(n27) );
  BUFX2M U138 ( .A(A[2]), .Y(n9) );
  BUFX2M U139 ( .A(A[1]), .Y(n8) );
  OAI222XLM U140 ( .A0(n96), .A1(n169), .B0(B[2]), .B1(n97), .C0(n53), .C1(
        n140), .Y(n95) );
  AOI221XLM U141 ( .A0(n9), .A1(n63), .B0(n64), .B1(n182), .C0(n134), .Y(n97)
         );
  AOI221XLM U142 ( .A0(n63), .A1(n182), .B0(n9), .B1(n65), .C0(n132), .Y(n96)
         );
  OAI222XLM U143 ( .A0(n78), .A1(n175), .B0(B[5]), .B1(n79), .C0(n53), .C1(
        n180), .Y(n77) );
  INVXLM U144 ( .A(B[5]), .Y(n175) );
  AOI221XLM U145 ( .A0(n29), .A1(n63), .B0(n64), .B1(n179), .C0(n134), .Y(n79)
         );
  AOI221XLM U146 ( .A0(n63), .A1(n179), .B0(n29), .B1(n65), .C0(n132), .Y(n78)
         );
  INVX2M U147 ( .A(n141), .Y(n168) );
  AOI221XLM U148 ( .A0(n63), .A1(n181), .B0(n27), .B1(n65), .C0(n132), .Y(n90)
         );
  AOI221XLM U149 ( .A0(n27), .A1(n63), .B0(n64), .B1(n181), .C0(n134), .Y(n91)
         );
  AOI221XLM U150 ( .A0(n63), .A1(n180), .B0(n28), .B1(n65), .C0(n132), .Y(n84)
         );
  AOI221XLM U151 ( .A0(n28), .A1(n63), .B0(n64), .B1(n180), .C0(n134), .Y(n85)
         );
  INVX2M U152 ( .A(n152), .Y(n170) );
  MX2X2M U153 ( .A(n111), .B(n110), .S0(A[0]), .Y(n112) );
  AOI31X2M U154 ( .A0(N157), .A1(ALU_FUN[3]), .A2(n121), .B0(n107), .Y(n120)
         );
  INVXLM U155 ( .A(B[2]), .Y(n169) );
  NAND2X2M U156 ( .A(N100), .B(n5), .Y(n116) );
  INVX2M U157 ( .A(A[0]), .Y(n183) );
  INVXLM U158 ( .A(B[4]), .Y(n176) );
  OAI222XLM U159 ( .A0(n84), .A1(n176), .B0(B[4]), .B1(n85), .C0(n53), .C1(
        n181), .Y(n83) );
  NAND2BXLM U160 ( .AN(n28), .B(B[4]), .Y(n145) );
  OAI222XLM U161 ( .A0(n90), .A1(n171), .B0(B[3]), .B1(n91), .C0(n53), .C1(
        n182), .Y(n89) );
  INVXLM U162 ( .A(B[3]), .Y(n171) );
  INVXLM U163 ( .A(n31), .Y(n177) );
  OAI222XLM U164 ( .A0(n72), .A1(n172), .B0(n7), .B1(n73), .C0(n53), .C1(n179), 
        .Y(n71) );
  AOI32XLM U165 ( .A0(n147), .A1(n157), .A2(n160), .B0(n7), .B1(n178), .Y(n148) );
  INVXLM U166 ( .A(n7), .Y(n172) );
  XNOR2XLM U167 ( .A(n30), .B(n7), .Y(n160) );
  AOI22XLM U168 ( .A0(N132), .A1(n76), .B0(N107), .B1(n5), .Y(n82) );
  INVXLM U169 ( .A(B[7]), .Y(n174) );
  NAND2XLM U170 ( .A(B[7]), .B(n177), .Y(n164) );
  INVXLM U171 ( .A(B[0]), .Y(n167) );
  MX2XLM U172 ( .A(n92), .B(n99), .S0(B[0]), .Y(n117) );
  MX2XLM U173 ( .A(n88), .B(n98), .S0(B[0]), .Y(n93) );
  MX2XLM U174 ( .A(n98), .B(n94), .S0(B[0]), .Y(n108) );
  AOI22XLM U175 ( .A0(n30), .A1(n131), .B0(N130), .B1(n76), .Y(n68) );
  AOI22XLM U176 ( .A0(n28), .A1(n131), .B0(N128), .B1(n76), .Y(n54) );
  AOI22XLM U177 ( .A0(n27), .A1(n131), .B0(N127), .B1(n76), .Y(n45) );
  AOI22XLM U178 ( .A0(n31), .A1(n131), .B0(N131), .B1(n76), .Y(n75) );
  AOI221XLM U179 ( .A0(n63), .A1(n177), .B0(n31), .B1(n65), .C0(n132), .Y(n61)
         );
  AOI221XLM U180 ( .A0(n63), .A1(n31), .B0(n64), .B1(n177), .C0(n134), .Y(n62)
         );
  AOI22XLM U181 ( .A0(n29), .A1(n131), .B0(N129), .B1(n76), .Y(n58) );
  OAI222XLM U182 ( .A0(n61), .A1(n174), .B0(B[7]), .B1(n62), .C0(n53), .C1(
        n178), .Y(n60) );
  NOR2XLM U183 ( .A(n177), .B(B[7]), .Y(n163) );
  NAND2BX1M U184 ( .AN(B[4]), .B(n28), .Y(n156) );
  CLKNAND2X2M U185 ( .A(n156), .B(n145), .Y(n158) );
  NOR2X1M U186 ( .A(n171), .B(n27), .Y(n153) );
  NOR2X1M U187 ( .A(n169), .B(n9), .Y(n144) );
  NOR2X1M U188 ( .A(n167), .B(A[0]), .Y(n141) );
  CLKNAND2X2M U189 ( .A(n9), .B(n169), .Y(n155) );
  NAND2BX1M U190 ( .AN(n144), .B(n155), .Y(n150) );
  AOI211X1M U191 ( .A0(n8), .A1(n168), .B0(n150), .C0(n142), .Y(n143) );
  CLKNAND2X2M U192 ( .A(n27), .B(n171), .Y(n154) );
  OAI31X1M U193 ( .A0(n153), .A1(n144), .A2(n143), .B0(n154), .Y(n146) );
  NAND2BX1M U194 ( .AN(n29), .B(B[5]), .Y(n161) );
  OAI211X1M U195 ( .A0(n158), .A1(n146), .B0(n145), .C0(n161), .Y(n147) );
  NAND2BX1M U196 ( .AN(B[5]), .B(n29), .Y(n157) );
  OAI21X1M U197 ( .A0(n163), .A1(n148), .B0(n164), .Y(N159) );
  CLKNAND2X2M U198 ( .A(A[0]), .B(n167), .Y(n151) );
  OA21X1M U199 ( .A0(n151), .A1(n140), .B0(B[1]), .Y(n149) );
  AOI211X1M U200 ( .A0(n151), .A1(n140), .B0(n150), .C0(n149), .Y(n152) );
  AOI31X1M U201 ( .A0(n170), .A1(n155), .A2(n154), .B0(n153), .Y(n159) );
  OAI2B11X1M U202 ( .A1N(n159), .A0(n158), .B0(n157), .C0(n156), .Y(n162) );
  AOI32X1M U203 ( .A0(n162), .A1(n161), .A2(n160), .B0(n30), .B1(n172), .Y(
        n165) );
  AOI2B1X1M U204 ( .A1N(n165), .A0(n164), .B0(n163), .Y(n166) );
  CLKINVX1M U205 ( .A(n166), .Y(N158) );
  NOR2X1M U206 ( .A(N159), .B(N158), .Y(N157) );
endmodule


module SYS_TOP ( scan_clk, scan_rst, test_mode, SI, SE, SO, REF_CLK, UART_CLK, 
        RST_N, UART_RX_IN, UART_TX_O, parity_error, framing_error );
  input [3:0] SI;
  output [3:0] SO;
  input scan_clk, scan_rst, test_mode, SE, REF_CLK, UART_CLK, RST_N,
         UART_RX_IN;
  output UART_TX_O, parity_error, framing_error;
  wire   SCAN_REF_CLK, SCAN_UART_CLK, TX_CLK, SCAN_TX_CLK, RX_CLK, SCAN_RX_CLK,
         ALU_CLK, SCAN_ALU_CLK, SCAN_RST_N, SYNC_RST_REF, SCAN_SYNC_RST_REF,
         SYNC_RST_UART, SCAN_SYNC_RST_UART, busy, RX_SYNC_V_IN, F_EMPTY,
         RX_SYNC_V_OUT, OUT_VALID, EN, Gate_En, WrEn, RdEn, Rd_V, FIFO_FULL,
         WR_INC, RD_INC, n1, n2, n3, n4, n5, n6, n7, n8, n9, n11, n12, n13,
         n14, n15, n16, n20, n21, n22, n25, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n38, n39, n40, n41, n42, n43;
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
  assign SO[2] = DIV_RATIO[4];

  mux2X1_1 U0_REF_CLK_MUX ( .IN_0(REF_CLK), .IN_1(scan_clk), .SEL(n3), .OUT(
        SCAN_REF_CLK) );
  mux2X1_5 U1_UART_CLK_MUX ( .IN_0(UART_CLK), .IN_1(scan_clk), .SEL(n3), .OUT(
        SCAN_UART_CLK) );
  mux2X1_4 U2_TX_CLK_MUX ( .IN_0(TX_CLK), .IN_1(scan_clk), .SEL(n3), .OUT(
        SCAN_TX_CLK) );
  mux2X1_3 U3_RX_CLK_MUX ( .IN_0(RX_CLK), .IN_1(scan_clk), .SEL(n3), .OUT(
        SCAN_RX_CLK) );
  mux2X1_2 U4_ALU_CLK_MUX ( .IN_0(ALU_CLK), .IN_1(scan_clk), .SEL(n3), .OUT(
        SCAN_ALU_CLK) );
  mux2X1_0 U5_RST_N_MUX ( .IN_0(RST_N), .IN_1(scan_rst), .SEL(n3), .OUT(
        SCAN_RST_N) );
  mux2X1_7 U6_SYNC_REF_RST_MUX ( .IN_0(SYNC_RST_REF), .IN_1(scan_rst), .SEL(n3), .OUT(SCAN_SYNC_RST_REF) );
  mux2X1_6 U7_SYNC_UART_RST_MUX ( .IN_0(SYNC_RST_UART), .IN_1(scan_rst), .SEL(
        n3), .OUT(SCAN_SYNC_RST_UART) );
  RST_SYNC_NUM_STAGES2_test_0 REF_RST_SYNC ( .RST(SCAN_RST_N), .CLK(
        SCAN_REF_CLK), .SYNC_RST(SYNC_RST_REF), .test_si(n22), .test_so(n21), 
        .test_se(n33) );
  RST_SYNC_NUM_STAGES2_test_1 UART_RST_SYNC ( .RST(SCAN_RST_N), .CLK(
        SCAN_UART_CLK), .SYNC_RST(SYNC_RST_UART), .test_si(n13), .test_so(n12), 
        .test_se(n38) );
  UART_TOP_DATA_WIDTH8_test_1 UART_DUT ( .TX_CLK(SCAN_TX_CLK), .RX_CLK(
        SCAN_RX_CLK), .RST(n6), .PAR_TYP(UART_Config[1]), .PAR_EN(
        UART_Config[0]), .Prescale(UART_Config[7:2]), .TX_IN_P(RD_DATA), 
        .TX_IN_V(n1), .RX_IN_S(n2), .TX_OUT_S(UART_TX_O), .TX_OUT_V(busy), 
        .RX_OUT_P(RX_SYNC_D_IN), .RX_OUT_V(RX_SYNC_V_IN), .Parity_Error(
        parity_error), .Stop_Error(SO[0]), .test_si2(n11), .test_si1(n14), 
        .test_so1(n13), .test_se(n34) );
  DATA_SYNC_BUS_WIDTH8_NUM_STAGES2_test_1 DATA_SYNC_DUT ( .Unsync_bus(
        RX_SYNC_D_IN), .bus_enable(RX_SYNC_V_IN), .CLK(SCAN_REF_CLK), .RST(n8), 
        .sync_bus(RX_SYNC_D_OUT), .enable_pulse(RX_SYNC_V_OUT), .test_si(
        OUT_VALID), .test_so(n25), .test_se(n41) );
  SYS_CTRL_test_1 SYS_CTRL_DUT ( .CLK(SCAN_REF_CLK), .RST(n8), .ALU_OUT(
        ALU_OUT), .OUT_Valid(OUT_VALID), .ALU_FUN(FUN), .EN(EN), .CLK_EN(
        Gate_En), .Address(Addr), .WrEn(WrEn), .RdEn(RdEn), .WrData(Wr_D), 
        .RdData(Rd_D), .RdData_Valid(Rd_V), .RX_P_DATA(RX_SYNC_D_OUT), 
        .RX_D_VLD(RX_SYNC_V_OUT), .FIFO_FULL(FIFO_FULL), .TX_D_VLD(WR_INC), 
        .TX_P_DATA(WR_DATA), .test_si(n16), .test_so(n15), .test_se(n43) );
  Register_File_WIDTH8_test_1 Register_File_DUT ( .CLK(SCAN_REF_CLK), .RST(n8), 
        .WrEn(WrEn), .RdEn(RdEn), .WrData(Wr_D), .Address({Addr[3:2], n5, n4}), 
        .RdData(Rd_D), .RdData_Valid(Rd_V), .REG0(Op_A), .REG1(Op_B), .REG2(
        UART_Config), .REG3(DIV_RATIO), .test_si3(SI[0]), .test_si2(SI[1]), 
        .test_si1(n20), .test_so2(n16), .test_so1(SO[1]), .test_se(SE) );
  CLK_GATE CLK_GATE_DUT ( .CLK_EN(Gate_En), .CLK(SCAN_REF_CLK), .GATED_CLK(
        ALU_CLK) );
  ALU_DATA_WIDTH8_test_1 ALU_DUT ( .CLK(SCAN_ALU_CLK), .RST(n8), .ALU_FUN(FUN), 
        .Enable(EN), .A(Op_A), .B(Op_B), .ALU_OUT(ALU_OUT), .OUT_VALID(
        OUT_VALID), .test_si(SI[3]), .test_se(n32) );
  FIFO_TOP_DATA_WIDTH8_test_1 FIFO_DUT ( .W_CLK(SCAN_REF_CLK), .W_RST(n8), 
        .W_INC(WR_INC), .R_CLK(SCAN_TX_CLK), .R_RST(n6), .R_INC(RD_INC), 
        .WR_DATA(WR_DATA), .RD_DATA(RD_DATA), .FULL(FIFO_FULL), .EMPTY(F_EMPTY), .test_si2(SI[2]), .test_si1(n25), .test_so2(n22), .test_so1(SO[3]), 
        .test_se(SE) );
  PULSE_GEN_test_1 pulse_gen_dut ( .CLK(SCAN_TX_CLK), .RST(n6), .LVL_SIG(busy), 
        .PULSE_SIG(RD_INC), .test_si(n12), .test_so(n11), .test_se(n30) );
  CLK_DIV_MUX_WIDTH8 CLK_DIV_MUX_dut ( .Prescale(UART_Config[7:2]), 
        .div_ratio({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, RX_DIV_RATIO[2:0]}) );
  ClkDiv_WIDTH8_test_0 RX_ClkDiv_dut ( .I_ref_clk(SCAN_UART_CLK), .I_rst_n(n6), 
        .I_clk_en(1'b1), .I_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        RX_DIV_RATIO[2:0]}), .o_div_clk(RX_CLK), .test_si(n21), .test_so(n20), 
        .test_se(n37) );
  ClkDiv_WIDTH8_test_1 TX_ClkDiv_dut ( .I_ref_clk(SCAN_UART_CLK), .I_rst_n(n6), 
        .I_clk_en(1'b1), .I_div_ratio(DIV_RATIO), .o_div_clk(TX_CLK), 
        .test_si(n15), .test_so(n14), .test_se(n29) );
  BUFX2M U3 ( .A(Addr[0]), .Y(n4) );
  BUFX2M U4 ( .A(Addr[1]), .Y(n5) );
  INVX2M U5 ( .A(F_EMPTY), .Y(n1) );
  INVX4M U6 ( .A(n9), .Y(n8) );
  INVX2M U7 ( .A(SCAN_SYNC_RST_REF), .Y(n9) );
  INVX4M U8 ( .A(n7), .Y(n6) );
  INVX2M U9 ( .A(SCAN_SYNC_RST_UART), .Y(n7) );
  BUFX2M U10 ( .A(test_mode), .Y(n3) );
  BUFX2M U11 ( .A(UART_RX_IN), .Y(n2) );
  DLY1X1M U17 ( .A(SO[0]), .Y(framing_error) );
  INVXLM U18 ( .A(n40), .Y(n28) );
  INVXLM U19 ( .A(n28), .Y(n29) );
  INVXLM U20 ( .A(n28), .Y(n30) );
  INVXLM U21 ( .A(n42), .Y(n31) );
  INVXLM U22 ( .A(n31), .Y(n32) );
  INVXLM U23 ( .A(n31), .Y(n33) );
  DLY1X1M U24 ( .A(n36), .Y(n34) );
  INVXLM U25 ( .A(n41), .Y(n35) );
  INVXLM U26 ( .A(n35), .Y(n36) );
  INVXLM U27 ( .A(n35), .Y(n37) );
  INVXLM U28 ( .A(n35), .Y(n38) );
  INVXLM U29 ( .A(SE), .Y(n39) );
  INVXLM U30 ( .A(n39), .Y(n40) );
  INVXLM U31 ( .A(n39), .Y(n41) );
  INVXLM U32 ( .A(n39), .Y(n42) );
  INVXLM U33 ( .A(n39), .Y(n43) );
endmodule

