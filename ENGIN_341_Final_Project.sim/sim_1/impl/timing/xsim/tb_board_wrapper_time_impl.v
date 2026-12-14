// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2025.2 (win64) Build 6299465 Fri Nov 14 19:35:11 GMT 2025
// Date        : Sun Dec 13 19:56:19 2026
// Host        : thinkpadp1gen4 running 64-bit major release  (build 9200)
// Command     : write_verilog -mode timesim -nolib -sdf_anno true -force -file
//               {C:/Users/ivanv/Documents/School/2026_Fall/ENGIN_341_Advanced_Digital_Design/Final
//               Project/ENGIN_341_Final_Project/ENGIN_341_Final_Project.sim/sim_1/impl/timing/xsim/tb_board_wrapper_time_impl.v}
// Design      : board_wrapper
// Purpose     : This verilog netlist is a timing simulation representation of the design and should not be modified or
//               synthesized. Please ensure that this netlist is used with the corresponding SDF file.
// Device      : xc7z010clg400-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps
`define XIL_TIMING

module RAM128X1D_UNIQ_BASE_
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD61
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD62
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD63
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD64
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD65
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD66
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD67
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD68
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD69
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD70
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD71
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD72
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD73
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD74
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module RAM128X1D_HD75
   (DPO,
    SPO,
    A,
    D,
    DPRA,
    WCLK,
    WE);
  output DPO;
  output SPO;
  input [6:0]A;
  input D;
  input [6:0]DPRA;
  input WCLK;
  input WE;

  wire A0;
  wire A1;
  wire A2;
  wire A3;
  wire A4;
  wire A5;
  wire A6;
  wire D;
  wire DPO;
  wire DPO0;
  wire DPO1;
  wire DPRA0;
  wire DPRA1;
  wire DPRA2;
  wire DPRA3;
  wire DPRA4;
  wire DPRA5;
  wire DPRA6;
  wire SPO;
  wire SPO0;
  wire SPO1;
  wire WCLK;
  wire WE;
  wire \NLW_DP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_DP.LOW_WADR7_UNCONNECTED ;
  wire \NLW_SP.HIGH_WADR7_UNCONNECTED ;
  wire \NLW_SP.LOW_WADR7_UNCONNECTED ;

  assign A0 = A[0];
  assign A1 = A[1];
  assign A2 = A[2];
  assign A3 = A[3];
  assign A4 = A[4];
  assign A5 = A[5];
  assign A6 = A[6];
  assign DPRA0 = DPRA[0];
  assign DPRA1 = DPRA[1];
  assign DPRA2 = DPRA[2];
  assign DPRA3 = DPRA[3];
  assign DPRA4 = DPRA[4];
  assign DPRA5 = DPRA[5];
  assign DPRA6 = DPRA[6];
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \DP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(DPO1),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \DP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(DPO0),
        .RADR0(DPRA0),
        .RADR1(DPRA1),
        .RADR2(DPRA2),
        .RADR3(DPRA3),
        .RADR4(DPRA4),
        .RADR5(DPRA5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_DP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
  MUXF7 \F7.DP 
       (.I0(DPO0),
        .I1(DPO1),
        .O(DPO),
        .S(DPRA6));
  MUXF7 \F7.SP 
       (.I0(SPO0),
        .I1(SPO1),
        .O(SPO),
        .S(A6));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b11)) 
    \SP.HIGH 
       (.CLK(WCLK),
        .I(D),
        .O(SPO1),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.HIGH_WADR7_UNCONNECTED ),
        .WE(WE));
  RAMD64E #(
    .INIT(64'h0000000000000000),
    .IS_CLK_INVERTED(1'b0),
    .RAM_ADDRESS_MASK(2'b10),
    .RAM_ADDRESS_SPACE(2'b10)) 
    \SP.LOW 
       (.CLK(WCLK),
        .I(D),
        .O(SPO0),
        .RADR0(A0),
        .RADR1(A1),
        .RADR2(A2),
        .RADR3(A3),
        .RADR4(A4),
        .RADR5(A5),
        .WADR0(A0),
        .WADR1(A1),
        .WADR2(A2),
        .WADR3(A3),
        .WADR4(A4),
        .WADR5(A5),
        .WADR6(A6),
        .WADR7(\NLW_SP.LOW_WADR7_UNCONNECTED ),
        .WE(WE));
endmodule

module alu
   (data1,
    CO,
    \b_reg[15] ,
    Q,
    S,
    words_reg_0_127_0_0_i_19,
    \registers[0][8]_i_3 ,
    \registers[0][12]_i_3 ,
    DI,
    \result0_inferred__4/i__carry__0_0 ,
    words_reg_0_127_0_0_i_11,
    words_reg_0_127_0_0_i_11_0,
    equal0_carry__0_0,
    \pc[7]_i_4 );
  output [15:0]data1;
  output [0:0]CO;
  output [0:0]\b_reg[15] ;
  input [14:0]Q;
  input [3:0]S;
  input [3:0]words_reg_0_127_0_0_i_19;
  input [3:0]\registers[0][8]_i_3 ;
  input [3:0]\registers[0][12]_i_3 ;
  input [3:0]DI;
  input [3:0]\result0_inferred__4/i__carry__0_0 ;
  input [3:0]words_reg_0_127_0_0_i_11;
  input [3:0]words_reg_0_127_0_0_i_11_0;
  input [3:0]equal0_carry__0_0;
  input [1:0]\pc[7]_i_4 ;

  wire [0:0]CO;
  wire [3:0]DI;
  wire [14:0]Q;
  wire [3:0]S;
  wire [0:0]\b_reg[15] ;
  wire [15:0]data1;
  wire [3:0]equal0_carry__0_0;
  wire equal0_carry_n_0;
  wire [1:0]\pc[7]_i_4 ;
  wire [3:0]\registers[0][12]_i_3 ;
  wire [3:0]\registers[0][8]_i_3 ;
  wire \result0_inferred__0/i__carry__0_n_0 ;
  wire \result0_inferred__0/i__carry__1_n_0 ;
  wire \result0_inferred__0/i__carry_n_0 ;
  wire [3:0]\result0_inferred__4/i__carry__0_0 ;
  wire \result0_inferred__4/i__carry_n_0 ;
  wire [3:0]words_reg_0_127_0_0_i_11;
  wire [3:0]words_reg_0_127_0_0_i_11_0;
  wire [3:0]words_reg_0_127_0_0_i_19;
  wire [2:0]NLW_equal0_carry_CO_UNCONNECTED;
  wire [3:0]NLW_equal0_carry_O_UNCONNECTED;
  wire [3:0]NLW_equal0_carry__0_CO_UNCONNECTED;
  wire [3:0]NLW_equal0_carry__0_O_UNCONNECTED;
  wire [2:0]\NLW_result0_inferred__0/i__carry_CO_UNCONNECTED ;
  wire [2:0]\NLW_result0_inferred__0/i__carry__0_CO_UNCONNECTED ;
  wire [2:0]\NLW_result0_inferred__0/i__carry__1_CO_UNCONNECTED ;
  wire [3:0]\NLW_result0_inferred__0/i__carry__2_CO_UNCONNECTED ;
  wire [2:0]\NLW_result0_inferred__4/i__carry_CO_UNCONNECTED ;
  wire [3:0]\NLW_result0_inferred__4/i__carry_O_UNCONNECTED ;
  wire [2:0]\NLW_result0_inferred__4/i__carry__0_CO_UNCONNECTED ;
  wire [3:0]\NLW_result0_inferred__4/i__carry__0_O_UNCONNECTED ;

  CARRY4 equal0_carry
       (.CI(1'b0),
        .CO({equal0_carry_n_0,NLW_equal0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b1),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_equal0_carry_O_UNCONNECTED[3:0]),
        .S(equal0_carry__0_0));
  CARRY4 equal0_carry__0
       (.CI(equal0_carry_n_0),
        .CO({NLW_equal0_carry__0_CO_UNCONNECTED[3:2],\b_reg[15] ,NLW_equal0_carry__0_CO_UNCONNECTED[0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(NLW_equal0_carry__0_O_UNCONNECTED[3:0]),
        .S({1'b0,1'b0,\pc[7]_i_4 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \result0_inferred__0/i__carry 
       (.CI(1'b0),
        .CO({\result0_inferred__0/i__carry_n_0 ,\NLW_result0_inferred__0/i__carry_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b1),
        .DI(Q[3:0]),
        .O(data1[3:0]),
        .S(S));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \result0_inferred__0/i__carry__0 
       (.CI(\result0_inferred__0/i__carry_n_0 ),
        .CO({\result0_inferred__0/i__carry__0_n_0 ,\NLW_result0_inferred__0/i__carry__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(data1[7:4]),
        .S(words_reg_0_127_0_0_i_19));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \result0_inferred__0/i__carry__1 
       (.CI(\result0_inferred__0/i__carry__0_n_0 ),
        .CO({\result0_inferred__0/i__carry__1_n_0 ,\NLW_result0_inferred__0/i__carry__1_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O(data1[11:8]),
        .S(\registers[0][8]_i_3 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \result0_inferred__0/i__carry__2 
       (.CI(\result0_inferred__0/i__carry__1_n_0 ),
        .CO(\NLW_result0_inferred__0/i__carry__2_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,Q[14:12]}),
        .O(data1[15:12]),
        .S(\registers[0][12]_i_3 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \result0_inferred__4/i__carry 
       (.CI(1'b0),
        .CO({\result0_inferred__4/i__carry_n_0 ,\NLW_result0_inferred__4/i__carry_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(DI),
        .O(\NLW_result0_inferred__4/i__carry_O_UNCONNECTED [3:0]),
        .S(\result0_inferred__4/i__carry__0_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY4 \result0_inferred__4/i__carry__0 
       (.CI(\result0_inferred__4/i__carry_n_0 ),
        .CO({CO,\NLW_result0_inferred__4/i__carry__0_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(words_reg_0_127_0_0_i_11),
        .O(\NLW_result0_inferred__4/i__carry__0_O_UNCONNECTED [3:0]),
        .S(words_reg_0_127_0_0_i_11_0));
endmodule

(* ECO_CHECKSUM = "5f3a0a5" *) (* debounce_cycles = "1250000" *) (* display_digit_cycles = "125000" *) 
(* run_period_cycles = "12500000" *) 
(* NotValidForBitStream *)
(* \DesignAttr:ENABLE_NOC_NETLIST_VIEW  *) 
(* \DesignAttr:ENABLE_AIE_NETLIST_VIEW  *) 
module board_wrapper
   (CLK,
    BTN,
    SW,
    B,
    LED,
    SEG_OUT,
    CATHODE);
  input CLK;
  input [3:0]BTN;
  input [3:0]SW;
  input [3:0]B;
  output [3:0]LED;
  output [6:0]SEG_OUT;
  output CATHODE;

  wire [3:0]B;
  wire [3:0]BTN;
  wire [3:0]BTN_IBUF;
  wire [2:0]B_IBUF;
  wire CATHODE;
  wire CATHODE_OBUF;
  wire CLK;
  wire CLK_IBUF;
  wire CLK_IBUF_BUFG;
  wire [3:0]LED;
  wire [3:0]LED_OBUF;
  wire [6:0]SEG_OUT;
  wire [6:0]SEG_OUT_OBUF;
  wire [3:0]SW;
  wire [3:0]SW_IBUF;
  wire address_btn_n_1;
  wire address_button;
  (* async_reg = "true" *) wire [2:0]b_meta;
  (* async_reg = "true" *) wire [2:0]b_sync;
  wire cpu_reset;
  wire [23:1]data0;
  wire datapath_enable;
  wire display_n_1;
  wire pc_write;
  wire processor_n_0;
  wire processor_n_1;
  wire processor_n_11;
  wire processor_n_12;
  wire processor_n_13;
  wire processor_n_2;
  wire reset_btn_n_2;
  wire reset_pulse;
  wire [23:0]run_count;
  wire \run_count[23]_i_10_n_0 ;
  wire \run_count[23]_i_4_n_0 ;
  wire \run_count[23]_i_5_n_0 ;
  wire \run_count[23]_i_6_n_0 ;
  wire \run_count[23]_i_7_n_0 ;
  wire \run_count[23]_i_8_n_0 ;
  wire \run_count[23]_i_9_n_0 ;
  wire \run_count_reg[12]_i_2_n_0 ;
  wire \run_count_reg[16]_i_2_n_0 ;
  wire \run_count_reg[20]_i_2_n_0 ;
  wire \run_count_reg[4]_i_2_n_0 ;
  wire \run_count_reg[8]_i_2_n_0 ;
  wire \run_count_reg_n_0_[0] ;
  wire \run_count_reg_n_0_[10] ;
  wire \run_count_reg_n_0_[11] ;
  wire \run_count_reg_n_0_[12] ;
  wire \run_count_reg_n_0_[13] ;
  wire \run_count_reg_n_0_[14] ;
  wire \run_count_reg_n_0_[15] ;
  wire \run_count_reg_n_0_[16] ;
  wire \run_count_reg_n_0_[17] ;
  wire \run_count_reg_n_0_[18] ;
  wire \run_count_reg_n_0_[19] ;
  wire \run_count_reg_n_0_[1] ;
  wire \run_count_reg_n_0_[20] ;
  wire \run_count_reg_n_0_[21] ;
  wire \run_count_reg_n_0_[22] ;
  wire \run_count_reg_n_0_[23] ;
  wire \run_count_reg_n_0_[2] ;
  wire \run_count_reg_n_0_[3] ;
  wire \run_count_reg_n_0_[4] ;
  wire \run_count_reg_n_0_[5] ;
  wire \run_count_reg_n_0_[6] ;
  wire \run_count_reg_n_0_[7] ;
  wire \run_count_reg_n_0_[8] ;
  wire \run_count_reg_n_0_[9] ;
  wire start_btn_n_0;
  wire start_btn_n_2;
  wire start_btn_n_3;
  wire start_pulse;
  wire started;
  (* async_reg = "true" *) wire [3:0]sw_meta;
  (* async_reg = "true" *) wire [3:0]sw_sync;
  wire [2:0]\NLW_run_count_reg[12]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_run_count_reg[16]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_run_count_reg[20]_i_2_CO_UNCONNECTED ;
  wire [3:0]\NLW_run_count_reg[23]_i_3_CO_UNCONNECTED ;
  wire [3:3]\NLW_run_count_reg[23]_i_3_O_UNCONNECTED ;
  wire [2:0]\NLW_run_count_reg[4]_i_2_CO_UNCONNECTED ;
  wire [2:0]\NLW_run_count_reg[8]_i_2_CO_UNCONNECTED ;

initial begin
 $sdf_annotate("tb_board_wrapper_time_impl.sdf",,,,"tool_control");
end
  IBUF \BTN_IBUF[0]_inst 
       (.I(BTN[0]),
        .O(BTN_IBUF[0]));
  IBUF \BTN_IBUF[1]_inst 
       (.I(BTN[1]),
        .O(BTN_IBUF[1]));
  IBUF \BTN_IBUF[2]_inst 
       (.I(BTN[2]),
        .O(BTN_IBUF[2]));
  IBUF \BTN_IBUF[3]_inst 
       (.I(BTN[3]),
        .O(BTN_IBUF[3]));
  IBUF \B_IBUF[0]_inst 
       (.I(B[0]),
        .O(B_IBUF[0]));
  IBUF \B_IBUF[1]_inst 
       (.I(B[1]),
        .O(B_IBUF[1]));
  IBUF \B_IBUF[2]_inst 
       (.I(B[2]),
        .O(B_IBUF[2]));
  OBUF CATHODE_OBUF_inst
       (.I(CATHODE_OBUF),
        .O(CATHODE));
  BUFG CLK_IBUF_BUFG_inst
       (.I(CLK_IBUF),
        .O(CLK_IBUF_BUFG));
  IBUF CLK_IBUF_inst
       (.I(CLK),
        .O(CLK_IBUF));
  OBUF \LED_OBUF[0]_inst 
       (.I(LED_OBUF[0]),
        .O(LED[0]));
  OBUF \LED_OBUF[1]_inst 
       (.I(b_sync[2]),
        .O(LED[1]));
  OBUF \LED_OBUF[2]_inst 
       (.I(LED_OBUF[2]),
        .O(LED[2]));
  OBUF \LED_OBUF[3]_inst 
       (.I(LED_OBUF[3]),
        .O(LED[3]));
  OBUF \SEG_OUT_OBUF[0]_inst 
       (.I(SEG_OUT_OBUF[0]),
        .O(SEG_OUT[0]));
  OBUF \SEG_OUT_OBUF[1]_inst 
       (.I(SEG_OUT_OBUF[1]),
        .O(SEG_OUT[1]));
  OBUF \SEG_OUT_OBUF[2]_inst 
       (.I(SEG_OUT_OBUF[2]),
        .O(SEG_OUT[2]));
  OBUF \SEG_OUT_OBUF[3]_inst 
       (.I(SEG_OUT_OBUF[3]),
        .O(SEG_OUT[3]));
  OBUF \SEG_OUT_OBUF[4]_inst 
       (.I(SEG_OUT_OBUF[4]),
        .O(SEG_OUT[4]));
  OBUF \SEG_OUT_OBUF[5]_inst 
       (.I(SEG_OUT_OBUF[5]),
        .O(SEG_OUT[5]));
  OBUF \SEG_OUT_OBUF[6]_inst 
       (.I(SEG_OUT_OBUF[6]),
        .O(SEG_OUT[6]));
  IBUF \SW_IBUF[0]_inst 
       (.I(SW[0]),
        .O(SW_IBUF[0]));
  IBUF \SW_IBUF[1]_inst 
       (.I(SW[1]),
        .O(SW_IBUF[1]));
  IBUF \SW_IBUF[2]_inst 
       (.I(SW[2]),
        .O(SW_IBUF[2]));
  IBUF \SW_IBUF[3]_inst 
       (.I(SW[3]),
        .O(SW_IBUF[3]));
  button_debounce address_btn
       (.CLK_IBUF_BUFG(CLK_IBUF_BUFG),
        .Q(processor_n_2),
        .address_button(address_button),
        .cpu_reset(cpu_reset),
        .in0(BTN_IBUF[0]),
        .stable_button_reg_0(address_btn_n_1));
  initial assign \b_meta_reg[0] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \b_meta_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[0]),
        .Q(b_meta[0]),
        .R(1'b0));
  initial assign \b_meta_reg[1] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \b_meta_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[1]),
        .Q(b_meta[1]),
        .R(1'b0));
  initial assign \b_meta_reg[2] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \b_meta_reg[2] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(B_IBUF[2]),
        .Q(b_meta[2]),
        .R(1'b0));
  initial assign \b_sync_reg[0] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \b_sync_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(b_meta[0]),
        .Q(b_sync[0]),
        .R(1'b0));
  initial assign \b_sync_reg[1] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \b_sync_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(b_meta[1]),
        .Q(b_sync[1]),
        .R(1'b0));
  initial assign \b_sync_reg[2] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \b_sync_reg[2] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(b_meta[2]),
        .Q(b_sync[2]),
        .R(1'b0));
  hex_display display
       (.CATHODE_OBUF(CATHODE_OBUF),
        .CLK_IBUF_BUFG(CLK_IBUF_BUFG),
        .Q(processor_n_2),
        .address_button(address_button),
        .cpu_reset(cpu_reset),
        .digit_select_reg_0(display_n_1),
        .out(sw_sync[0]));
  cpu processor
       (.CATHODE_OBUF(CATHODE_OBUF),
        .CLK(CLK_IBUF_BUFG),
        .E(pc_write),
        .\FSM_onehot_state_reg[4] (processor_n_0),
        .LED_OBUF(LED_OBUF[0]),
        .Q(processor_n_2),
        .SEG_OUT_OBUF(SEG_OUT_OBUF),
        .\SEG_OUT_OBUF[1]_inst_i_1 (address_btn_n_1),
        .\SEG_OUT_OBUF[6]_inst_i_1 (display_n_1),
        .\a_reg[0] ({\run_count_reg_n_0_[23] ,\run_count_reg_n_0_[22] ,\run_count_reg_n_0_[21] ,\run_count_reg_n_0_[20] ,\run_count_reg_n_0_[19] ,\run_count_reg_n_0_[18] ,\run_count_reg_n_0_[17] ,\run_count_reg_n_0_[16] ,\run_count_reg_n_0_[15] ,\run_count_reg_n_0_[14] ,\run_count_reg_n_0_[13] ,\run_count_reg_n_0_[12] ,\run_count_reg_n_0_[11] ,\run_count_reg_n_0_[10] ,\run_count_reg_n_0_[9] ,\run_count_reg_n_0_[8] ,\run_count_reg_n_0_[7] ,\run_count_reg_n_0_[6] ,\run_count_reg_n_0_[5] ,\run_count_reg_n_0_[4] ,\run_count_reg_n_0_[3] ,\run_count_reg_n_0_[2] ,\run_count_reg_n_0_[1] ,\run_count_reg_n_0_[0] }),
        .address_button(address_button),
        .cpu_reset(cpu_reset),
        .datapath_enable(datapath_enable),
        .\ir_reg[12] (processor_n_1),
        .\ir_reg[15] (LED_OBUF[3:2]),
        .out(sw_sync),
        .\run_count_reg[0] (processor_n_11),
        .\run_count_reg[6] (processor_n_13),
        .\run_count_reg[8] (processor_n_12),
        .started(started));
  button_debounce_0 reset_btn
       (.CLK(CLK_IBUF_BUFG),
        .Q(processor_n_2),
        .SR(reset_btn_n_2),
        .button_in(BTN_IBUF[2]),
        .cpu_reset(cpu_reset),
        .out(b_sync[2]),
        .pressed(reset_pulse),
        .\registers_reg[7][0] (start_pulse),
        .started(started));
  LUT1 #(
    .INIT(2'h1)) 
    \run_count[0]_i_1 
       (.I0(\run_count_reg_n_0_[0] ),
        .O(run_count[0]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[10]_i_1 
       (.I0(data0[10]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[10]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[11]_i_1 
       (.I0(data0[11]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[11]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[12]_i_1 
       (.I0(data0[12]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[12]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[13]_i_1 
       (.I0(data0[13]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[13]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[14]_i_1 
       (.I0(data0[14]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[14]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[15]_i_1 
       (.I0(data0[15]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[15]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[16]_i_1 
       (.I0(data0[16]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[16]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[17]_i_1 
       (.I0(data0[17]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[17]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[18]_i_1 
       (.I0(data0[18]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[18]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[19]_i_1 
       (.I0(data0[19]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[19]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[1]_i_1 
       (.I0(data0[1]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[1]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[20]_i_1 
       (.I0(data0[20]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[20]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[21]_i_1 
       (.I0(data0[21]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[21]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[22]_i_1 
       (.I0(data0[22]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[22]));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \run_count[23]_i_10 
       (.I0(\run_count_reg_n_0_[5] ),
        .I1(\run_count_reg_n_0_[7] ),
        .I2(\run_count_reg_n_0_[6] ),
        .I3(\run_count_reg_n_0_[22] ),
        .O(\run_count[23]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[23]_i_2 
       (.I0(data0[23]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[23]));
  LUT6 #(
    .INIT(64'h0004000000000000)) 
    \run_count[23]_i_4 
       (.I0(\run_count[23]_i_5_n_0 ),
        .I1(\run_count[23]_i_6_n_0 ),
        .I2(\run_count[23]_i_7_n_0 ),
        .I3(\run_count[23]_i_8_n_0 ),
        .I4(\run_count_reg_n_0_[17] ),
        .I5(\run_count_reg_n_0_[0] ),
        .O(\run_count[23]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFF7FFF)) 
    \run_count[23]_i_5 
       (.I0(\run_count_reg_n_0_[3] ),
        .I1(\run_count_reg_n_0_[2] ),
        .I2(\run_count_reg_n_0_[10] ),
        .I3(\run_count_reg_n_0_[11] ),
        .I4(\run_count[23]_i_9_n_0 ),
        .O(\run_count[23]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \run_count[23]_i_6 
       (.I0(\run_count_reg_n_0_[8] ),
        .I1(\run_count_reg_n_0_[9] ),
        .I2(\run_count_reg_n_0_[16] ),
        .I3(\run_count_reg_n_0_[14] ),
        .I4(\run_count[23]_i_10_n_0 ),
        .O(\run_count[23]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \run_count[23]_i_7 
       (.I0(\run_count_reg_n_0_[21] ),
        .I1(\run_count_reg_n_0_[20] ),
        .I2(\run_count_reg_n_0_[4] ),
        .I3(\run_count_reg_n_0_[23] ),
        .O(\run_count[23]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \run_count[23]_i_8 
       (.I0(\run_count_reg_n_0_[18] ),
        .I1(\run_count_reg_n_0_[19] ),
        .O(\run_count[23]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \run_count[23]_i_9 
       (.I0(\run_count_reg_n_0_[12] ),
        .I1(\run_count_reg_n_0_[13] ),
        .I2(\run_count_reg_n_0_[15] ),
        .I3(\run_count_reg_n_0_[1] ),
        .O(\run_count[23]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[2]_i_1 
       (.I0(data0[2]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[2]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[3]_i_1 
       (.I0(data0[3]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[3]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[4]_i_1 
       (.I0(data0[4]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[4]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[5]_i_1 
       (.I0(data0[5]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[5]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[6]_i_1 
       (.I0(data0[6]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[6]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[7]_i_1 
       (.I0(data0[7]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[7]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[8]_i_1 
       (.I0(data0[8]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[8]));
  LUT2 #(
    .INIT(4'h2)) 
    \run_count[9]_i_1 
       (.I0(data0[9]),
        .I1(\run_count[23]_i_4_n_0 ),
        .O(run_count[9]));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[0]),
        .Q(\run_count_reg_n_0_[0] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[10] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[10]),
        .Q(\run_count_reg_n_0_[10] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[11] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[11]),
        .Q(\run_count_reg_n_0_[11] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[12] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[12]),
        .Q(\run_count_reg_n_0_[12] ),
        .R(reset_btn_n_2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \run_count_reg[12]_i_2 
       (.CI(\run_count_reg[8]_i_2_n_0 ),
        .CO({\run_count_reg[12]_i_2_n_0 ,\NLW_run_count_reg[12]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\run_count_reg_n_0_[12] ,\run_count_reg_n_0_[11] ,\run_count_reg_n_0_[10] ,\run_count_reg_n_0_[9] }));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[13] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[13]),
        .Q(\run_count_reg_n_0_[13] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[14] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[14]),
        .Q(\run_count_reg_n_0_[14] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[15] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[15]),
        .Q(\run_count_reg_n_0_[15] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[16] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[16]),
        .Q(\run_count_reg_n_0_[16] ),
        .R(reset_btn_n_2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \run_count_reg[16]_i_2 
       (.CI(\run_count_reg[12]_i_2_n_0 ),
        .CO({\run_count_reg[16]_i_2_n_0 ,\NLW_run_count_reg[16]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\run_count_reg_n_0_[16] ,\run_count_reg_n_0_[15] ,\run_count_reg_n_0_[14] ,\run_count_reg_n_0_[13] }));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[17] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[17]),
        .Q(\run_count_reg_n_0_[17] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[18] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[18]),
        .Q(\run_count_reg_n_0_[18] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[19] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[19]),
        .Q(\run_count_reg_n_0_[19] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[1]),
        .Q(\run_count_reg_n_0_[1] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[20] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[20]),
        .Q(\run_count_reg_n_0_[20] ),
        .R(reset_btn_n_2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \run_count_reg[20]_i_2 
       (.CI(\run_count_reg[16]_i_2_n_0 ),
        .CO({\run_count_reg[20]_i_2_n_0 ,\NLW_run_count_reg[20]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S({\run_count_reg_n_0_[20] ,\run_count_reg_n_0_[19] ,\run_count_reg_n_0_[18] ,\run_count_reg_n_0_[17] }));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[21] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[21]),
        .Q(\run_count_reg_n_0_[21] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[22] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[22]),
        .Q(\run_count_reg_n_0_[22] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[23] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[23]),
        .Q(\run_count_reg_n_0_[23] ),
        .R(reset_btn_n_2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \run_count_reg[23]_i_3 
       (.CI(\run_count_reg[20]_i_2_n_0 ),
        .CO(\NLW_run_count_reg[23]_i_3_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_run_count_reg[23]_i_3_O_UNCONNECTED [3],data0[23:21]}),
        .S({1'b0,\run_count_reg_n_0_[23] ,\run_count_reg_n_0_[22] ,\run_count_reg_n_0_[21] }));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[2] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[2]),
        .Q(\run_count_reg_n_0_[2] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[3] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[3]),
        .Q(\run_count_reg_n_0_[3] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[4] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[4]),
        .Q(\run_count_reg_n_0_[4] ),
        .R(reset_btn_n_2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \run_count_reg[4]_i_2 
       (.CI(1'b0),
        .CO({\run_count_reg[4]_i_2_n_0 ,\NLW_run_count_reg[4]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(\run_count_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\run_count_reg_n_0_[4] ,\run_count_reg_n_0_[3] ,\run_count_reg_n_0_[2] ,\run_count_reg_n_0_[1] }));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[5] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[5]),
        .Q(\run_count_reg_n_0_[5] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[6] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[6]),
        .Q(\run_count_reg_n_0_[6] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[7] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[7]),
        .Q(\run_count_reg_n_0_[7] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[8] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[8]),
        .Q(\run_count_reg_n_0_[8] ),
        .R(reset_btn_n_2));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \run_count_reg[8]_i_2 
       (.CI(\run_count_reg[4]_i_2_n_0 ),
        .CO({\run_count_reg[8]_i_2_n_0 ,\NLW_run_count_reg[8]_i_2_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\run_count_reg_n_0_[8] ,\run_count_reg_n_0_[7] ,\run_count_reg_n_0_[6] ,\run_count_reg_n_0_[5] }));
  FDRE #(
    .INIT(1'b0)) 
    \run_count_reg[9] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(run_count[9]),
        .Q(\run_count_reg_n_0_[9] ),
        .R(reset_btn_n_2));
  FDRE #(
    .INIT(1'b0)) 
    \selected_program_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(start_btn_n_2),
        .Q(LED_OBUF[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \selected_program_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(start_btn_n_0),
        .Q(LED_OBUF[3]),
        .R(1'b0));
  button_debounce_1 start_btn
       (.CLK(CLK_IBUF_BUFG),
        .\b_sync_reg[0] (start_btn_n_2),
        .\b_sync_reg[1] (start_btn_n_0),
        .button_in(BTN_IBUF[3]),
        .out(b_sync[1:0]),
        .pressed(start_pulse),
        .\selected_program_reg[1] (reset_pulse),
        .\selected_program_reg[1]_0 (LED_OBUF[3:2]),
        .started(started),
        .started_reg(start_btn_n_3));
  FDRE #(
    .INIT(1'b0)) 
    started_reg
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(start_btn_n_3),
        .Q(started),
        .R(1'b0));
  button_debounce_2 step_btn
       (.CLK(CLK_IBUF_BUFG),
        .E(pc_write),
        .\a_reg[0] (processor_n_13),
        .\a_reg[0]_0 (processor_n_11),
        .\a_reg[0]_1 (processor_n_12),
        .\a_reg[0]_2 (processor_n_0),
        .button_in(BTN_IBUF[1]),
        .datapath_enable(datapath_enable),
        .out(b_sync[2]),
        .\pc_reg[7] (processor_n_1));
  initial assign \sw_meta_reg[0] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_meta_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(SW_IBUF[0]),
        .Q(sw_meta[0]),
        .R(1'b0));
  initial assign \sw_meta_reg[1] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_meta_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(SW_IBUF[1]),
        .Q(sw_meta[1]),
        .R(1'b0));
  initial assign \sw_meta_reg[2] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_meta_reg[2] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(SW_IBUF[2]),
        .Q(sw_meta[2]),
        .R(1'b0));
  initial assign \sw_meta_reg[3] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_meta_reg[3] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(SW_IBUF[3]),
        .Q(sw_meta[3]),
        .R(1'b0));
  initial assign \sw_sync_reg[0] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_sync_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(sw_meta[0]),
        .Q(sw_sync[0]),
        .R(1'b0));
  initial assign \sw_sync_reg[1] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_sync_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(sw_meta[1]),
        .Q(sw_sync[1]),
        .R(1'b0));
  initial assign \sw_sync_reg[2] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_sync_reg[2] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(sw_meta[2]),
        .Q(sw_sync[2]),
        .R(1'b0));
  initial assign \sw_sync_reg[3] .notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    \sw_sync_reg[3] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(sw_meta[3]),
        .Q(sw_sync[3]),
        .R(1'b0));
endmodule

module button_debounce
   (address_button,
    stable_button_reg_0,
    in0,
    CLK_IBUF_BUFG,
    cpu_reset,
    Q);
  output address_button;
  output stable_button_reg_0;
  input in0;
  input CLK_IBUF_BUFG;
  input cpu_reset;
  input [0:0]Q;

  wire CLK_IBUF_BUFG;
  wire [0:0]Q;
  wire address_button;
  wire [20:0]count;
  wire count0_carry__0_n_0;
  wire count0_carry__1_n_0;
  wire count0_carry__2_n_0;
  wire count0_carry_n_0;
  wire \count[20]_i_1__2_n_0 ;
  wire \count[20]_i_3__2_n_0 ;
  wire \count[20]_i_4__2_n_0 ;
  wire \count[20]_i_5__2_n_0 ;
  wire \count[20]_i_6__2_n_0 ;
  wire \count[20]_i_7__2_n_0 ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[10] ;
  wire \count_reg_n_0_[11] ;
  wire \count_reg_n_0_[12] ;
  wire \count_reg_n_0_[13] ;
  wire \count_reg_n_0_[14] ;
  wire \count_reg_n_0_[15] ;
  wire \count_reg_n_0_[16] ;
  wire \count_reg_n_0_[17] ;
  wire \count_reg_n_0_[18] ;
  wire \count_reg_n_0_[19] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[20] ;
  wire \count_reg_n_0_[2] ;
  wire \count_reg_n_0_[3] ;
  wire \count_reg_n_0_[4] ;
  wire \count_reg_n_0_[5] ;
  wire \count_reg_n_0_[6] ;
  wire \count_reg_n_0_[7] ;
  wire \count_reg_n_0_[8] ;
  wire \count_reg_n_0_[9] ;
  wire cpu_reset;
  wire [20:1]data0;
  wire in0;
  wire stable_button_i_1__2_n_0;
  wire stable_button_reg_0;
  (* async_reg = "true" *) wire sync1;
  (* async_reg = "true" *) wire sync2;
  wire [2:0]NLW_count0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_count0_carry__3_CO_UNCONNECTED;

  LUT3 #(
    .INIT(8'h20)) 
    \SEG_OUT_OBUF[6]_inst_i_15 
       (.I0(address_button),
        .I1(cpu_reset),
        .I2(Q),
        .O(stable_button_reg_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry
       (.CI(1'b0),
        .CO({count0_carry_n_0,NLW_count0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\count_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\count_reg_n_0_[4] ,\count_reg_n_0_[3] ,\count_reg_n_0_[2] ,\count_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__0
       (.CI(count0_carry_n_0),
        .CO({count0_carry__0_n_0,NLW_count0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\count_reg_n_0_[8] ,\count_reg_n_0_[7] ,\count_reg_n_0_[6] ,\count_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__1
       (.CI(count0_carry__0_n_0),
        .CO({count0_carry__1_n_0,NLW_count0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\count_reg_n_0_[12] ,\count_reg_n_0_[11] ,\count_reg_n_0_[10] ,\count_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__2
       (.CI(count0_carry__1_n_0),
        .CO({count0_carry__2_n_0,NLW_count0_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\count_reg_n_0_[16] ,\count_reg_n_0_[15] ,\count_reg_n_0_[14] ,\count_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__3
       (.CI(count0_carry__2_n_0),
        .CO(NLW_count0_carry__3_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S({\count_reg_n_0_[20] ,\count_reg_n_0_[19] ,\count_reg_n_0_[18] ,\count_reg_n_0_[17] }));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1__2 
       (.I0(\count_reg_n_0_[0] ),
        .O(count[0]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[10]_i_1__2 
       (.I0(data0[10]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[10]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[11]_i_1__2 
       (.I0(data0[11]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[11]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[12]_i_1__2 
       (.I0(data0[12]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[12]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[13]_i_1__2 
       (.I0(data0[13]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[13]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[14]_i_1__2 
       (.I0(data0[14]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[14]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[15]_i_1__2 
       (.I0(data0[15]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[15]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[16]_i_1__2 
       (.I0(data0[16]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[16]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[17]_i_1__2 
       (.I0(data0[17]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[17]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[18]_i_1__2 
       (.I0(data0[18]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[18]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[19]_i_1__2 
       (.I0(data0[19]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[19]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[1]_i_1__2 
       (.I0(data0[1]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[1]));
  LUT2 #(
    .INIT(4'h9)) 
    \count[20]_i_1__2 
       (.I0(sync2),
        .I1(address_button),
        .O(\count[20]_i_1__2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \count[20]_i_2__2 
       (.I0(data0[20]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[20]));
  LUT6 #(
    .INIT(64'h0000000000000020)) 
    \count[20]_i_3__2 
       (.I0(\count[20]_i_4__2_n_0 ),
        .I1(\count_reg_n_0_[18] ),
        .I2(\count_reg_n_0_[7] ),
        .I3(\count_reg_n_0_[10] ),
        .I4(\count[20]_i_5__2_n_0 ),
        .I5(\count[20]_i_6__2_n_0 ),
        .O(\count[20]_i_3__2_n_0 ));
  LUT6 #(
    .INIT(64'h0000080000000000)) 
    \count[20]_i_4__2 
       (.I0(\count_reg_n_0_[17] ),
        .I1(\count_reg_n_0_[0] ),
        .I2(\count_reg_n_0_[8] ),
        .I3(\count_reg_n_0_[9] ),
        .I4(\count_reg_n_0_[19] ),
        .I5(\count_reg_n_0_[2] ),
        .O(\count[20]_i_4__2_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_5__2 
       (.I0(\count_reg_n_0_[12] ),
        .I1(\count_reg_n_0_[4] ),
        .I2(\count_reg_n_0_[6] ),
        .I3(\count_reg_n_0_[5] ),
        .O(\count[20]_i_5__2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFEFFF)) 
    \count[20]_i_6__2 
       (.I0(\count_reg_n_0_[13] ),
        .I1(\count_reg_n_0_[11] ),
        .I2(\count_reg_n_0_[3] ),
        .I3(\count_reg_n_0_[1] ),
        .I4(\count[20]_i_7__2_n_0 ),
        .O(\count[20]_i_6__2_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_7__2 
       (.I0(\count_reg_n_0_[20] ),
        .I1(\count_reg_n_0_[14] ),
        .I2(\count_reg_n_0_[16] ),
        .I3(\count_reg_n_0_[15] ),
        .O(\count[20]_i_7__2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \count[2]_i_1__2 
       (.I0(data0[2]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[2]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[3]_i_1__2 
       (.I0(data0[3]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[3]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[4]_i_1__2 
       (.I0(data0[4]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[4]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[5]_i_1__2 
       (.I0(data0[5]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[5]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[6]_i_1__2 
       (.I0(data0[6]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[6]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[7]_i_1__2 
       (.I0(data0[7]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[7]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[8]_i_1__2 
       (.I0(data0[8]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[8]));
  LUT2 #(
    .INIT(4'h2)) 
    \count[9]_i_1__2 
       (.I0(data0[9]),
        .I1(\count[20]_i_3__2_n_0 ),
        .O(count[9]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[0]),
        .Q(\count_reg_n_0_[0] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[10]),
        .Q(\count_reg_n_0_[10] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[11]),
        .Q(\count_reg_n_0_[11] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[12]),
        .Q(\count_reg_n_0_[12] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[13]),
        .Q(\count_reg_n_0_[13] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[14]),
        .Q(\count_reg_n_0_[14] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[15]),
        .Q(\count_reg_n_0_[15] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[16]),
        .Q(\count_reg_n_0_[16] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[17] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[17]),
        .Q(\count_reg_n_0_[17] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[18] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[18]),
        .Q(\count_reg_n_0_[18] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[19] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[19]),
        .Q(\count_reg_n_0_[19] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[1]),
        .Q(\count_reg_n_0_[1] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[20] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[20]),
        .Q(\count_reg_n_0_[20] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[2]),
        .Q(\count_reg_n_0_[2] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[3]),
        .Q(\count_reg_n_0_[3] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[4]),
        .Q(\count_reg_n_0_[4] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[5]),
        .Q(\count_reg_n_0_[5] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[6]),
        .Q(\count_reg_n_0_[6] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[7]),
        .Q(\count_reg_n_0_[7] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[8]),
        .Q(\count_reg_n_0_[8] ),
        .R(\count[20]_i_1__2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count[9]),
        .Q(\count_reg_n_0_[9] ),
        .R(\count[20]_i_1__2_n_0 ));
  LUT3 #(
    .INIT(8'hE4)) 
    stable_button_i_1__2
       (.I0(\count[20]_i_3__2_n_0 ),
        .I1(address_button),
        .I2(sync2),
        .O(stable_button_i_1__2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    stable_button_reg
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(stable_button_i_1__2_n_0),
        .Q(address_button),
        .R(1'b0));
  initial assign sync1_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync1_reg
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(in0),
        .Q(sync1),
        .R(1'b0));
  initial assign sync2_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync2_reg
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(sync1),
        .Q(sync2),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "button_debounce" *) 
module button_debounce_0
   (cpu_reset,
    pressed,
    SR,
    started,
    \registers_reg[7][0] ,
    Q,
    out,
    button_in,
    CLK);
  output cpu_reset;
  output pressed;
  output [0:0]SR;
  input started;
  input \registers_reg[7][0] ;
  input [0:0]Q;
  input [0:0]out;
  input button_in;
  input CLK;

  wire CLK;
  wire [0:0]Q;
  wire [0:0]SR;
  wire button_in;
  wire [20:0]count;
  wire count0_carry__0_n_0;
  wire count0_carry__1_n_0;
  wire count0_carry__2_n_0;
  wire count0_carry_n_0;
  wire \count[20]_i_1__0_n_0 ;
  wire \count[20]_i_3__0_n_0 ;
  wire \count[20]_i_4__0_n_0 ;
  wire \count[20]_i_5__0_n_0 ;
  wire \count[20]_i_6__0_n_0 ;
  wire \count[20]_i_7__0_n_0 ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[10] ;
  wire \count_reg_n_0_[11] ;
  wire \count_reg_n_0_[12] ;
  wire \count_reg_n_0_[13] ;
  wire \count_reg_n_0_[14] ;
  wire \count_reg_n_0_[15] ;
  wire \count_reg_n_0_[16] ;
  wire \count_reg_n_0_[17] ;
  wire \count_reg_n_0_[18] ;
  wire \count_reg_n_0_[19] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[20] ;
  wire \count_reg_n_0_[2] ;
  wire \count_reg_n_0_[3] ;
  wire \count_reg_n_0_[4] ;
  wire \count_reg_n_0_[5] ;
  wire \count_reg_n_0_[6] ;
  wire \count_reg_n_0_[7] ;
  wire \count_reg_n_0_[8] ;
  wire \count_reg_n_0_[9] ;
  wire cpu_reset;
  wire [20:1]data0;
  wire [0:0]out;
  wire pressed;
  wire pressed_i_1__0_n_0;
  wire \registers_reg[7][0] ;
  wire stable_button_i_1__0_n_0;
  wire stable_button_reg_n_0;
  wire started;
  (* async_reg = "true" *) wire sync1;
  (* async_reg = "true" *) wire sync2;
  wire [2:0]NLW_count0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_count0_carry__3_CO_UNCONNECTED;

  LUT3 #(
    .INIT(8'hFB)) 
    \FSM_onehot_state[4]_i_1 
       (.I0(pressed),
        .I1(started),
        .I2(\registers_reg[7][0] ),
        .O(cpu_reset));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry
       (.CI(1'b0),
        .CO({count0_carry_n_0,NLW_count0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\count_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\count_reg_n_0_[4] ,\count_reg_n_0_[3] ,\count_reg_n_0_[2] ,\count_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__0
       (.CI(count0_carry_n_0),
        .CO({count0_carry__0_n_0,NLW_count0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\count_reg_n_0_[8] ,\count_reg_n_0_[7] ,\count_reg_n_0_[6] ,\count_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__1
       (.CI(count0_carry__0_n_0),
        .CO({count0_carry__1_n_0,NLW_count0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\count_reg_n_0_[12] ,\count_reg_n_0_[11] ,\count_reg_n_0_[10] ,\count_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__2
       (.CI(count0_carry__1_n_0),
        .CO({count0_carry__2_n_0,NLW_count0_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\count_reg_n_0_[16] ,\count_reg_n_0_[15] ,\count_reg_n_0_[14] ,\count_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__3
       (.CI(count0_carry__2_n_0),
        .CO(NLW_count0_carry__3_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S({\count_reg_n_0_[20] ,\count_reg_n_0_[19] ,\count_reg_n_0_[18] ,\count_reg_n_0_[17] }));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1__0 
       (.I0(\count_reg_n_0_[0] ),
        .O(count[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[10]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[10]),
        .O(count[10]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[11]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[11]),
        .O(count[11]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[12]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[12]),
        .O(count[12]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[13]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[13]),
        .O(count[13]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[14]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[14]),
        .O(count[14]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[15]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[15]),
        .O(count[15]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[16]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[16]),
        .O(count[16]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[17]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[17]),
        .O(count[17]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[18]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[18]),
        .O(count[18]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[19]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[19]),
        .O(count[19]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[1]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[1]),
        .O(count[1]));
  LUT2 #(
    .INIT(4'h9)) 
    \count[20]_i_1__0 
       (.I0(sync2),
        .I1(stable_button_reg_n_0),
        .O(\count[20]_i_1__0_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \count[20]_i_2__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[20]),
        .O(count[20]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEFFFFF)) 
    \count[20]_i_3__0 
       (.I0(\count[20]_i_4__0_n_0 ),
        .I1(\count[20]_i_5__0_n_0 ),
        .I2(\count_reg_n_0_[3] ),
        .I3(\count_reg_n_0_[4] ),
        .I4(\count_reg_n_0_[6] ),
        .I5(\count_reg_n_0_[5] ),
        .O(\count[20]_i_3__0_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    \count[20]_i_4__0 
       (.I0(\count[20]_i_6__0_n_0 ),
        .I1(\count_reg_n_0_[12] ),
        .I2(\count_reg_n_0_[11] ),
        .I3(\count_reg_n_0_[14] ),
        .I4(\count_reg_n_0_[13] ),
        .I5(\count[20]_i_7__0_n_0 ),
        .O(\count[20]_i_4__0_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_5__0 
       (.I0(\count_reg_n_0_[7] ),
        .I1(\count_reg_n_0_[8] ),
        .I2(\count_reg_n_0_[9] ),
        .I3(\count_reg_n_0_[10] ),
        .O(\count[20]_i_5__0_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_6__0 
       (.I0(\count_reg_n_0_[16] ),
        .I1(\count_reg_n_0_[15] ),
        .I2(\count_reg_n_0_[17] ),
        .I3(\count_reg_n_0_[18] ),
        .O(\count[20]_i_6__0_n_0 ));
  LUT5 #(
    .INIT(32'hDFFFFFFF)) 
    \count[20]_i_7__0 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[19] ),
        .I2(\count_reg_n_0_[20] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\count_reg_n_0_[1] ),
        .O(\count[20]_i_7__0_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \count[2]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[2]),
        .O(count[2]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[3]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[3]),
        .O(count[3]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[4]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[4]),
        .O(count[4]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[5]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[5]),
        .O(count[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[6]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[6]),
        .O(count[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[7]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[7]),
        .O(count[7]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[8]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[8]),
        .O(count[8]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[9]_i_1__0 
       (.I0(\count[20]_i_3__0_n_0 ),
        .I1(data0[9]),
        .O(count[9]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[0]),
        .Q(\count_reg_n_0_[0] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[10]),
        .Q(\count_reg_n_0_[10] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[11]),
        .Q(\count_reg_n_0_[11] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[12]),
        .Q(\count_reg_n_0_[12] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[13]),
        .Q(\count_reg_n_0_[13] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[14]),
        .Q(\count_reg_n_0_[14] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[15]),
        .Q(\count_reg_n_0_[15] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[16]),
        .Q(\count_reg_n_0_[16] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[17] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[17]),
        .Q(\count_reg_n_0_[17] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[18] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[18]),
        .Q(\count_reg_n_0_[18] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[19] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[19]),
        .Q(\count_reg_n_0_[19] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[1]),
        .Q(\count_reg_n_0_[1] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[20] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[20]),
        .Q(\count_reg_n_0_[20] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[2]),
        .Q(\count_reg_n_0_[2] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[3]),
        .Q(\count_reg_n_0_[3] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[4]),
        .Q(\count_reg_n_0_[4] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[5]),
        .Q(\count_reg_n_0_[5] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[6]),
        .Q(\count_reg_n_0_[6] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[7]),
        .Q(\count_reg_n_0_[7] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[8]),
        .Q(\count_reg_n_0_[8] ),
        .R(\count[20]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[9]),
        .Q(\count_reg_n_0_[9] ),
        .R(\count[20]_i_1__0_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    pressed_i_1__0
       (.I0(sync2),
        .I1(\count[20]_i_3__0_n_0 ),
        .O(pressed_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pressed_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_i_1__0_n_0),
        .Q(pressed),
        .R(\count[20]_i_1__0_n_0 ));
  LUT3 #(
    .INIT(8'hEF)) 
    \run_count[23]_i_1 
       (.I0(cpu_reset),
        .I1(Q),
        .I2(out),
        .O(SR));
  LUT3 #(
    .INIT(8'hCA)) 
    stable_button_i_1__0
       (.I0(sync2),
        .I1(stable_button_reg_n_0),
        .I2(\count[20]_i_3__0_n_0 ),
        .O(stable_button_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    stable_button_reg
       (.C(CLK),
        .CE(1'b1),
        .D(stable_button_i_1__0_n_0),
        .Q(stable_button_reg_n_0),
        .R(1'b0));
  initial assign sync1_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync1_reg
       (.C(CLK),
        .CE(1'b1),
        .D(button_in),
        .Q(sync1),
        .R(1'b0));
  initial assign sync2_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync2_reg
       (.C(CLK),
        .CE(1'b1),
        .D(sync1),
        .Q(sync2),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "button_debounce" *) 
module button_debounce_1
   (\b_sync_reg[1] ,
    pressed,
    \b_sync_reg[0] ,
    started_reg,
    out,
    \selected_program_reg[1] ,
    \selected_program_reg[1]_0 ,
    started,
    button_in,
    CLK);
  output \b_sync_reg[1] ;
  output pressed;
  output \b_sync_reg[0] ;
  output started_reg;
  input [1:0]out;
  input \selected_program_reg[1] ;
  input [1:0]\selected_program_reg[1]_0 ;
  input started;
  input button_in;
  input CLK;

  wire CLK;
  wire \b_sync_reg[0] ;
  wire \b_sync_reg[1] ;
  wire button_in;
  wire [20:0]count;
  wire count0_carry__0_n_0;
  wire count0_carry__1_n_0;
  wire count0_carry__2_n_0;
  wire count0_carry_n_0;
  wire \count[20]_i_1__1_n_0 ;
  wire \count[20]_i_3__1_n_0 ;
  wire \count[20]_i_4__1_n_0 ;
  wire \count[20]_i_5__1_n_0 ;
  wire \count[20]_i_6__1_n_0 ;
  wire \count[20]_i_7__1_n_0 ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[10] ;
  wire \count_reg_n_0_[11] ;
  wire \count_reg_n_0_[12] ;
  wire \count_reg_n_0_[13] ;
  wire \count_reg_n_0_[14] ;
  wire \count_reg_n_0_[15] ;
  wire \count_reg_n_0_[16] ;
  wire \count_reg_n_0_[17] ;
  wire \count_reg_n_0_[18] ;
  wire \count_reg_n_0_[19] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[20] ;
  wire \count_reg_n_0_[2] ;
  wire \count_reg_n_0_[3] ;
  wire \count_reg_n_0_[4] ;
  wire \count_reg_n_0_[5] ;
  wire \count_reg_n_0_[6] ;
  wire \count_reg_n_0_[7] ;
  wire \count_reg_n_0_[8] ;
  wire \count_reg_n_0_[9] ;
  wire [20:1]data0;
  wire [1:0]out;
  wire pressed;
  wire pressed_i_1__1_n_0;
  wire \selected_program_reg[1] ;
  wire [1:0]\selected_program_reg[1]_0 ;
  wire stable_button_i_1__1_n_0;
  wire stable_button_reg_n_0;
  wire started;
  wire started_reg;
  (* async_reg = "true" *) wire sync1;
  (* async_reg = "true" *) wire sync2;
  wire [2:0]NLW_count0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_count0_carry__3_CO_UNCONNECTED;

  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry
       (.CI(1'b0),
        .CO({count0_carry_n_0,NLW_count0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\count_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\count_reg_n_0_[4] ,\count_reg_n_0_[3] ,\count_reg_n_0_[2] ,\count_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__0
       (.CI(count0_carry_n_0),
        .CO({count0_carry__0_n_0,NLW_count0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\count_reg_n_0_[8] ,\count_reg_n_0_[7] ,\count_reg_n_0_[6] ,\count_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__1
       (.CI(count0_carry__0_n_0),
        .CO({count0_carry__1_n_0,NLW_count0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\count_reg_n_0_[12] ,\count_reg_n_0_[11] ,\count_reg_n_0_[10] ,\count_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__2
       (.CI(count0_carry__1_n_0),
        .CO({count0_carry__2_n_0,NLW_count0_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\count_reg_n_0_[16] ,\count_reg_n_0_[15] ,\count_reg_n_0_[14] ,\count_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__3
       (.CI(count0_carry__2_n_0),
        .CO(NLW_count0_carry__3_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S({\count_reg_n_0_[20] ,\count_reg_n_0_[19] ,\count_reg_n_0_[18] ,\count_reg_n_0_[17] }));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1__1 
       (.I0(\count_reg_n_0_[0] ),
        .O(count[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[10]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[10]),
        .O(count[10]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[11]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[11]),
        .O(count[11]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[12]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[12]),
        .O(count[12]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[13]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[13]),
        .O(count[13]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[14]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[14]),
        .O(count[14]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[15]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[15]),
        .O(count[15]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[16]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[16]),
        .O(count[16]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[17]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[17]),
        .O(count[17]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[18]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[18]),
        .O(count[18]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[19]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[19]),
        .O(count[19]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[1]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[1]),
        .O(count[1]));
  LUT2 #(
    .INIT(4'h9)) 
    \count[20]_i_1__1 
       (.I0(sync2),
        .I1(stable_button_reg_n_0),
        .O(\count[20]_i_1__1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \count[20]_i_2__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[20]),
        .O(count[20]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEFFFFF)) 
    \count[20]_i_3__1 
       (.I0(\count[20]_i_4__1_n_0 ),
        .I1(\count[20]_i_5__1_n_0 ),
        .I2(\count_reg_n_0_[3] ),
        .I3(\count_reg_n_0_[4] ),
        .I4(\count_reg_n_0_[6] ),
        .I5(\count_reg_n_0_[5] ),
        .O(\count[20]_i_3__1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    \count[20]_i_4__1 
       (.I0(\count[20]_i_6__1_n_0 ),
        .I1(\count_reg_n_0_[12] ),
        .I2(\count_reg_n_0_[11] ),
        .I3(\count_reg_n_0_[14] ),
        .I4(\count_reg_n_0_[13] ),
        .I5(\count[20]_i_7__1_n_0 ),
        .O(\count[20]_i_4__1_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_5__1 
       (.I0(\count_reg_n_0_[7] ),
        .I1(\count_reg_n_0_[8] ),
        .I2(\count_reg_n_0_[9] ),
        .I3(\count_reg_n_0_[10] ),
        .O(\count[20]_i_5__1_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_6__1 
       (.I0(\count_reg_n_0_[16] ),
        .I1(\count_reg_n_0_[15] ),
        .I2(\count_reg_n_0_[17] ),
        .I3(\count_reg_n_0_[18] ),
        .O(\count[20]_i_6__1_n_0 ));
  LUT5 #(
    .INIT(32'hDFFFFFFF)) 
    \count[20]_i_7__1 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[19] ),
        .I2(\count_reg_n_0_[20] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\count_reg_n_0_[1] ),
        .O(\count[20]_i_7__1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \count[2]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[2]),
        .O(count[2]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[3]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[3]),
        .O(count[3]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[4]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[4]),
        .O(count[4]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[5]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[5]),
        .O(count[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[6]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[6]),
        .O(count[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[7]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[7]),
        .O(count[7]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[8]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[8]),
        .O(count[8]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[9]_i_1__1 
       (.I0(\count[20]_i_3__1_n_0 ),
        .I1(data0[9]),
        .O(count[9]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[0]),
        .Q(\count_reg_n_0_[0] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[10]),
        .Q(\count_reg_n_0_[10] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[11]),
        .Q(\count_reg_n_0_[11] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[12]),
        .Q(\count_reg_n_0_[12] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[13]),
        .Q(\count_reg_n_0_[13] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[14]),
        .Q(\count_reg_n_0_[14] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[15]),
        .Q(\count_reg_n_0_[15] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[16]),
        .Q(\count_reg_n_0_[16] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[17] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[17]),
        .Q(\count_reg_n_0_[17] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[18] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[18]),
        .Q(\count_reg_n_0_[18] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[19] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[19]),
        .Q(\count_reg_n_0_[19] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[1]),
        .Q(\count_reg_n_0_[1] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[20] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[20]),
        .Q(\count_reg_n_0_[20] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[2]),
        .Q(\count_reg_n_0_[2] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[3]),
        .Q(\count_reg_n_0_[3] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[4]),
        .Q(\count_reg_n_0_[4] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[5]),
        .Q(\count_reg_n_0_[5] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[6]),
        .Q(\count_reg_n_0_[6] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[7]),
        .Q(\count_reg_n_0_[7] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[8]),
        .Q(\count_reg_n_0_[8] ),
        .R(\count[20]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[9]),
        .Q(\count_reg_n_0_[9] ),
        .R(\count[20]_i_1__1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    pressed_i_1__1
       (.I0(sync2),
        .I1(\count[20]_i_3__1_n_0 ),
        .O(pressed_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pressed_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_i_1__1_n_0),
        .Q(pressed),
        .R(\count[20]_i_1__1_n_0 ));
  (* \PinAttr:I1:HOLD_DETOUR  = "225" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    \selected_program[0]_i_1 
       (.I0(out[0]),
        .I1(pressed),
        .I2(\selected_program_reg[1] ),
        .I3(\selected_program_reg[1]_0 [0]),
        .O(\b_sync_reg[0] ));
  (* \PinAttr:I1:HOLD_DETOUR  = "226" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    \selected_program[1]_i_1 
       (.I0(out[1]),
        .I1(pressed),
        .I2(\selected_program_reg[1] ),
        .I3(\selected_program_reg[1]_0 [1]),
        .O(\b_sync_reg[1] ));
  LUT3 #(
    .INIT(8'hCA)) 
    stable_button_i_1__1
       (.I0(sync2),
        .I1(stable_button_reg_n_0),
        .I2(\count[20]_i_3__1_n_0 ),
        .O(stable_button_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    stable_button_reg
       (.C(CLK),
        .CE(1'b1),
        .D(stable_button_i_1__1_n_0),
        .Q(stable_button_reg_n_0),
        .R(1'b0));
  (* \PinAttr:I1:HOLD_DETOUR  = "226" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    started_i_1
       (.I0(started),
        .I1(pressed),
        .I2(\selected_program_reg[1] ),
        .O(started_reg));
  initial assign sync1_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync1_reg
       (.C(CLK),
        .CE(1'b1),
        .D(button_in),
        .Q(sync1),
        .R(1'b0));
  initial assign sync2_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync2_reg
       (.C(CLK),
        .CE(1'b1),
        .D(sync1),
        .Q(sync2),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "button_debounce" *) 
module button_debounce_2
   (E,
    datapath_enable,
    \pc_reg[7] ,
    \a_reg[0] ,
    \a_reg[0]_0 ,
    \a_reg[0]_1 ,
    out,
    \a_reg[0]_2 ,
    button_in,
    CLK);
  output [0:0]E;
  output datapath_enable;
  input \pc_reg[7] ;
  input \a_reg[0] ;
  input \a_reg[0]_0 ;
  input \a_reg[0]_1 ;
  input [0:0]out;
  input \a_reg[0]_2 ;
  input button_in;
  input CLK;

  wire CLK;
  wire [0:0]E;
  wire \a_reg[0] ;
  wire \a_reg[0]_0 ;
  wire \a_reg[0]_1 ;
  wire \a_reg[0]_2 ;
  wire button_in;
  wire [20:0]count;
  wire count0_carry__0_n_0;
  wire count0_carry__1_n_0;
  wire count0_carry__2_n_0;
  wire count0_carry_n_0;
  wire \count[20]_i_1_n_0 ;
  wire \count[20]_i_3_n_0 ;
  wire \count[20]_i_4_n_0 ;
  wire \count[20]_i_5_n_0 ;
  wire \count[20]_i_6_n_0 ;
  wire \count[20]_i_7_n_0 ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[10] ;
  wire \count_reg_n_0_[11] ;
  wire \count_reg_n_0_[12] ;
  wire \count_reg_n_0_[13] ;
  wire \count_reg_n_0_[14] ;
  wire \count_reg_n_0_[15] ;
  wire \count_reg_n_0_[16] ;
  wire \count_reg_n_0_[17] ;
  wire \count_reg_n_0_[18] ;
  wire \count_reg_n_0_[19] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[20] ;
  wire \count_reg_n_0_[2] ;
  wire \count_reg_n_0_[3] ;
  wire \count_reg_n_0_[4] ;
  wire \count_reg_n_0_[5] ;
  wire \count_reg_n_0_[6] ;
  wire \count_reg_n_0_[7] ;
  wire \count_reg_n_0_[8] ;
  wire \count_reg_n_0_[9] ;
  wire [20:1]data0;
  wire datapath_enable;
  wire [0:0]out;
  wire \pc_reg[7] ;
  wire pressed_i_1_n_0;
  wire stable_button_i_1_n_0;
  wire stable_button_reg_n_0;
  wire step_pulse;
  (* async_reg = "true" *) wire sync1;
  (* async_reg = "true" *) wire sync2;
  wire [2:0]NLW_count0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__1_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__2_CO_UNCONNECTED;
  wire [3:0]NLW_count0_carry__3_CO_UNCONNECTED;

  LUT6 #(
    .INIT(64'h0000000002FF0200)) 
    \b[15]_i_1 
       (.I0(\a_reg[0] ),
        .I1(\a_reg[0]_0 ),
        .I2(\a_reg[0]_1 ),
        .I3(out),
        .I4(step_pulse),
        .I5(\a_reg[0]_2 ),
        .O(datapath_enable));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry
       (.CI(1'b0),
        .CO({count0_carry_n_0,NLW_count0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\count_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\count_reg_n_0_[4] ,\count_reg_n_0_[3] ,\count_reg_n_0_[2] ,\count_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__0
       (.CI(count0_carry_n_0),
        .CO({count0_carry__0_n_0,NLW_count0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\count_reg_n_0_[8] ,\count_reg_n_0_[7] ,\count_reg_n_0_[6] ,\count_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__1
       (.CI(count0_carry__0_n_0),
        .CO({count0_carry__1_n_0,NLW_count0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\count_reg_n_0_[12] ,\count_reg_n_0_[11] ,\count_reg_n_0_[10] ,\count_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__2
       (.CI(count0_carry__1_n_0),
        .CO({count0_carry__2_n_0,NLW_count0_carry__2_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\count_reg_n_0_[16] ,\count_reg_n_0_[15] ,\count_reg_n_0_[14] ,\count_reg_n_0_[13] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__3
       (.CI(count0_carry__2_n_0),
        .CO(NLW_count0_carry__3_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[20:17]),
        .S({\count_reg_n_0_[20] ,\count_reg_n_0_[19] ,\count_reg_n_0_[18] ,\count_reg_n_0_[17] }));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1 
       (.I0(\count_reg_n_0_[0] ),
        .O(count[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[10]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[10]),
        .O(count[10]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[11]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[11]),
        .O(count[11]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[12]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[12]),
        .O(count[12]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[13]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[13]),
        .O(count[13]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[14]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[14]),
        .O(count[14]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[15]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[15]),
        .O(count[15]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[16]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[16]),
        .O(count[16]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[17]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[17]),
        .O(count[17]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[18]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[18]),
        .O(count[18]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[19]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[19]),
        .O(count[19]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[1]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[1]),
        .O(count[1]));
  LUT2 #(
    .INIT(4'h9)) 
    \count[20]_i_1 
       (.I0(sync2),
        .I1(stable_button_reg_n_0),
        .O(\count[20]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \count[20]_i_2 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[20]),
        .O(count[20]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFEFFFFF)) 
    \count[20]_i_3 
       (.I0(\count[20]_i_4_n_0 ),
        .I1(\count[20]_i_5_n_0 ),
        .I2(\count_reg_n_0_[3] ),
        .I3(\count_reg_n_0_[4] ),
        .I4(\count_reg_n_0_[6] ),
        .I5(\count_reg_n_0_[5] ),
        .O(\count[20]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    \count[20]_i_4 
       (.I0(\count[20]_i_6_n_0 ),
        .I1(\count_reg_n_0_[12] ),
        .I2(\count_reg_n_0_[11] ),
        .I3(\count_reg_n_0_[14] ),
        .I4(\count_reg_n_0_[13] ),
        .I5(\count[20]_i_7_n_0 ),
        .O(\count[20]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_5 
       (.I0(\count_reg_n_0_[7] ),
        .I1(\count_reg_n_0_[8] ),
        .I2(\count_reg_n_0_[9] ),
        .I3(\count_reg_n_0_[10] ),
        .O(\count[20]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \count[20]_i_6 
       (.I0(\count_reg_n_0_[16] ),
        .I1(\count_reg_n_0_[15] ),
        .I2(\count_reg_n_0_[17] ),
        .I3(\count_reg_n_0_[18] ),
        .O(\count[20]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hDFFFFFFF)) 
    \count[20]_i_7 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[19] ),
        .I2(\count_reg_n_0_[20] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\count_reg_n_0_[1] ),
        .O(\count[20]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \count[2]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[2]),
        .O(count[2]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[3]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[3]),
        .O(count[3]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[4]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[4]),
        .O(count[4]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[5]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[5]),
        .O(count[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[6]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[6]),
        .O(count[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[7]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[7]),
        .O(count[7]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[8]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[8]),
        .O(count[8]));
  LUT2 #(
    .INIT(4'h8)) 
    \count[9]_i_1 
       (.I0(\count[20]_i_3_n_0 ),
        .I1(data0[9]),
        .O(count[9]));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[0]),
        .Q(\count_reg_n_0_[0] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[10]),
        .Q(\count_reg_n_0_[10] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[11]),
        .Q(\count_reg_n_0_[11] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[12]),
        .Q(\count_reg_n_0_[12] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[13]),
        .Q(\count_reg_n_0_[13] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[14]),
        .Q(\count_reg_n_0_[14] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[15]),
        .Q(\count_reg_n_0_[15] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[16]),
        .Q(\count_reg_n_0_[16] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[17] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[17]),
        .Q(\count_reg_n_0_[17] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[18] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[18]),
        .Q(\count_reg_n_0_[18] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[19] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[19]),
        .Q(\count_reg_n_0_[19] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[1]),
        .Q(\count_reg_n_0_[1] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[20] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[20]),
        .Q(\count_reg_n_0_[20] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[2]),
        .Q(\count_reg_n_0_[2] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[3]),
        .Q(\count_reg_n_0_[3] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[4]),
        .Q(\count_reg_n_0_[4] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[5]),
        .Q(\count_reg_n_0_[5] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[6]),
        .Q(\count_reg_n_0_[6] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[7]),
        .Q(\count_reg_n_0_[7] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[8]),
        .Q(\count_reg_n_0_[8] ),
        .R(\count[20]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(CLK),
        .CE(1'b1),
        .D(count[9]),
        .Q(\count_reg_n_0_[9] ),
        .R(\count[20]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \pc[7]_i_1 
       (.I0(datapath_enable),
        .I1(\pc_reg[7] ),
        .O(E));
  LUT2 #(
    .INIT(4'h2)) 
    pressed_i_1
       (.I0(sync2),
        .I1(\count[20]_i_3_n_0 ),
        .O(pressed_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    pressed_reg
       (.C(CLK),
        .CE(1'b1),
        .D(pressed_i_1_n_0),
        .Q(step_pulse),
        .R(\count[20]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hCA)) 
    stable_button_i_1
       (.I0(sync2),
        .I1(stable_button_reg_n_0),
        .I2(\count[20]_i_3_n_0 ),
        .O(stable_button_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    stable_button_reg
       (.C(CLK),
        .CE(1'b1),
        .D(stable_button_i_1_n_0),
        .Q(stable_button_reg_n_0),
        .R(1'b0));
  initial assign sync1_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync1_reg
       (.C(CLK),
        .CE(1'b1),
        .D(button_in),
        .Q(sync1),
        .R(1'b0));
  initial assign sync2_reg.notifier = 1'bx;
(* ASYNC_REG *) 
  (* KEEP = "yes" *) 
  FDRE #(
    .INIT(1'b0),
    .XON("FALSE")) 
    sync2_reg
       (.C(CLK),
        .CE(1'b1),
        .D(sync1),
        .Q(sync2),
        .R(1'b0));
endmodule

module control_unit
   (Q,
    alu_or_mem,
    \FSM_onehot_state_reg[4]_0 ,
    \ir_reg[12] ,
    E,
    SEG_OUT_OBUF,
    LED_OBUF,
    \selected_program_reg[0] ,
    stable_button_reg,
    \FSM_onehot_state_reg[3]_0 ,
    datapath_enable,
    \pc[7]_i_4_0 ,
    \registers_reg[0][15] ,
    \pc_reg[1] ,
    D,
    cpu_reset,
    \SEG_OUT[1] ,
    \SEG_OUT_OBUF[1]_inst_i_1_0 ,
    started,
    \SEG_OUT_OBUF[1]_inst_i_1_1 ,
    CATHODE_OBUF,
    address_button,
    \SEG_OUT_OBUF[6]_inst_i_4_0 ,
    out,
    \SEG_OUT_OBUF[1]_inst_i_1_2 ,
    \SEG_OUT_OBUF[1]_inst_i_1_3 ,
    \ir[12]_i_4 ,
    \SEG_OUT_OBUF[1]_inst_i_1_4 ,
    \registers_reg[0][15]_0 ,
    \registers_reg[0][15]_1 ,
    CLK);
  output [4:0]Q;
  output alu_or_mem;
  output \FSM_onehot_state_reg[4]_0 ;
  output \ir_reg[12] ;
  output [0:0]E;
  output [6:0]SEG_OUT_OBUF;
  output [0:0]LED_OBUF;
  output \selected_program_reg[0] ;
  output stable_button_reg;
  output [0:0]\FSM_onehot_state_reg[3]_0 ;
  input datapath_enable;
  input [2:0]\pc[7]_i_4_0 ;
  input \registers_reg[0][15] ;
  input [0:0]\pc_reg[1] ;
  input [4:0]D;
  input cpu_reset;
  input \SEG_OUT[1] ;
  input \SEG_OUT_OBUF[1]_inst_i_1_0 ;
  input started;
  input \SEG_OUT_OBUF[1]_inst_i_1_1 ;
  input CATHODE_OBUF;
  input address_button;
  input [5:0]\SEG_OUT_OBUF[6]_inst_i_4_0 ;
  input [2:0]out;
  input \SEG_OUT_OBUF[1]_inst_i_1_2 ;
  input \SEG_OUT_OBUF[1]_inst_i_1_3 ;
  input [1:0]\ir[12]_i_4 ;
  input \SEG_OUT_OBUF[1]_inst_i_1_4 ;
  input \registers_reg[0][15]_0 ;
  input \registers_reg[0][15]_1 ;
  input CLK;

  wire CATHODE_OBUF;
  wire CLK;
  wire [4:0]D;
  wire [0:0]E;
  wire [0:0]\FSM_onehot_state_reg[3]_0 ;
  wire \FSM_onehot_state_reg[4]_0 ;
  wire [0:0]LED_OBUF;
  wire [4:0]Q;
  wire \SEG_OUT[1] ;
  wire [6:0]SEG_OUT_OBUF;
  wire \SEG_OUT_OBUF[1]_inst_i_1_0 ;
  wire \SEG_OUT_OBUF[1]_inst_i_1_1 ;
  wire \SEG_OUT_OBUF[1]_inst_i_1_2 ;
  wire \SEG_OUT_OBUF[1]_inst_i_1_3 ;
  wire \SEG_OUT_OBUF[1]_inst_i_1_4 ;
  wire \SEG_OUT_OBUF[6]_inst_i_10_n_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_13_n_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_14_n_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_17_n_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_3_n_0 ;
  wire [5:0]\SEG_OUT_OBUF[6]_inst_i_4_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_4_n_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_5_n_0 ;
  wire address_button;
  wire alu_or_mem;
  wire cpu_reset;
  wire datapath_enable;
  wire [1:0]\ir[12]_i_4 ;
  wire \ir_reg[12] ;
  wire [2:0]out;
  wire [2:0]\pc[7]_i_4_0 ;
  wire \pc[7]_i_7_n_0 ;
  wire [0:0]\pc_reg[1] ;
  wire \registers[0][15]_i_10_n_0 ;
  wire \registers_reg[0][15] ;
  wire \registers_reg[0][15]_0 ;
  wire \registers_reg[0][15]_1 ;
  wire \selected_program_reg[0] ;
  wire stable_button_reg;
  wire started;
  wire [0:0]state;

  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \FSM_onehot_state[4]_i_2 
       (.I0(datapath_enable),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[0]),
        .I4(Q[3]),
        .O(state));
  (* FSM_ENCODED_STATES = "s1:00010,s2:00100,s3:01000,s4:10000,s0:00001" *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(CLK),
        .CE(state),
        .D(D[0]),
        .Q(Q[0]),
        .S(cpu_reset));
  (* FSM_ENCODED_STATES = "s1:00010,s2:00100,s3:01000,s4:10000,s0:00001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(CLK),
        .CE(state),
        .D(D[1]),
        .Q(Q[1]),
        .R(cpu_reset));
  (* FSM_ENCODED_STATES = "s1:00010,s2:00100,s3:01000,s4:10000,s0:00001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(CLK),
        .CE(state),
        .D(D[2]),
        .Q(Q[2]),
        .R(cpu_reset));
  (* FSM_ENCODED_STATES = "s1:00010,s2:00100,s3:01000,s4:10000,s0:00001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[3] 
       (.C(CLK),
        .CE(state),
        .D(D[3]),
        .Q(Q[3]),
        .R(cpu_reset));
  (* FSM_ENCODED_STATES = "s1:00010,s2:00100,s3:01000,s4:10000,s0:00001" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[4] 
       (.C(CLK),
        .CE(state),
        .D(D[4]),
        .Q(Q[4]),
        .R(cpu_reset));
  LUT2 #(
    .INIT(4'h2)) 
    \LED_OBUF[0]_inst_i_1 
       (.I0(Q[4]),
        .I1(cpu_reset),
        .O(LED_OBUF));
  LUT4 #(
    .INIT(16'hEF97)) 
    \SEG_OUT_OBUF[0]_inst_i_1 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ),
        .I2(\SEG_OUT[1] ),
        .I3(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ),
        .O(SEG_OUT_OBUF[0]));
  LUT4 #(
    .INIT(16'hDEC5)) 
    \SEG_OUT_OBUF[1]_inst_i_1 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ),
        .I2(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ),
        .I3(\SEG_OUT[1] ),
        .O(SEG_OUT_OBUF[1]));
  LUT4 #(
    .INIT(16'hFB75)) 
    \SEG_OUT_OBUF[2]_inst_i_1 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ),
        .I2(\SEG_OUT[1] ),
        .I3(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ),
        .O(SEG_OUT_OBUF[2]));
  LUT4 #(
    .INIT(16'hE7BC)) 
    \SEG_OUT_OBUF[3]_inst_i_1 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ),
        .I2(\SEG_OUT[1] ),
        .I3(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ),
        .O(SEG_OUT_OBUF[3]));
  LUT4 #(
    .INIT(16'hBF8A)) 
    \SEG_OUT_OBUF[4]_inst_i_1 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ),
        .I2(\SEG_OUT[1] ),
        .I3(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ),
        .O(SEG_OUT_OBUF[4]));
  LUT4 #(
    .INIT(16'hFB9A)) 
    \SEG_OUT_OBUF[5]_inst_i_1 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ),
        .I2(\SEG_OUT[1] ),
        .I3(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ),
        .O(SEG_OUT_OBUF[5]));
  LUT4 #(
    .INIT(16'hF57E)) 
    \SEG_OUT_OBUF[6]_inst_i_1 
       (.I0(\SEG_OUT[1] ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ),
        .I2(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ),
        .I3(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ),
        .O(SEG_OUT_OBUF[6]));
  LUT5 #(
    .INIT(32'h2000FFFF)) 
    \SEG_OUT_OBUF[6]_inst_i_10 
       (.I0(Q[4]),
        .I1(cpu_reset),
        .I2(address_button),
        .I3(out[2]),
        .I4(CATHODE_OBUF),
        .O(\SEG_OUT_OBUF[6]_inst_i_10_n_0 ));
  LUT5 #(
    .INIT(32'hBABAAABA)) 
    \SEG_OUT_OBUF[6]_inst_i_13 
       (.I0(CATHODE_OBUF),
        .I1(address_button),
        .I2(\SEG_OUT_OBUF[6]_inst_i_4_0 [0]),
        .I3(Q[4]),
        .I4(cpu_reset),
        .O(\SEG_OUT_OBUF[6]_inst_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h0B000B0B0B000000)) 
    \SEG_OUT_OBUF[6]_inst_i_14 
       (.I0(cpu_reset),
        .I1(Q[4]),
        .I2(address_button),
        .I3(\SEG_OUT_OBUF[6]_inst_i_4_0 [5]),
        .I4(CATHODE_OBUF),
        .I5(\SEG_OUT_OBUF[6]_inst_i_4_0 [2]),
        .O(\SEG_OUT_OBUF[6]_inst_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h0B000B0B0B000000)) 
    \SEG_OUT_OBUF[6]_inst_i_17 
       (.I0(cpu_reset),
        .I1(Q[4]),
        .I2(address_button),
        .I3(\SEG_OUT_OBUF[6]_inst_i_4_0 [4]),
        .I4(CATHODE_OBUF),
        .I5(\SEG_OUT_OBUF[6]_inst_i_4_0 [1]),
        .O(\SEG_OUT_OBUF[6]_inst_i_17_n_0 ));
  LUT5 #(
    .INIT(32'h4F4FFF4F)) 
    \SEG_OUT_OBUF[6]_inst_i_3 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_10_n_0 ),
        .I1(\SEG_OUT_OBUF[1]_inst_i_1_0 ),
        .I2(started),
        .I3(\SEG_OUT_OBUF[1]_inst_i_1_1 ),
        .I4(\SEG_OUT_OBUF[6]_inst_i_13_n_0 ),
        .O(\SEG_OUT_OBUF[6]_inst_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8A8888888A88AAAA)) 
    \SEG_OUT_OBUF[6]_inst_i_4 
       (.I0(started),
        .I1(\SEG_OUT_OBUF[6]_inst_i_14_n_0 ),
        .I2(CATHODE_OBUF),
        .I3(out[1]),
        .I4(\SEG_OUT_OBUF[1]_inst_i_1_2 ),
        .I5(\SEG_OUT_OBUF[1]_inst_i_1_3 ),
        .O(\SEG_OUT_OBUF[6]_inst_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h45554500FFFFFFFF)) 
    \SEG_OUT_OBUF[6]_inst_i_5 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_17_n_0 ),
        .I1(CATHODE_OBUF),
        .I2(out[0]),
        .I3(\SEG_OUT_OBUF[1]_inst_i_1_2 ),
        .I4(\SEG_OUT_OBUF[1]_inst_i_1_4 ),
        .I5(started),
        .O(\SEG_OUT_OBUF[6]_inst_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h4404FFFF)) 
    \SEG_OUT_OBUF[6]_inst_i_9 
       (.I0(address_button),
        .I1(\SEG_OUT_OBUF[6]_inst_i_4_0 [3]),
        .I2(Q[4]),
        .I3(cpu_reset),
        .I4(CATHODE_OBUF),
        .O(stable_button_reg));
  LUT2 #(
    .INIT(4'hE)) 
    \b[15]_i_6 
       (.I0(Q[4]),
        .I1(cpu_reset),
        .O(\FSM_onehot_state_reg[4]_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \ir[12]_i_6 
       (.I0(\ir[12]_i_4 [0]),
        .I1(\ir[12]_i_4 [1]),
        .O(\selected_program_reg[0] ));
  LUT2 #(
    .INIT(4'h8)) 
    \ir[15]_i_1 
       (.I0(Q[0]),
        .I1(datapath_enable),
        .O(E));
  LUT6 #(
    .INIT(64'h0000000002202222)) 
    \pc[7]_i_4 
       (.I0(\pc[7]_i_7_n_0 ),
        .I1(\FSM_onehot_state_reg[4]_0 ),
        .I2(\pc[7]_i_4_0 [0]),
        .I3(\pc_reg[1] ),
        .I4(Q[2]),
        .I5(D[3]),
        .O(\ir_reg[12] ));
  LUT5 #(
    .INIT(32'h00000051)) 
    \pc[7]_i_7 
       (.I0(D[2]),
        .I1(Q[1]),
        .I2(\pc[7]_i_4_0 [2]),
        .I3(Q[3]),
        .I4(Q[0]),
        .O(\pc[7]_i_7_n_0 ));
  LUT3 #(
    .INIT(8'hFE)) 
    \registers[0][15]_i_10 
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(Q[0]),
        .O(\registers[0][15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hEEFEFEFEFEFEFEFE)) 
    \registers[0][15]_i_7 
       (.I0(\FSM_onehot_state_reg[4]_0 ),
        .I1(\registers[0][15]_i_10_n_0 ),
        .I2(Q[3]),
        .I3(\pc[7]_i_4_0 [0]),
        .I4(\pc[7]_i_4_0 [1]),
        .I5(\registers_reg[0][15] ),
        .O(alu_or_mem));
  MUXF7 \registers_reg[0][15]_i_2 
       (.I0(\registers_reg[0][15]_0 ),
        .I1(\registers_reg[0][15]_1 ),
        .O(\FSM_onehot_state_reg[3]_0 ),
        .S(alu_or_mem));
endmodule

module cpu
   (\FSM_onehot_state_reg[4] ,
    \ir_reg[12] ,
    Q,
    SEG_OUT_OBUF,
    LED_OBUF,
    \run_count_reg[0] ,
    \run_count_reg[8] ,
    \run_count_reg[6] ,
    datapath_enable,
    cpu_reset,
    started,
    CATHODE_OBUF,
    address_button,
    \SEG_OUT_OBUF[6]_inst_i_1 ,
    out,
    \SEG_OUT_OBUF[1]_inst_i_1 ,
    \a_reg[0] ,
    \ir_reg[15] ,
    CLK,
    E);
  output \FSM_onehot_state_reg[4] ;
  output \ir_reg[12] ;
  output [0:0]Q;
  output [6:0]SEG_OUT_OBUF;
  output [0:0]LED_OBUF;
  output \run_count_reg[0] ;
  output \run_count_reg[8] ;
  output \run_count_reg[6] ;
  input datapath_enable;
  input cpu_reset;
  input started;
  input CATHODE_OBUF;
  input address_button;
  input \SEG_OUT_OBUF[6]_inst_i_1 ;
  input [3:0]out;
  input \SEG_OUT_OBUF[1]_inst_i_1 ;
  input [23:0]\a_reg[0] ;
  input [1:0]\ir_reg[15] ;
  input CLK;
  input [0:0]E;

  wire CATHODE_OBUF;
  wire CLK;
  wire [0:0]E;
  wire \FSM_onehot_state_reg[4] ;
  wire [0:0]LED_OBUF;
  wire [0:0]Q;
  wire [6:0]SEG_OUT_OBUF;
  wire \SEG_OUT_OBUF[1]_inst_i_1 ;
  wire \SEG_OUT_OBUF[6]_inst_i_1 ;
  wire \SEG_OUT_OBUF[6]_inst_i_19_n_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_20_n_0 ;
  wire [15:0]a;
  wire [23:0]\a_reg[0] ;
  wire address_button;
  wire alu_or_mem;
  wire [15:0]b;
  wire controller_n_1;
  wire controller_n_17;
  wire controller_n_18;
  wire controller_n_2;
  wire controller_n_3;
  wire controller_n_4;
  wire controller_n_7;
  wire cpu_reset;
  wire [11:0]data0;
  wire [15:0]data1;
  wire data5;
  wire data_memory_unit_n_16;
  wire data_memory_unit_n_17;
  wire data_memory_unit_n_18;
  wire data_memory_unit_n_19;
  wire data_memory_unit_n_20;
  wire datapath_enable;
  wire datapath_n_0;
  wire datapath_n_1;
  wire datapath_n_2;
  wire datapath_n_3;
  wire datapath_n_36;
  wire datapath_n_37;
  wire datapath_n_38;
  wire datapath_n_39;
  wire datapath_n_40;
  wire datapath_n_41;
  wire datapath_n_42;
  wire datapath_n_43;
  wire datapath_n_44;
  wire datapath_n_45;
  wire datapath_n_46;
  wire datapath_n_47;
  wire datapath_n_48;
  wire datapath_n_49;
  wire datapath_n_50;
  wire datapath_n_51;
  wire datapath_n_52;
  wire datapath_n_53;
  wire datapath_n_54;
  wire datapath_n_55;
  wire datapath_n_56;
  wire datapath_n_57;
  wire datapath_n_58;
  wire datapath_n_59;
  wire datapath_n_72;
  wire datapath_n_73;
  wire datapath_n_74;
  wire datapath_n_75;
  wire datapath_n_76;
  wire datapath_n_77;
  wire datapath_n_78;
  wire datapath_n_82;
  wire datapath_n_83;
  wire datapath_n_84;
  wire datapath_n_85;
  wire datapath_n_86;
  wire datapath_n_87;
  wire datapath_n_88;
  wire datapath_n_89;
  wire datapath_n_90;
  wire datapath_n_91;
  wire equal;
  wire fetch_unit_n_10;
  wire fetch_unit_n_11;
  wire fetch_unit_n_110;
  wire fetch_unit_n_27;
  wire fetch_unit_n_28;
  wire fetch_unit_n_29;
  wire fetch_unit_n_30;
  wire fetch_unit_n_31;
  wire fetch_unit_n_32;
  wire fetch_unit_n_33;
  wire fetch_unit_n_34;
  wire fetch_unit_n_35;
  wire fetch_unit_n_36;
  wire fetch_unit_n_37;
  wire fetch_unit_n_38;
  wire fetch_unit_n_39;
  wire fetch_unit_n_40;
  wire fetch_unit_n_41;
  wire fetch_unit_n_42;
  wire fetch_unit_n_43;
  wire fetch_unit_n_44;
  wire fetch_unit_n_45;
  wire fetch_unit_n_47;
  wire fetch_unit_n_48;
  wire fetch_unit_n_54;
  wire fetch_unit_n_55;
  wire fetch_unit_n_56;
  wire fetch_unit_n_57;
  wire fetch_unit_n_58;
  wire fetch_unit_n_60;
  wire fetch_unit_n_61;
  wire fetch_unit_n_62;
  wire fetch_unit_n_63;
  wire fetch_unit_n_64;
  wire fetch_unit_n_65;
  wire fetch_unit_n_66;
  wire fetch_unit_n_67;
  wire fetch_unit_n_68;
  wire fetch_unit_n_69;
  wire fetch_unit_n_7;
  wire fetch_unit_n_70;
  wire fetch_unit_n_71;
  wire fetch_unit_n_72;
  wire fetch_unit_n_73;
  wire fetch_unit_n_74;
  wire fetch_unit_n_75;
  wire fetch_unit_n_76;
  wire fetch_unit_n_77;
  wire fetch_unit_n_78;
  wire fetch_unit_n_79;
  wire fetch_unit_n_8;
  wire fetch_unit_n_80;
  wire fetch_unit_n_81;
  wire fetch_unit_n_82;
  wire fetch_unit_n_83;
  wire fetch_unit_n_84;
  wire fetch_unit_n_85;
  wire fetch_unit_n_86;
  wire fetch_unit_n_87;
  wire fetch_unit_n_88;
  wire fetch_unit_n_89;
  wire fetch_unit_n_9;
  wire fetch_unit_n_90;
  wire fetch_unit_n_91;
  wire fetch_unit_n_92;
  wire fetch_unit_n_93;
  wire fetch_unit_n_94;
  wire fetch_unit_n_95;
  wire fetch_unit_n_96;
  wire fetch_unit_n_97;
  wire [15:0]ir;
  wire \ir_reg[12] ;
  wire [1:0]\ir_reg[15] ;
  wire ir_write;
  wire [7:0]last_write_address;
  wire last_write_address0;
  wire [7:0]last_write_data;
  wire [4:1]next_pc;
  wire [3:0]out;
  wire [6:0]p_0_in;
  wire [7:2]p_1_in;
  wire [7:2]p_3_in;
  wire [15:0]read_data0;
  wire [0:0]\registers[1]_4 ;
  wire [0:0]\registers[2]_0 ;
  wire [0:0]\registers[4]_1 ;
  wire [0:0]\registers[5]_3 ;
  wire [0:0]\registers[7]_2 ;
  wire registers_n_0;
  wire registers_n_1;
  wire registers_n_10;
  wire registers_n_11;
  wire registers_n_12;
  wire registers_n_13;
  wire registers_n_14;
  wire registers_n_15;
  wire registers_n_16;
  wire registers_n_17;
  wire registers_n_18;
  wire registers_n_19;
  wire registers_n_2;
  wire registers_n_20;
  wire registers_n_21;
  wire registers_n_22;
  wire registers_n_23;
  wire registers_n_24;
  wire registers_n_25;
  wire registers_n_26;
  wire registers_n_27;
  wire registers_n_28;
  wire registers_n_29;
  wire registers_n_3;
  wire registers_n_30;
  wire registers_n_31;
  wire registers_n_32;
  wire registers_n_33;
  wire registers_n_34;
  wire registers_n_35;
  wire registers_n_36;
  wire registers_n_37;
  wire registers_n_38;
  wire registers_n_39;
  wire registers_n_4;
  wire registers_n_40;
  wire registers_n_5;
  wire registers_n_6;
  wire registers_n_7;
  wire registers_n_8;
  wire registers_n_9;
  wire \run_count_reg[0] ;
  wire \run_count_reg[6] ;
  wire \run_count_reg[8] ;
  wire [2:0]sel0;
  wire started;
  wire [15:0]write_data;

  LUT4 #(
    .INIT(16'h8C80)) 
    \SEG_OUT_OBUF[6]_inst_i_19 
       (.I0(last_write_address[7]),
        .I1(address_button),
        .I2(CATHODE_OBUF),
        .I3(last_write_address[3]),
        .O(\SEG_OUT_OBUF[6]_inst_i_19_n_0 ));
  LUT4 #(
    .INIT(16'h8C80)) 
    \SEG_OUT_OBUF[6]_inst_i_20 
       (.I0(last_write_address[6]),
        .I1(address_button),
        .I2(CATHODE_OBUF),
        .I3(last_write_address[2]),
        .O(\SEG_OUT_OBUF[6]_inst_i_20_n_0 ));
  alu alu_unit
       (.CO(data5),
        .DI({datapath_n_41,datapath_n_42,datapath_n_43,datapath_n_44}),
        .Q(a[14:0]),
        .S({datapath_n_85,fetch_unit_n_93,datapath_n_86,fetch_unit_n_94}),
        .\b_reg[15] (equal),
        .data1(data1),
        .equal0_carry__0_0({datapath_n_0,datapath_n_1,datapath_n_2,datapath_n_3}),
        .\pc[7]_i_4 ({datapath_n_58,datapath_n_59}),
        .\registers[0][12]_i_3 ({datapath_n_82,datapath_n_83,datapath_n_84,fetch_unit_n_92}),
        .\registers[0][8]_i_3 ({datapath_n_89,fetch_unit_n_91,datapath_n_90,datapath_n_91}),
        .\result0_inferred__4/i__carry__0_0 ({datapath_n_36,datapath_n_37,datapath_n_38,datapath_n_39}),
        .words_reg_0_127_0_0_i_11({datapath_n_51,datapath_n_52,datapath_n_53,datapath_n_54}),
        .words_reg_0_127_0_0_i_11_0({datapath_n_46,datapath_n_47,datapath_n_48,datapath_n_49}),
        .words_reg_0_127_0_0_i_19({datapath_n_87,fetch_unit_n_89,datapath_n_88,fetch_unit_n_90}));
  control_unit controller
       (.CATHODE_OBUF(CATHODE_OBUF),
        .CLK(CLK),
        .D({fetch_unit_n_54,fetch_unit_n_55,fetch_unit_n_56,fetch_unit_n_57,fetch_unit_n_58}),
        .E(ir_write),
        .\FSM_onehot_state_reg[3]_0 (write_data[15]),
        .\FSM_onehot_state_reg[4]_0 (\FSM_onehot_state_reg[4] ),
        .LED_OBUF(LED_OBUF),
        .Q({Q,controller_n_1,controller_n_2,controller_n_3,controller_n_4}),
        .\SEG_OUT[1] (data_memory_unit_n_16),
        .SEG_OUT_OBUF(SEG_OUT_OBUF),
        .\SEG_OUT_OBUF[1]_inst_i_1_0 (data_memory_unit_n_18),
        .\SEG_OUT_OBUF[1]_inst_i_1_1 (data_memory_unit_n_17),
        .\SEG_OUT_OBUF[1]_inst_i_1_2 (\SEG_OUT_OBUF[1]_inst_i_1 ),
        .\SEG_OUT_OBUF[1]_inst_i_1_3 (data_memory_unit_n_20),
        .\SEG_OUT_OBUF[1]_inst_i_1_4 (data_memory_unit_n_19),
        .\SEG_OUT_OBUF[6]_inst_i_4_0 ({last_write_data[7:5],last_write_data[3:2],last_write_data[0]}),
        .address_button(address_button),
        .alu_or_mem(alu_or_mem),
        .cpu_reset(cpu_reset),
        .datapath_enable(datapath_enable),
        .\ir[12]_i_4 (\ir_reg[15] ),
        .\ir_reg[12] (controller_n_7),
        .out(out[3:1]),
        .\pc[7]_i_4_0 ({ir[15],ir[13:12]}),
        .\pc_reg[1] (equal),
        .\registers_reg[0][15] (fetch_unit_n_60),
        .\registers_reg[0][15]_0 (fetch_unit_n_110),
        .\registers_reg[0][15]_1 (datapath_n_72),
        .\selected_program_reg[0] (controller_n_17),
        .stable_button_reg(controller_n_18),
        .started(started));
  data_memory data_memory_unit
       (.A(p_0_in),
        .CATHODE_OBUF(CATHODE_OBUF),
        .CLK(CLK),
        .\FSM_onehot_state_reg[4] (data_memory_unit_n_18),
        .Q(b),
        .\SEG_OUT_OBUF[6]_inst_i_1 (\SEG_OUT_OBUF[6]_inst_i_1 ),
        .\SEG_OUT_OBUF[6]_inst_i_1_0 (controller_n_18),
        .\SEG_OUT_OBUF[6]_inst_i_2_0 ({last_write_address[5:4],last_write_address[1:0]}),
        .\SEG_OUT_OBUF[6]_inst_i_3 (Q),
        .\SEG_OUT_OBUF[6]_inst_i_3_0 ({last_write_data[4],last_write_data[1]}),
        .\SEG_OUT_OBUF[6]_inst_i_4 (\SEG_OUT_OBUF[6]_inst_i_19_n_0 ),
        .\SEG_OUT_OBUF[6]_inst_i_5 (\SEG_OUT_OBUF[6]_inst_i_20_n_0 ),
        .address_button(address_button),
        .cpu_reset(cpu_reset),
        .digit_select_reg(data_memory_unit_n_19),
        .digit_select_reg_0(data_memory_unit_n_20),
        .last_write_address0(last_write_address0),
        .out(out),
        .read_data0(read_data0),
        .stable_button_reg(data_memory_unit_n_17),
        .started(started),
        .started_reg(data_memory_unit_n_16));
  datapath_registers datapath
       (.CLK(CLK),
        .CO(data5),
        .D(write_data[14:12]),
        .DI({datapath_n_41,datapath_n_42,datapath_n_43,datapath_n_44}),
        .Q(a),
        .S({fetch_unit_n_42,fetch_unit_n_43}),
        .\a_reg[0]_0 (datapath_n_73),
        .\a_reg[0]_1 (\a_reg[0] ),
        .\a_reg[10]_0 ({datapath_n_0,datapath_n_1,datapath_n_2,datapath_n_3}),
        .\a_reg[10]_1 (datapath_n_56),
        .\a_reg[10]_2 (datapath_n_57),
        .\a_reg[11]_0 (data0),
        .\a_reg[11]_1 ({datapath_n_89,datapath_n_90,datapath_n_91}),
        .\a_reg[14]_0 ({datapath_n_51,datapath_n_52,datapath_n_53,datapath_n_54}),
        .\a_reg[14]_1 (datapath_n_72),
        .\a_reg[15]_0 ({datapath_n_82,datapath_n_83,datapath_n_84}),
        .\a_reg[15]_1 ({registers_n_16,registers_n_17,registers_n_18,registers_n_19,registers_n_20,registers_n_21,registers_n_22,registers_n_23,registers_n_24,registers_n_25,registers_n_26,registers_n_27,registers_n_28,registers_n_29,registers_n_30,registers_n_31}),
        .\a_reg[1]_0 (datapath_n_78),
        .\a_reg[2]_0 (datapath_n_75),
        .\a_reg[3]_0 (datapath_n_74),
        .\a_reg[3]_1 (datapath_n_76),
        .\a_reg[3]_2 ({datapath_n_85,datapath_n_86}),
        .\a_reg[4]_0 (datapath_n_77),
        .\a_reg[6]_0 (datapath_n_40),
        .\a_reg[6]_1 (datapath_n_45),
        .\a_reg[7]_0 ({datapath_n_36,datapath_n_37,datapath_n_38,datapath_n_39}),
        .\a_reg[7]_1 (datapath_n_50),
        .\a_reg[7]_2 ({datapath_n_87,datapath_n_88}),
        .\a_reg[8]_0 (datapath_n_55),
        .alu_or_mem(alu_or_mem),
        .\b_reg[15]_0 (b),
        .\b_reg[15]_1 ({datapath_n_46,datapath_n_47,datapath_n_48,datapath_n_49}),
        .\b_reg[15]_2 ({datapath_n_58,datapath_n_59}),
        .\b_reg[15]_3 ({registers_n_0,registers_n_1,registers_n_2,registers_n_3,registers_n_4,registers_n_5,registers_n_6,registers_n_7,registers_n_8,registers_n_9,registers_n_10,registers_n_11,registers_n_12,registers_n_13,registers_n_14,registers_n_15}),
        .data1(data1[15:12]),
        .datapath_enable(datapath_enable),
        .\last_write_address_reg[6] (fetch_unit_n_11),
        .\last_write_address_reg[6]_0 (fetch_unit_n_10),
        .\last_write_address_reg[6]_1 (fetch_unit_n_9),
        .read_data0(read_data0[14:12]),
        .\registers[0][12]_i_3_0 ({fetch_unit_n_36,fetch_unit_n_37,fetch_unit_n_38}),
        .\registers[0][15]_i_9_0 (fetch_unit_n_41),
        .\registers[0][8]_i_3 ({fetch_unit_n_31,fetch_unit_n_32,fetch_unit_n_33}),
        .\registers_reg[0][10]_i_2 (fetch_unit_n_34),
        .\registers_reg[0][12] (fetch_unit_n_8),
        .\registers_reg[0][12]_0 (fetch_unit_n_47),
        .\registers_reg[0][12]_i_2_0 (fetch_unit_n_35),
        .\registers_reg[0][13]_i_2_0 (fetch_unit_n_39),
        .\registers_reg[0][14]_i_2_0 (fetch_unit_n_40),
        .\result0_inferred__0/i__carry__0 (ir[5:0]),
        .\result0_inferred__0/i__carry__2 (fetch_unit_n_30),
        .\result0_inferred__0/i__carry__2_0 (fetch_unit_n_29),
        .\result0_inferred__4/i__carry (fetch_unit_n_48),
        .\result0_inferred__4/i__carry_0 (fetch_unit_n_44),
        .\result0_inferred__4/i__carry_1 (fetch_unit_n_45),
        .\run_count_reg[0] (\run_count_reg[0] ),
        .\run_count_reg[6] (\run_count_reg[6] ),
        .\run_count_reg[8] (\run_count_reg[8] ),
        .words_reg_0_127_0_0_i_19({fetch_unit_n_27,fetch_unit_n_28}));
  instruction_fetch fetch_unit
       (.CLK(CLK),
        .D({p_0_in,fetch_unit_n_7}),
        .DI({fetch_unit_n_62,fetch_unit_n_63,fetch_unit_n_64}),
        .E(last_write_address0),
        .\FSM_onehot_state_reg[3] (\registers[2]_0 ),
        .\FSM_onehot_state_reg[3]_0 (\registers[4]_1 ),
        .\FSM_onehot_state_reg[3]_1 (\registers[7]_2 ),
        .\FSM_onehot_state_reg[3]_2 (\registers[5]_3 ),
        .\FSM_onehot_state_reg[3]_3 (\registers[1]_4 ),
        .\FSM_onehot_state_reg[3]_4 ({fetch_unit_n_54,fetch_unit_n_55,fetch_unit_n_56,fetch_unit_n_57,fetch_unit_n_58}),
        .\FSM_onehot_state_reg[3]_5 (fetch_unit_n_95),
        .\FSM_onehot_state_reg[3]_6 (fetch_unit_n_96),
        .\FSM_onehot_state_reg[3]_7 (fetch_unit_n_97),
        .\FSM_onehot_state_reg[3]_8 (write_data[11:0]),
        .\FSM_onehot_state_reg[4] ({controller_n_1,controller_n_2,controller_n_3,controller_n_4}),
        .Q(a),
        .S({fetch_unit_n_42,fetch_unit_n_43}),
        .\a_reg[0] (fetch_unit_n_47),
        .alu_or_mem(alu_or_mem),
        .\b_reg[10] (fetch_unit_n_91),
        .\b_reg[11] ({fetch_unit_n_31,fetch_unit_n_32,fetch_unit_n_33}),
        .\b_reg[12] (fetch_unit_n_92),
        .\b_reg[15] ({fetch_unit_n_36,fetch_unit_n_37,fetch_unit_n_38}),
        .\b_reg[15]_0 (fetch_unit_n_110),
        .\b_reg[6] ({fetch_unit_n_89,fetch_unit_n_90}),
        .\b_reg[7] ({fetch_unit_n_27,fetch_unit_n_28}),
        .cpu_reset(cpu_reset),
        .data1(data1[11:0]),
        .datapath_enable(datapath_enable),
        .\ir_reg[0] (fetch_unit_n_10),
        .\ir_reg[0]_0 (fetch_unit_n_48),
        .\ir_reg[0]_1 (ir_write),
        .\ir_reg[12] (\ir_reg[12] ),
        .\ir_reg[12]_0 (controller_n_17),
        .\ir_reg[14] (fetch_unit_n_30),
        .\ir_reg[14]_0 (fetch_unit_n_60),
        .\ir_reg[15] (fetch_unit_n_9),
        .\ir_reg[15]_0 ({ir[15],ir[13:12],sel0,ir[8:0]}),
        .\ir_reg[15]_1 (fetch_unit_n_61),
        .\ir_reg[15]_2 (\ir_reg[15] ),
        .\ir_reg[2] (fetch_unit_n_8),
        .\ir_reg[2]_0 ({fetch_unit_n_93,fetch_unit_n_94}),
        .\ir_reg[3] (fetch_unit_n_44),
        .\ir_reg[5] (fetch_unit_n_11),
        .\ir_reg[5]_0 (fetch_unit_n_29),
        .\ir_reg[5]_1 (fetch_unit_n_34),
        .\ir_reg[5]_2 (fetch_unit_n_35),
        .\ir_reg[5]_3 (fetch_unit_n_39),
        .\ir_reg[5]_4 (fetch_unit_n_40),
        .\ir_reg[5]_5 (fetch_unit_n_41),
        .\ir_reg[5]_6 (fetch_unit_n_45),
        .\ir_reg[6] ({fetch_unit_n_85,fetch_unit_n_86,fetch_unit_n_87,fetch_unit_n_88}),
        .\last_write_address_reg[0] (datapath_n_78),
        .\last_write_address_reg[1] (datapath_n_73),
        .\last_write_address_reg[2] (datapath_n_74),
        .\last_write_address_reg[3] (datapath_n_75),
        .\last_write_address_reg[4] (datapath_n_76),
        .\last_write_address_reg[5] (datapath_n_77),
        .\last_write_address_reg[6] (datapath_n_40),
        .\last_write_address_reg[7] (datapath_n_45),
        .p_1_in({p_1_in[7:5],p_1_in[2]}),
        .p_3_in({p_3_in[7:5],p_3_in[2]}),
        .\pc_reg[0] (equal),
        .\pc_reg[0]_0 (registers_n_39),
        .\pc_reg[0]_1 (registers_n_40),
        .\pc_reg[1] (fetch_unit_n_65),
        .\pc_reg[2] (registers_n_37),
        .\pc_reg[3] ({fetch_unit_n_68,fetch_unit_n_69,fetch_unit_n_70}),
        .\pc_reg[3]_0 (fetch_unit_n_74),
        .\pc_reg[3]_1 ({fetch_unit_n_81,fetch_unit_n_82,fetch_unit_n_83,fetch_unit_n_84}),
        .\pc_reg[4] (fetch_unit_n_73),
        .\pc_reg[4]_0 ({next_pc[4:3],next_pc[1]}),
        .\pc_reg[5] ({fetch_unit_n_71,fetch_unit_n_72}),
        .\pc_reg[5]_0 (registers_n_34),
        .\pc_reg[6] ({fetch_unit_n_66,fetch_unit_n_67}),
        .\pc_reg[6]_0 ({fetch_unit_n_78,fetch_unit_n_79,fetch_unit_n_80}),
        .\pc_reg[6]_1 (registers_n_33),
        .\pc_reg[7] ({fetch_unit_n_75,fetch_unit_n_76,fetch_unit_n_77}),
        .\pc_reg[7]_0 (controller_n_7),
        .\pc_reg[7]_1 (registers_n_32),
        .\pc_reg[7]_2 (E),
        .read_data0({read_data0[15],read_data0[11:0]}),
        .\registers_reg[0][10] (datapath_n_56),
        .\registers_reg[0][11] (datapath_n_57),
        .\registers_reg[0][11]_i_2 (data0),
        .\registers_reg[0][15]_i_14 (b),
        .\registers_reg[0][8] (datapath_n_50),
        .\registers_reg[0][9] (datapath_n_55));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[0] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(fetch_unit_n_7),
        .Q(last_write_address[0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[1] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(p_0_in[0]),
        .Q(last_write_address[1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[2] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(p_0_in[1]),
        .Q(last_write_address[2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[3] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(p_0_in[2]),
        .Q(last_write_address[3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[4] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(p_0_in[3]),
        .Q(last_write_address[4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[5] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(p_0_in[4]),
        .Q(last_write_address[5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[6] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(p_0_in[5]),
        .Q(last_write_address[6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_address_reg[7] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(p_0_in[6]),
        .Q(last_write_address[7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[0] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[0]),
        .Q(last_write_data[0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[1] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[1]),
        .Q(last_write_data[1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[2] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[2]),
        .Q(last_write_data[2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[3] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[3]),
        .Q(last_write_data[3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[4] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[4]),
        .Q(last_write_data[4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[5] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[5]),
        .Q(last_write_data[5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[6] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[6]),
        .Q(last_write_data[6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \last_write_data_reg[7] 
       (.C(CLK),
        .CE(last_write_address0),
        .D(b[7]),
        .Q(last_write_data[7]),
        .R(cpu_reset));
  next_pc_logic next_pc_unit
       (.DI({fetch_unit_n_62,fetch_unit_n_63,fetch_unit_n_64}),
        .\ir_reg[11] ({next_pc[4:3],next_pc[1]}),
        .\pc_reg[1] (fetch_unit_n_65),
        .\pc_reg[1]_0 (controller_n_7),
        .\pc_reg[1]_1 (fetch_unit_n_61),
        .\pc_reg[1]_2 (registers_n_38),
        .\pc_reg[3] (registers_n_36),
        .\pc_reg[3]_0 (fetch_unit_n_74),
        .\pc_reg[4] ({fetch_unit_n_81,fetch_unit_n_82,fetch_unit_n_83,fetch_unit_n_84}),
        .\pc_reg[4]_0 ({fetch_unit_n_68,fetch_unit_n_69,fetch_unit_n_70}),
        .\pc_reg[4]_1 ({fetch_unit_n_85,fetch_unit_n_86,fetch_unit_n_87,fetch_unit_n_88}),
        .\pc_reg[4]_2 (registers_n_35),
        .\pc_reg[4]_3 (fetch_unit_n_73),
        .\pc_reg[5] ({p_3_in[7:5],p_3_in[2]}),
        .\pc_reg[6] ({p_1_in[7:5],p_1_in[2]}),
        .\pc_reg[7] ({fetch_unit_n_66,fetch_unit_n_67}),
        .\pc_reg[7]_0 ({fetch_unit_n_75,fetch_unit_n_76,fetch_unit_n_77}),
        .\pc_reg[7]_1 ({fetch_unit_n_71,fetch_unit_n_72}),
        .\pc_reg[7]_2 ({fetch_unit_n_78,fetch_unit_n_79,fetch_unit_n_80}));
  register_file registers
       (.CLK(CLK),
        .D(write_data),
        .E(fetch_unit_n_95),
        .\a_reg[15] ({sel0,ir[8:6]}),
        .cpu_reset(cpu_reset),
        .\ir_reg[11] ({registers_n_16,registers_n_17,registers_n_18,registers_n_19,registers_n_20,registers_n_21,registers_n_22,registers_n_23,registers_n_24,registers_n_25,registers_n_26,registers_n_27,registers_n_28,registers_n_29,registers_n_30,registers_n_31}),
        .\ir_reg[11]_0 (registers_n_32),
        .\ir_reg[11]_1 (registers_n_33),
        .\ir_reg[11]_2 (registers_n_34),
        .\ir_reg[11]_3 (registers_n_35),
        .\ir_reg[11]_4 (registers_n_36),
        .\ir_reg[11]_5 (registers_n_37),
        .\ir_reg[11]_6 (registers_n_38),
        .\ir_reg[8] ({registers_n_0,registers_n_1,registers_n_2,registers_n_3,registers_n_4,registers_n_5,registers_n_6,registers_n_7,registers_n_8,registers_n_9,registers_n_10,registers_n_11,registers_n_12,registers_n_13,registers_n_14,registers_n_15}),
        .\registers_reg[1][15]_0 (\registers[1]_4 ),
        .\registers_reg[2][15]_0 (\registers[2]_0 ),
        .\registers_reg[3][0]_0 (registers_n_39),
        .\registers_reg[3][0]_1 (fetch_unit_n_97),
        .\registers_reg[4][15]_0 (\registers[4]_1 ),
        .\registers_reg[5][15]_0 (\registers[5]_3 ),
        .\registers_reg[6][0]_0 (fetch_unit_n_96),
        .\registers_reg[7][0]_0 (registers_n_40),
        .\registers_reg[7][15]_0 (\registers[7]_2 ));
endmodule

module data_memory
   (read_data0,
    started_reg,
    stable_button_reg,
    \FSM_onehot_state_reg[4] ,
    digit_select_reg,
    digit_select_reg_0,
    CLK,
    Q,
    last_write_address0,
    A,
    out,
    \SEG_OUT_OBUF[6]_inst_i_1 ,
    started,
    \SEG_OUT_OBUF[6]_inst_i_1_0 ,
    address_button,
    \SEG_OUT_OBUF[6]_inst_i_2_0 ,
    cpu_reset,
    \SEG_OUT_OBUF[6]_inst_i_3 ,
    \SEG_OUT_OBUF[6]_inst_i_3_0 ,
    CATHODE_OBUF,
    \SEG_OUT_OBUF[6]_inst_i_5 ,
    \SEG_OUT_OBUF[6]_inst_i_4 );
  output [15:0]read_data0;
  output started_reg;
  output stable_button_reg;
  output \FSM_onehot_state_reg[4] ;
  output digit_select_reg;
  output digit_select_reg_0;
  input CLK;
  input [15:0]Q;
  input last_write_address0;
  input [6:0]A;
  input [3:0]out;
  input \SEG_OUT_OBUF[6]_inst_i_1 ;
  input started;
  input \SEG_OUT_OBUF[6]_inst_i_1_0 ;
  input address_button;
  input [3:0]\SEG_OUT_OBUF[6]_inst_i_2_0 ;
  input cpu_reset;
  input [0:0]\SEG_OUT_OBUF[6]_inst_i_3 ;
  input [1:0]\SEG_OUT_OBUF[6]_inst_i_3_0 ;
  input CATHODE_OBUF;
  input \SEG_OUT_OBUF[6]_inst_i_5 ;
  input \SEG_OUT_OBUF[6]_inst_i_4 ;

  wire [6:0]A;
  wire CATHODE_OBUF;
  wire CLK;
  wire \FSM_onehot_state_reg[4] ;
  wire [15:0]Q;
  wire \SEG_OUT_OBUF[6]_inst_i_1 ;
  wire \SEG_OUT_OBUF[6]_inst_i_1_0 ;
  wire [3:0]\SEG_OUT_OBUF[6]_inst_i_2_0 ;
  wire [0:0]\SEG_OUT_OBUF[6]_inst_i_3 ;
  wire [1:0]\SEG_OUT_OBUF[6]_inst_i_3_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_4 ;
  wire \SEG_OUT_OBUF[6]_inst_i_5 ;
  wire \SEG_OUT_OBUF[6]_inst_i_7_n_0 ;
  wire \SEG_OUT_OBUF[6]_inst_i_8_n_0 ;
  wire address_button;
  wire cpu_reset;
  wire digit_select_reg;
  wire digit_select_reg_0;
  wire last_write_address0;
  wire [3:0]out;
  wire [15:0]read_data0;
  wire stable_button_reg;
  wire started;
  wire started_reg;
  wire [7:0]view_data0;
  wire NLW_words_reg_0_127_10_10_DPO_UNCONNECTED;
  wire NLW_words_reg_0_127_11_11_DPO_UNCONNECTED;
  wire NLW_words_reg_0_127_12_12_DPO_UNCONNECTED;
  wire NLW_words_reg_0_127_13_13_DPO_UNCONNECTED;
  wire NLW_words_reg_0_127_14_14_DPO_UNCONNECTED;
  wire NLW_words_reg_0_127_15_15_DPO_UNCONNECTED;
  wire NLW_words_reg_0_127_8_8_DPO_UNCONNECTED;
  wire NLW_words_reg_0_127_9_9_DPO_UNCONNECTED;

  LUT6 #(
    .INIT(64'h0C0C04F7FFFF04F7)) 
    \SEG_OUT_OBUF[6]_inst_i_11 
       (.I0(view_data0[4]),
        .I1(\SEG_OUT_OBUF[6]_inst_i_3 ),
        .I2(cpu_reset),
        .I3(\SEG_OUT_OBUF[6]_inst_i_3_0 [1]),
        .I4(address_button),
        .I5(\SEG_OUT_OBUF[6]_inst_i_2_0 [2]),
        .O(\FSM_onehot_state_reg[4] ));
  LUT5 #(
    .INIT(32'h77AF7777)) 
    \SEG_OUT_OBUF[6]_inst_i_12 
       (.I0(address_button),
        .I1(\SEG_OUT_OBUF[6]_inst_i_2_0 [0]),
        .I2(view_data0[0]),
        .I3(cpu_reset),
        .I4(\SEG_OUT_OBUF[6]_inst_i_3 ),
        .O(stable_button_reg));
  LUT6 #(
    .INIT(64'h00000000FFFF47FF)) 
    \SEG_OUT_OBUF[6]_inst_i_16 
       (.I0(view_data0[7]),
        .I1(CATHODE_OBUF),
        .I2(view_data0[3]),
        .I3(\SEG_OUT_OBUF[6]_inst_i_3 ),
        .I4(cpu_reset),
        .I5(\SEG_OUT_OBUF[6]_inst_i_4 ),
        .O(digit_select_reg_0));
  LUT6 #(
    .INIT(64'h00000000FFFF47FF)) 
    \SEG_OUT_OBUF[6]_inst_i_18 
       (.I0(view_data0[6]),
        .I1(CATHODE_OBUF),
        .I2(view_data0[2]),
        .I3(\SEG_OUT_OBUF[6]_inst_i_3 ),
        .I4(cpu_reset),
        .I5(\SEG_OUT_OBUF[6]_inst_i_5 ),
        .O(digit_select_reg));
  LUT5 #(
    .INIT(32'h4F4FFF4F)) 
    \SEG_OUT_OBUF[6]_inst_i_2 
       (.I0(\SEG_OUT_OBUF[6]_inst_i_1 ),
        .I1(\SEG_OUT_OBUF[6]_inst_i_7_n_0 ),
        .I2(started),
        .I3(\SEG_OUT_OBUF[6]_inst_i_8_n_0 ),
        .I4(\SEG_OUT_OBUF[6]_inst_i_1_0 ),
        .O(started_reg));
  LUT6 #(
    .INIT(64'h0C0C04F7FFFF04F7)) 
    \SEG_OUT_OBUF[6]_inst_i_7 
       (.I0(view_data0[1]),
        .I1(\SEG_OUT_OBUF[6]_inst_i_3 ),
        .I2(cpu_reset),
        .I3(\SEG_OUT_OBUF[6]_inst_i_3_0 [0]),
        .I4(address_button),
        .I5(\SEG_OUT_OBUF[6]_inst_i_2_0 [1]),
        .O(\SEG_OUT_OBUF[6]_inst_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h77AF7777)) 
    \SEG_OUT_OBUF[6]_inst_i_8 
       (.I0(address_button),
        .I1(\SEG_OUT_OBUF[6]_inst_i_2_0 [3]),
        .I2(view_data0[5]),
        .I3(cpu_reset),
        .I4(\SEG_OUT_OBUF[6]_inst_i_3 ),
        .O(\SEG_OUT_OBUF[6]_inst_i_8_n_0 ));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "0" *) 
  RAM128X1D_UNIQ_BASE_ words_reg_0_127_0_0
       (.A(A),
        .D(Q[0]),
        .DPO(view_data0[0]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[0]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "10" *) 
  (* ram_slice_end = "10" *) 
  RAM128X1D_HD61 words_reg_0_127_10_10
       (.A(A),
        .D(Q[10]),
        .DPO(NLW_words_reg_0_127_10_10_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[10]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "11" *) 
  (* ram_slice_end = "11" *) 
  RAM128X1D_HD62 words_reg_0_127_11_11
       (.A(A),
        .D(Q[11]),
        .DPO(NLW_words_reg_0_127_11_11_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[11]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "12" *) 
  (* ram_slice_end = "12" *) 
  RAM128X1D_HD63 words_reg_0_127_12_12
       (.A(A),
        .D(Q[12]),
        .DPO(NLW_words_reg_0_127_12_12_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[12]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "13" *) 
  (* ram_slice_end = "13" *) 
  RAM128X1D_HD64 words_reg_0_127_13_13
       (.A(A),
        .D(Q[13]),
        .DPO(NLW_words_reg_0_127_13_13_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[13]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "14" *) 
  (* ram_slice_end = "14" *) 
  RAM128X1D_HD65 words_reg_0_127_14_14
       (.A(A),
        .D(Q[14]),
        .DPO(NLW_words_reg_0_127_14_14_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[14]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "15" *) 
  (* ram_slice_end = "15" *) 
  RAM128X1D_HD66 words_reg_0_127_15_15
       (.A(A),
        .D(Q[15]),
        .DPO(NLW_words_reg_0_127_15_15_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[15]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "1" *) 
  (* ram_slice_end = "1" *) 
  RAM128X1D_HD67 words_reg_0_127_1_1
       (.A(A),
        .D(Q[1]),
        .DPO(view_data0[1]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[1]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "2" *) 
  (* ram_slice_end = "2" *) 
  RAM128X1D_HD68 words_reg_0_127_2_2
       (.A(A),
        .D(Q[2]),
        .DPO(view_data0[2]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[2]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "3" *) 
  (* ram_slice_end = "3" *) 
  RAM128X1D_HD69 words_reg_0_127_3_3
       (.A(A),
        .D(Q[3]),
        .DPO(view_data0[3]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[3]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "4" *) 
  (* ram_slice_end = "4" *) 
  RAM128X1D_HD70 words_reg_0_127_4_4
       (.A(A),
        .D(Q[4]),
        .DPO(view_data0[4]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[4]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "5" *) 
  (* ram_slice_end = "5" *) 
  RAM128X1D_HD71 words_reg_0_127_5_5
       (.A(A),
        .D(Q[5]),
        .DPO(view_data0[5]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[5]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "6" *) 
  (* ram_slice_end = "6" *) 
  RAM128X1D_HD72 words_reg_0_127_6_6
       (.A(A),
        .D(Q[6]),
        .DPO(view_data0[6]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[6]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "7" *) 
  (* ram_slice_end = "7" *) 
  RAM128X1D_HD73 words_reg_0_127_7_7
       (.A(A),
        .D(Q[7]),
        .DPO(view_data0[7]),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[7]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "8" *) 
  (* ram_slice_end = "8" *) 
  RAM128X1D_HD74 words_reg_0_127_8_8
       (.A(A),
        .D(Q[8]),
        .DPO(NLW_words_reg_0_127_8_8_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[8]),
        .WCLK(CLK),
        .WE(last_write_address0));
  (* INIT = "128'h00000000000000000000000000000000" *) 
  (* RTL_RAM_BITS = "2048" *) 
  (* RTL_RAM_NAME = "board_wrapper/processor/data_memory_unit/words_reg" *) 
  (* RTL_RAM_STYLE = "auto" *) 
  (* RTL_RAM_TYPE = "RAM_TDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "127" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "9" *) 
  (* ram_slice_end = "9" *) 
  RAM128X1D_HD75 words_reg_0_127_9_9
       (.A(A),
        .D(Q[9]),
        .DPO(NLW_words_reg_0_127_9_9_DPO_UNCONNECTED),
        .DPRA({1'b0,1'b0,1'b0,out}),
        .SPO(read_data0[9]),
        .WCLK(CLK),
        .WE(last_write_address0));
endmodule

module datapath_registers
   (\a_reg[10]_0 ,
    Q,
    \b_reg[15]_0 ,
    \a_reg[7]_0 ,
    \a_reg[6]_0 ,
    DI,
    \a_reg[6]_1 ,
    \b_reg[15]_1 ,
    \a_reg[7]_1 ,
    \a_reg[14]_0 ,
    \a_reg[8]_0 ,
    \a_reg[10]_1 ,
    \a_reg[10]_2 ,
    \b_reg[15]_2 ,
    \a_reg[11]_0 ,
    \a_reg[14]_1 ,
    \a_reg[0]_0 ,
    \a_reg[3]_0 ,
    \a_reg[2]_0 ,
    \a_reg[3]_1 ,
    \a_reg[4]_0 ,
    \a_reg[1]_0 ,
    \run_count_reg[0] ,
    \run_count_reg[8] ,
    \run_count_reg[6] ,
    \a_reg[15]_0 ,
    \a_reg[3]_2 ,
    \a_reg[7]_2 ,
    \a_reg[11]_1 ,
    D,
    \result0_inferred__0/i__carry__2 ,
    \result0_inferred__0/i__carry__2_0 ,
    \last_write_address_reg[6] ,
    \last_write_address_reg[6]_0 ,
    \last_write_address_reg[6]_1 ,
    \registers_reg[0][10]_i_2 ,
    \registers_reg[0][12] ,
    data1,
    \registers_reg[0][12]_i_2_0 ,
    \registers_reg[0][13]_i_2_0 ,
    \registers_reg[0][14]_i_2_0 ,
    \registers[0][15]_i_9_0 ,
    \result0_inferred__4/i__carry ,
    \result0_inferred__0/i__carry__0 ,
    \result0_inferred__4/i__carry_0 ,
    \result0_inferred__4/i__carry_1 ,
    CO,
    \a_reg[0]_1 ,
    S,
    words_reg_0_127_0_0_i_19,
    \registers[0][8]_i_3 ,
    \registers[0][12]_i_3_0 ,
    alu_or_mem,
    read_data0,
    \registers_reg[0][12]_0 ,
    datapath_enable,
    \b_reg[15]_3 ,
    CLK,
    \a_reg[15]_1 );
  output [3:0]\a_reg[10]_0 ;
  output [15:0]Q;
  output [15:0]\b_reg[15]_0 ;
  output [3:0]\a_reg[7]_0 ;
  output \a_reg[6]_0 ;
  output [3:0]DI;
  output \a_reg[6]_1 ;
  output [3:0]\b_reg[15]_1 ;
  output \a_reg[7]_1 ;
  output [3:0]\a_reg[14]_0 ;
  output \a_reg[8]_0 ;
  output \a_reg[10]_1 ;
  output \a_reg[10]_2 ;
  output [1:0]\b_reg[15]_2 ;
  output [11:0]\a_reg[11]_0 ;
  output \a_reg[14]_1 ;
  output \a_reg[0]_0 ;
  output \a_reg[3]_0 ;
  output \a_reg[2]_0 ;
  output \a_reg[3]_1 ;
  output \a_reg[4]_0 ;
  output \a_reg[1]_0 ;
  output \run_count_reg[0] ;
  output \run_count_reg[8] ;
  output \run_count_reg[6] ;
  output [2:0]\a_reg[15]_0 ;
  output [1:0]\a_reg[3]_2 ;
  output [1:0]\a_reg[7]_2 ;
  output [2:0]\a_reg[11]_1 ;
  output [2:0]D;
  input \result0_inferred__0/i__carry__2 ;
  input \result0_inferred__0/i__carry__2_0 ;
  input \last_write_address_reg[6] ;
  input \last_write_address_reg[6]_0 ;
  input \last_write_address_reg[6]_1 ;
  input \registers_reg[0][10]_i_2 ;
  input \registers_reg[0][12] ;
  input [3:0]data1;
  input \registers_reg[0][12]_i_2_0 ;
  input \registers_reg[0][13]_i_2_0 ;
  input \registers_reg[0][14]_i_2_0 ;
  input \registers[0][15]_i_9_0 ;
  input \result0_inferred__4/i__carry ;
  input [5:0]\result0_inferred__0/i__carry__0 ;
  input \result0_inferred__4/i__carry_0 ;
  input \result0_inferred__4/i__carry_1 ;
  input [0:0]CO;
  input [23:0]\a_reg[0]_1 ;
  input [1:0]S;
  input [1:0]words_reg_0_127_0_0_i_19;
  input [2:0]\registers[0][8]_i_3 ;
  input [2:0]\registers[0][12]_i_3_0 ;
  input alu_or_mem;
  input [2:0]read_data0;
  input \registers_reg[0][12]_0 ;
  input datapath_enable;
  input [15:0]\b_reg[15]_3 ;
  input CLK;
  input [15:0]\a_reg[15]_1 ;

  wire CLK;
  wire [0:0]CO;
  wire [2:0]D;
  wire [3:0]DI;
  wire [15:0]Q;
  wire [1:0]S;
  wire \a_reg[0]_0 ;
  wire [23:0]\a_reg[0]_1 ;
  wire [3:0]\a_reg[10]_0 ;
  wire \a_reg[10]_1 ;
  wire \a_reg[10]_2 ;
  wire [11:0]\a_reg[11]_0 ;
  wire [2:0]\a_reg[11]_1 ;
  wire [3:0]\a_reg[14]_0 ;
  wire \a_reg[14]_1 ;
  wire [2:0]\a_reg[15]_0 ;
  wire [15:0]\a_reg[15]_1 ;
  wire \a_reg[1]_0 ;
  wire \a_reg[2]_0 ;
  wire \a_reg[3]_0 ;
  wire \a_reg[3]_1 ;
  wire [1:0]\a_reg[3]_2 ;
  wire \a_reg[4]_0 ;
  wire \a_reg[6]_0 ;
  wire \a_reg[6]_1 ;
  wire [3:0]\a_reg[7]_0 ;
  wire \a_reg[7]_1 ;
  wire [1:0]\a_reg[7]_2 ;
  wire \a_reg[8]_0 ;
  wire alu_or_mem;
  wire \b[15]_i_10_n_0 ;
  wire \b[15]_i_11_n_0 ;
  wire \b[15]_i_9_n_0 ;
  wire [15:0]\b_reg[15]_0 ;
  wire [3:0]\b_reg[15]_1 ;
  wire [1:0]\b_reg[15]_2 ;
  wire [15:0]\b_reg[15]_3 ;
  wire [15:12]data0;
  wire [3:0]data1;
  wire datapath_enable;
  wire equal0_carry__0_i_3_n_0;
  wire equal0_carry__0_i_4_n_0;
  wire equal0_carry_i_5_n_0;
  wire equal0_carry_i_6_n_0;
  wire equal0_carry_i_7_n_0;
  wire equal0_carry_i_8_n_0;
  wire equal0_carry_i_9_n_0;
  wire i__carry_i_12_n_0;
  wire i__carry_i_13_n_0;
  wire i__carry_i_14_n_0;
  wire \last_write_address_reg[6] ;
  wire \last_write_address_reg[6]_0 ;
  wire \last_write_address_reg[6]_1 ;
  wire [2:0]read_data0;
  wire \registers[0][11]_i_8_n_0 ;
  wire [2:0]\registers[0][12]_i_3_0 ;
  wire \registers[0][12]_i_3_n_0 ;
  wire \registers[0][12]_i_4_n_0 ;
  wire \registers[0][12]_i_6_n_0 ;
  wire \registers[0][13]_i_3_n_0 ;
  wire \registers[0][13]_i_4_n_0 ;
  wire \registers[0][14]_i_3_n_0 ;
  wire \registers[0][14]_i_4_n_0 ;
  wire \registers[0][15]_i_12_n_0 ;
  wire \registers[0][15]_i_13_n_0 ;
  wire \registers[0][15]_i_19_n_0 ;
  wire \registers[0][15]_i_9_0 ;
  wire [2:0]\registers[0][8]_i_3 ;
  wire \registers_reg[0][10]_i_2 ;
  wire \registers_reg[0][11]_i_5_n_0 ;
  wire \registers_reg[0][12] ;
  wire \registers_reg[0][12]_0 ;
  wire \registers_reg[0][12]_i_2_0 ;
  wire \registers_reg[0][12]_i_2_n_0 ;
  wire \registers_reg[0][13]_i_2_0 ;
  wire \registers_reg[0][13]_i_2_n_0 ;
  wire \registers_reg[0][14]_i_2_0 ;
  wire \registers_reg[0][14]_i_2_n_0 ;
  wire [5:0]\result0_inferred__0/i__carry__0 ;
  wire \result0_inferred__0/i__carry__2 ;
  wire \result0_inferred__0/i__carry__2_0 ;
  wire \result0_inferred__4/i__carry ;
  wire \result0_inferred__4/i__carry_0 ;
  wire \result0_inferred__4/i__carry_1 ;
  wire \run_count_reg[0] ;
  wire \run_count_reg[6] ;
  wire \run_count_reg[8] ;
  wire [1:0]words_reg_0_127_0_0_i_19;
  wire words_reg_0_127_0_0_i_27_n_0;
  wire words_reg_0_127_0_0_i_30_n_0;
  wire words_reg_0_127_0_0_i_34_n_0;
  wire words_reg_0_127_0_0_i_36_n_0;
  wire words_reg_0_127_0_0_i_39_n_0;
  wire words_reg_0_127_0_0_i_41_n_0;
  wire words_reg_0_127_0_0_i_43_n_0;
  wire words_reg_0_127_0_0_i_45_n_0;
  wire [2:0]\NLW_registers_reg[0][11]_i_5_CO_UNCONNECTED ;
  wire [3:0]\NLW_registers_reg[0][15]_i_14_CO_UNCONNECTED ;
  wire [2:0]NLW_words_reg_0_127_0_0_i_27_CO_UNCONNECTED;
  wire [2:0]NLW_words_reg_0_127_0_0_i_30_CO_UNCONNECTED;

  FDRE #(
    .INIT(1'b0)) 
    \a_reg[0] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [0]),
        .Q(Q[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[10] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [10]),
        .Q(Q[10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[11] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [11]),
        .Q(Q[11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[12] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [12]),
        .Q(Q[12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[13] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [13]),
        .Q(Q[13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[14] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [14]),
        .Q(Q[14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[15] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [15]),
        .Q(Q[15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[1] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [1]),
        .Q(Q[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[2] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [2]),
        .Q(Q[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[3] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [3]),
        .Q(Q[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[4] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [4]),
        .Q(Q[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[5] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [5]),
        .Q(Q[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[6] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [6]),
        .Q(Q[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[7] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [7]),
        .Q(Q[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[8] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [8]),
        .Q(Q[8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \a_reg[9] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\a_reg[15]_1 [9]),
        .Q(Q[9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hDFFF)) 
    \b[15]_i_10 
       (.I0(\a_reg[0]_1 [3]),
        .I1(\a_reg[0]_1 [22]),
        .I2(\a_reg[0]_1 [12]),
        .I3(\a_reg[0]_1 [15]),
        .O(\b[15]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \b[15]_i_11 
       (.I0(\a_reg[0]_1 [19]),
        .I1(\a_reg[0]_1 [18]),
        .I2(\a_reg[0]_1 [17]),
        .I3(\a_reg[0]_1 [11]),
        .O(\b[15]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'h00000004)) 
    \b[15]_i_3 
       (.I0(\a_reg[0]_1 [6]),
        .I1(\a_reg[0]_1 [23]),
        .I2(\a_reg[0]_1 [7]),
        .I3(\a_reg[0]_1 [14]),
        .I4(\b[15]_i_9_n_0 ),
        .O(\run_count_reg[6] ));
  LUT5 #(
    .INIT(32'hFFFFF7FF)) 
    \b[15]_i_4 
       (.I0(\a_reg[0]_1 [0]),
        .I1(\a_reg[0]_1 [4]),
        .I2(\a_reg[0]_1 [5]),
        .I3(\a_reg[0]_1 [13]),
        .I4(\b[15]_i_10_n_0 ),
        .O(\run_count_reg[0] ));
  LUT5 #(
    .INIT(32'hFFFFBFFF)) 
    \b[15]_i_5 
       (.I0(\a_reg[0]_1 [8]),
        .I1(\a_reg[0]_1 [20]),
        .I2(\a_reg[0]_1 [10]),
        .I3(\a_reg[0]_1 [21]),
        .I4(\b[15]_i_11_n_0 ),
        .O(\run_count_reg[8] ));
  LUT4 #(
    .INIT(16'hFFF7)) 
    \b[15]_i_9 
       (.I0(\a_reg[0]_1 [1]),
        .I1(\a_reg[0]_1 [2]),
        .I2(\a_reg[0]_1 [9]),
        .I3(\a_reg[0]_1 [16]),
        .O(\b[15]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[0] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [0]),
        .Q(\b_reg[15]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[10] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [10]),
        .Q(\b_reg[15]_0 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[11] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [11]),
        .Q(\b_reg[15]_0 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[12] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [12]),
        .Q(\b_reg[15]_0 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[13] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [13]),
        .Q(\b_reg[15]_0 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[14] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [14]),
        .Q(\b_reg[15]_0 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[15] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [15]),
        .Q(\b_reg[15]_0 [15]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[1] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [1]),
        .Q(\b_reg[15]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[2] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [2]),
        .Q(\b_reg[15]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[3] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [3]),
        .Q(\b_reg[15]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[4] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [4]),
        .Q(\b_reg[15]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[5] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [5]),
        .Q(\b_reg[15]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[6] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [6]),
        .Q(\b_reg[15]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[7] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [7]),
        .Q(\b_reg[15]_0 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[8] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [8]),
        .Q(\b_reg[15]_0 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \b_reg[9] 
       (.C(CLK),
        .CE(datapath_enable),
        .D(\b_reg[15]_3 [9]),
        .Q(\b_reg[15]_0 [9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h2FD0)) 
    equal0_carry__0_i_1
       (.I0(\b_reg[15]_0 [15]),
        .I1(\result0_inferred__0/i__carry__2 ),
        .I2(\result0_inferred__0/i__carry__2_0 ),
        .I3(Q[15]),
        .O(\b_reg[15]_2 [1]));
  LUT6 #(
    .INIT(64'h0808800880808080)) 
    equal0_carry__0_i_2
       (.I0(equal0_carry__0_i_3_n_0),
        .I1(equal0_carry__0_i_4_n_0),
        .I2(Q[12]),
        .I3(\b_reg[15]_0 [12]),
        .I4(\result0_inferred__0/i__carry__2 ),
        .I5(\result0_inferred__0/i__carry__2_0 ),
        .O(\b_reg[15]_2 [0]));
  LUT4 #(
    .INIT(16'h59AA)) 
    equal0_carry__0_i_3
       (.I0(Q[14]),
        .I1(\b_reg[15]_0 [14]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(equal0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h59AA)) 
    equal0_carry__0_i_4
       (.I0(Q[13]),
        .I1(\b_reg[15]_0 [13]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(equal0_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h0808800880808080)) 
    equal0_carry_i_1
       (.I0(equal0_carry_i_5_n_0),
        .I1(equal0_carry_i_6_n_0),
        .I2(Q[10]),
        .I3(\b_reg[15]_0 [10]),
        .I4(\result0_inferred__0/i__carry__2 ),
        .I5(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[10]_0 [3]));
  LUT6 #(
    .INIT(64'h0808800880808080)) 
    equal0_carry_i_2
       (.I0(equal0_carry_i_7_n_0),
        .I1(equal0_carry_i_8_n_0),
        .I2(Q[6]),
        .I3(\b_reg[15]_0 [6]),
        .I4(\result0_inferred__0/i__carry__2 ),
        .I5(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[10]_0 [2]));
  LUT6 #(
    .INIT(64'h8080800808088008)) 
    equal0_carry_i_3
       (.I0(i__carry_i_13_n_0),
        .I1(i__carry_i_12_n_0),
        .I2(Q[4]),
        .I3(\b_reg[15]_0 [4]),
        .I4(\result0_inferred__0/i__carry__2 ),
        .I5(\result0_inferred__0/i__carry__0 [4]),
        .O(\a_reg[10]_0 [1]));
  LUT6 #(
    .INIT(64'h00000000A9590000)) 
    equal0_carry_i_4
       (.I0(Q[2]),
        .I1(\b_reg[15]_0 [2]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [2]),
        .I4(i__carry_i_14_n_0),
        .I5(equal0_carry_i_9_n_0),
        .O(\a_reg[10]_0 [0]));
  LUT4 #(
    .INIT(16'h59AA)) 
    equal0_carry_i_5
       (.I0(Q[9]),
        .I1(\b_reg[15]_0 [9]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(equal0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h59AA)) 
    equal0_carry_i_6
       (.I0(Q[11]),
        .I1(\b_reg[15]_0 [11]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(equal0_carry_i_6_n_0));
  LUT4 #(
    .INIT(16'h59AA)) 
    equal0_carry_i_7
       (.I0(Q[8]),
        .I1(\b_reg[15]_0 [8]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(equal0_carry_i_7_n_0));
  LUT4 #(
    .INIT(16'h59AA)) 
    equal0_carry_i_8
       (.I0(Q[7]),
        .I1(\b_reg[15]_0 [7]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(equal0_carry_i_8_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    equal0_carry_i_9
       (.I0(Q[0]),
        .I1(\b_reg[15]_0 [0]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [0]),
        .O(equal0_carry_i_9_n_0));
  LUT6 #(
    .INIT(64'hF4550000FF550400)) 
    i__carry__0_i_1
       (.I0(Q[14]),
        .I1(\b_reg[15]_0 [14]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[15]),
        .I5(\b_reg[15]_0 [15]),
        .O(\a_reg[14]_0 [3]));
  LUT4 #(
    .INIT(16'h59AA)) 
    i__carry__0_i_1__0
       (.I0(Q[7]),
        .I1(\b_reg[15]_0 [7]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[7]_2 [1]));
  LUT6 #(
    .INIT(64'h04550FFF005504FF)) 
    i__carry__0_i_2
       (.I0(Q[12]),
        .I1(\b_reg[15]_0 [12]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[13]),
        .I5(\b_reg[15]_0 [13]),
        .O(\a_reg[14]_0 [2]));
  LUT6 #(
    .INIT(64'h04550FFF005504FF)) 
    i__carry__0_i_3
       (.I0(Q[10]),
        .I1(\b_reg[15]_0 [10]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[11]),
        .I5(\b_reg[15]_0 [11]),
        .O(\a_reg[14]_0 [1]));
  LUT4 #(
    .INIT(16'hA959)) 
    i__carry__0_i_3__0
       (.I0(Q[5]),
        .I1(\b_reg[15]_0 [5]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [5]),
        .O(\a_reg[7]_2 [0]));
  LUT6 #(
    .INIT(64'h04550FFF005504FF)) 
    i__carry__0_i_4
       (.I0(Q[8]),
        .I1(\b_reg[15]_0 [8]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[9]),
        .I5(\b_reg[15]_0 [9]),
        .O(\a_reg[14]_0 [0]));
  LUT6 #(
    .INIT(64'h0C9C0C0C30003090)) 
    i__carry__0_i_5
       (.I0(\b_reg[15]_0 [15]),
        .I1(Q[15]),
        .I2(\result0_inferred__0/i__carry__2_0 ),
        .I3(\result0_inferred__0/i__carry__2 ),
        .I4(\b_reg[15]_0 [14]),
        .I5(Q[14]),
        .O(\b_reg[15]_1 [3]));
  LUT6 #(
    .INIT(64'h09AA500000AA5900)) 
    i__carry__0_i_6
       (.I0(Q[13]),
        .I1(\b_reg[15]_0 [13]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[12]),
        .I5(\b_reg[15]_0 [12]),
        .O(\b_reg[15]_1 [2]));
  LUT6 #(
    .INIT(64'h09AA500000AA5900)) 
    i__carry__0_i_7
       (.I0(Q[11]),
        .I1(\b_reg[15]_0 [11]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[10]),
        .I5(\b_reg[15]_0 [10]),
        .O(\b_reg[15]_1 [1]));
  LUT6 #(
    .INIT(64'h0C9C0C0C30003090)) 
    i__carry__0_i_8
       (.I0(\b_reg[15]_0 [9]),
        .I1(Q[9]),
        .I2(\result0_inferred__0/i__carry__2_0 ),
        .I3(\result0_inferred__0/i__carry__2 ),
        .I4(\b_reg[15]_0 [8]),
        .I5(Q[8]),
        .O(\b_reg[15]_1 [0]));
  LUT4 #(
    .INIT(16'h59AA)) 
    i__carry__1_i_1
       (.I0(Q[11]),
        .I1(\b_reg[15]_0 [11]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[11]_1 [2]));
  LUT4 #(
    .INIT(16'h59AA)) 
    i__carry__1_i_3
       (.I0(Q[9]),
        .I1(\b_reg[15]_0 [9]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[11]_1 [1]));
  LUT4 #(
    .INIT(16'h59AA)) 
    i__carry__1_i_4
       (.I0(Q[8]),
        .I1(\b_reg[15]_0 [8]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[11]_1 [0]));
  LUT4 #(
    .INIT(16'h59AA)) 
    i__carry__2_i_1
       (.I0(Q[15]),
        .I1(\b_reg[15]_0 [15]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[15]_0 [2]));
  LUT4 #(
    .INIT(16'h59AA)) 
    i__carry__2_i_2
       (.I0(Q[14]),
        .I1(\b_reg[15]_0 [14]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[15]_0 [1]));
  LUT4 #(
    .INIT(16'h59AA)) 
    i__carry__2_i_3
       (.I0(Q[13]),
        .I1(\b_reg[15]_0 [13]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\a_reg[15]_0 [0]));
  LUT6 #(
    .INIT(64'h04550FFF005504FF)) 
    i__carry_i_1
       (.I0(Q[6]),
        .I1(\b_reg[15]_0 [6]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[7]),
        .I5(\b_reg[15]_0 [7]),
        .O(DI[3]));
  LUT4 #(
    .INIT(16'hA959)) 
    i__carry_i_12
       (.I0(Q[5]),
        .I1(\b_reg[15]_0 [5]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [5]),
        .O(i__carry_i_12_n_0));
  LUT4 #(
    .INIT(16'hA959)) 
    i__carry_i_13
       (.I0(Q[3]),
        .I1(\b_reg[15]_0 [3]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [3]),
        .O(i__carry_i_13_n_0));
  LUT4 #(
    .INIT(16'hA959)) 
    i__carry_i_14
       (.I0(Q[1]),
        .I1(\b_reg[15]_0 [1]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [1]),
        .O(i__carry_i_14_n_0));
  LUT4 #(
    .INIT(16'hA959)) 
    i__carry_i_1__0
       (.I0(Q[3]),
        .I1(\b_reg[15]_0 [3]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [3]),
        .O(\a_reg[3]_2 [1]));
  LUT6 #(
    .INIT(64'h000054045404FFFF)) 
    i__carry_i_2
       (.I0(Q[4]),
        .I1(\b_reg[15]_0 [4]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [4]),
        .I4(Q[5]),
        .I5(\result0_inferred__4/i__carry_1 ),
        .O(DI[2]));
  LUT6 #(
    .INIT(64'h000054045404FFFF)) 
    i__carry_i_3
       (.I0(Q[2]),
        .I1(\b_reg[15]_0 [2]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [2]),
        .I4(Q[3]),
        .I5(\result0_inferred__4/i__carry_0 ),
        .O(DI[1]));
  LUT4 #(
    .INIT(16'hA959)) 
    i__carry_i_3__0
       (.I0(Q[1]),
        .I1(\b_reg[15]_0 [1]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [1]),
        .O(\a_reg[3]_2 [0]));
  LUT6 #(
    .INIT(64'h1F1F1F0101011F01)) 
    i__carry_i_4
       (.I0(Q[0]),
        .I1(\result0_inferred__4/i__carry ),
        .I2(Q[1]),
        .I3(\b_reg[15]_0 [1]),
        .I4(\result0_inferred__0/i__carry__2 ),
        .I5(\result0_inferred__0/i__carry__0 [1]),
        .O(DI[0]));
  LUT6 #(
    .INIT(64'h09AA500000AA5900)) 
    i__carry_i_5
       (.I0(Q[7]),
        .I1(\b_reg[15]_0 [7]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .I4(Q[6]),
        .I5(\b_reg[15]_0 [6]),
        .O(\a_reg[7]_0 [3]));
  LUT5 #(
    .INIT(32'h88822282)) 
    i__carry_i_6
       (.I0(i__carry_i_12_n_0),
        .I1(Q[4]),
        .I2(\b_reg[15]_0 [4]),
        .I3(\result0_inferred__0/i__carry__2 ),
        .I4(\result0_inferred__0/i__carry__0 [4]),
        .O(\a_reg[7]_0 [2]));
  LUT5 #(
    .INIT(32'h8A80202A)) 
    i__carry_i_7
       (.I0(i__carry_i_13_n_0),
        .I1(\result0_inferred__0/i__carry__0 [2]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\b_reg[15]_0 [2]),
        .I4(Q[2]),
        .O(\a_reg[7]_0 [1]));
  LUT5 #(
    .INIT(32'h8A80202A)) 
    i__carry_i_8
       (.I0(i__carry_i_14_n_0),
        .I1(\result0_inferred__0/i__carry__0 [0]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\b_reg[15]_0 [0]),
        .I4(Q[0]),
        .O(\a_reg[7]_0 [0]));
  LUT6 #(
    .INIT(64'h99009900F0FFF000)) 
    \registers[0][10]_i_4 
       (.I0(Q[10]),
        .I1(\registers_reg[0][10]_i_2 ),
        .I2(Q[9]),
        .I3(\last_write_address_reg[6]_0 ),
        .I4(Q[11]),
        .I5(\last_write_address_reg[6]_1 ),
        .O(\a_reg[10]_1 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    \registers[0][11]_i_4 
       (.I0(equal0_carry_i_6_n_0),
        .I1(Q[10]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[12]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\a_reg[10]_2 ));
  LUT4 #(
    .INIT(16'hA655)) 
    \registers[0][11]_i_8 
       (.I0(Q[10]),
        .I1(\b_reg[15]_0 [10]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\registers[0][11]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][12]_i_1 
       (.I0(\registers_reg[0][12]_i_2_n_0 ),
        .I1(alu_or_mem),
        .I2(read_data0[0]),
        .I3(\registers_reg[0][12] ),
        .I4(\a_reg[1]_0 ),
        .I5(\registers_reg[0][12]_0 ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hA0AFCFCFA0A0C0CF)) 
    \registers[0][12]_i_3 
       (.I0(data0[12]),
        .I1(data1[0]),
        .I2(\last_write_address_reg[6]_1 ),
        .I3(\registers_reg[0][12]_i_2_0 ),
        .I4(\last_write_address_reg[6]_0 ),
        .I5(Q[12]),
        .O(\registers[0][12]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    \registers[0][12]_i_4 
       (.I0(\registers[0][12]_i_6_n_0 ),
        .I1(Q[11]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[13]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\registers[0][12]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hA655)) 
    \registers[0][12]_i_6 
       (.I0(Q[12]),
        .I1(\b_reg[15]_0 [12]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\registers[0][12]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][13]_i_1 
       (.I0(\registers_reg[0][13]_i_2_n_0 ),
        .I1(alu_or_mem),
        .I2(read_data0[1]),
        .I3(\registers_reg[0][12] ),
        .I4(\a_reg[1]_0 ),
        .I5(\registers_reg[0][12]_0 ),
        .O(D[1]));
  LUT6 #(
    .INIT(64'hA0AFCFCFA0A0C0CF)) 
    \registers[0][13]_i_3 
       (.I0(data0[13]),
        .I1(data1[1]),
        .I2(\last_write_address_reg[6]_1 ),
        .I3(\registers_reg[0][13]_i_2_0 ),
        .I4(\last_write_address_reg[6]_0 ),
        .I5(Q[13]),
        .O(\registers[0][13]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    \registers[0][13]_i_4 
       (.I0(equal0_carry__0_i_4_n_0),
        .I1(Q[12]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[14]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\registers[0][13]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][14]_i_1 
       (.I0(\registers_reg[0][14]_i_2_n_0 ),
        .I1(alu_or_mem),
        .I2(read_data0[2]),
        .I3(\registers_reg[0][12] ),
        .I4(\a_reg[1]_0 ),
        .I5(\registers_reg[0][12]_0 ),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hA0CFA0C0AFCFA0CF)) 
    \registers[0][14]_i_3 
       (.I0(data0[14]),
        .I1(data1[2]),
        .I2(\last_write_address_reg[6]_1 ),
        .I3(\last_write_address_reg[6]_0 ),
        .I4(Q[14]),
        .I5(\registers_reg[0][14]_i_2_0 ),
        .O(\registers[0][14]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    \registers[0][14]_i_4 
       (.I0(equal0_carry__0_i_3_n_0),
        .I1(Q[13]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[15]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\registers[0][14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5F3050305F3F5F30)) 
    \registers[0][15]_i_12 
       (.I0(data0[15]),
        .I1(data1[3]),
        .I2(\last_write_address_reg[6]_1 ),
        .I3(\last_write_address_reg[6]_0 ),
        .I4(\registers[0][15]_i_9_0 ),
        .I5(Q[15]),
        .O(\registers[0][15]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h59AA)) 
    \registers[0][15]_i_13 
       (.I0(Q[15]),
        .I1(\b_reg[15]_0 [15]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\registers[0][15]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'hA655)) 
    \registers[0][15]_i_19 
       (.I0(Q[12]),
        .I1(\b_reg[15]_0 [12]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(\registers[0][15]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h11D11111DDD11111)) 
    \registers[0][15]_i_9 
       (.I0(\registers[0][15]_i_12_n_0 ),
        .I1(\registers_reg[0][12] ),
        .I2(Q[14]),
        .I3(\last_write_address_reg[6]_1 ),
        .I4(\last_write_address_reg[6]_0 ),
        .I5(\registers[0][15]_i_13_n_0 ),
        .O(\a_reg[14]_1 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    \registers[0][8]_i_4 
       (.I0(equal0_carry_i_7_n_0),
        .I1(Q[7]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[9]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\a_reg[7]_1 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    \registers[0][9]_i_4 
       (.I0(equal0_carry_i_5_n_0),
        .I1(Q[8]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[10]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\a_reg[8]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \registers_reg[0][11]_i_5 
       (.CI(words_reg_0_127_0_0_i_30_n_0),
        .CO({\registers_reg[0][11]_i_5_n_0 ,\NLW_registers_reg[0][11]_i_5_CO_UNCONNECTED [2:0]}),
        .CYINIT(1'b0),
        .DI(Q[11:8]),
        .O(\a_reg[11]_0 [11:8]),
        .S({\registers[0][8]_i_3 [2],\registers[0][11]_i_8_n_0 ,\registers[0][8]_i_3 [1:0]}));
  MUXF7 \registers_reg[0][12]_i_2 
       (.I0(\registers[0][12]_i_3_n_0 ),
        .I1(\registers[0][12]_i_4_n_0 ),
        .O(\registers_reg[0][12]_i_2_n_0 ),
        .S(\registers_reg[0][12] ));
  MUXF7 \registers_reg[0][13]_i_2 
       (.I0(\registers[0][13]_i_3_n_0 ),
        .I1(\registers[0][13]_i_4_n_0 ),
        .O(\registers_reg[0][13]_i_2_n_0 ),
        .S(\registers_reg[0][12] ));
  MUXF7 \registers_reg[0][14]_i_2 
       (.I0(\registers[0][14]_i_3_n_0 ),
        .I1(\registers[0][14]_i_4_n_0 ),
        .O(\registers_reg[0][14]_i_2_n_0 ),
        .S(\registers_reg[0][12] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 \registers_reg[0][15]_i_14 
       (.CI(\registers_reg[0][11]_i_5_n_0 ),
        .CO(\NLW_registers_reg[0][15]_i_14_CO_UNCONNECTED [3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,Q[14:12]}),
        .O(data0),
        .S({\registers[0][12]_i_3_0 ,\registers[0][15]_i_19_n_0 }));
  LUT5 #(
    .INIT(32'h3F113FDD)) 
    words_reg_0_127_0_0_i_11
       (.I0(Q[1]),
        .I1(\last_write_address_reg[6]_1 ),
        .I2(equal0_carry_i_9_n_0),
        .I3(\last_write_address_reg[6]_0 ),
        .I4(CO),
        .O(\a_reg[1]_0 ));
  LUT5 #(
    .INIT(32'h00ACF0AC)) 
    words_reg_0_127_0_0_i_14
       (.I0(Q[6]),
        .I1(Q[8]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(\last_write_address_reg[6]_1 ),
        .I4(equal0_carry_i_8_n_0),
        .O(\a_reg[6]_1 ));
  LUT6 #(
    .INIT(64'h99009900F0FFF000)) 
    words_reg_0_127_0_0_i_16
       (.I0(Q[6]),
        .I1(\last_write_address_reg[6] ),
        .I2(Q[5]),
        .I3(\last_write_address_reg[6]_0 ),
        .I4(Q[7]),
        .I5(\last_write_address_reg[6]_1 ),
        .O(\a_reg[6]_0 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    words_reg_0_127_0_0_i_18
       (.I0(i__carry_i_12_n_0),
        .I1(Q[4]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[6]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\a_reg[4]_0 ));
  LUT5 #(
    .INIT(32'hA0A0CFC0)) 
    words_reg_0_127_0_0_i_20
       (.I0(words_reg_0_127_0_0_i_34_n_0),
        .I1(Q[3]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[5]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\a_reg[3]_1 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    words_reg_0_127_0_0_i_22
       (.I0(i__carry_i_13_n_0),
        .I1(Q[2]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[4]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\a_reg[2]_0 ));
  LUT5 #(
    .INIT(32'hA0FCA00C)) 
    words_reg_0_127_0_0_i_24
       (.I0(words_reg_0_127_0_0_i_36_n_0),
        .I1(Q[3]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(\last_write_address_reg[6]_1 ),
        .I4(Q[1]),
        .O(\a_reg[3]_0 ));
  LUT5 #(
    .INIT(32'h5050CFC0)) 
    words_reg_0_127_0_0_i_26
       (.I0(i__carry_i_14_n_0),
        .I1(Q[0]),
        .I2(\last_write_address_reg[6]_0 ),
        .I3(Q[2]),
        .I4(\last_write_address_reg[6]_1 ),
        .O(\a_reg[0]_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 words_reg_0_127_0_0_i_27
       (.CI(1'b0),
        .CO({words_reg_0_127_0_0_i_27_n_0,NLW_words_reg_0_127_0_0_i_27_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(Q[3:0]),
        .O(\a_reg[11]_0 [3:0]),
        .S({S[1],words_reg_0_127_0_0_i_39_n_0,S[0],words_reg_0_127_0_0_i_41_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 words_reg_0_127_0_0_i_30
       (.CI(words_reg_0_127_0_0_i_27_n_0),
        .CO({words_reg_0_127_0_0_i_30_n_0,NLW_words_reg_0_127_0_0_i_30_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI(Q[7:4]),
        .O(\a_reg[11]_0 [7:4]),
        .S({words_reg_0_127_0_0_i_19[1],words_reg_0_127_0_0_i_43_n_0,words_reg_0_127_0_0_i_19[0],words_reg_0_127_0_0_i_45_n_0}));
  LUT4 #(
    .INIT(16'h56A6)) 
    words_reg_0_127_0_0_i_34
       (.I0(Q[4]),
        .I1(\b_reg[15]_0 [4]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [4]),
        .O(words_reg_0_127_0_0_i_34_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    words_reg_0_127_0_0_i_36
       (.I0(Q[2]),
        .I1(\b_reg[15]_0 [2]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [2]),
        .O(words_reg_0_127_0_0_i_36_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    words_reg_0_127_0_0_i_39
       (.I0(Q[2]),
        .I1(\b_reg[15]_0 [2]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [2]),
        .O(words_reg_0_127_0_0_i_39_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    words_reg_0_127_0_0_i_41
       (.I0(Q[0]),
        .I1(\b_reg[15]_0 [0]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [0]),
        .O(words_reg_0_127_0_0_i_41_n_0));
  LUT4 #(
    .INIT(16'hA655)) 
    words_reg_0_127_0_0_i_43
       (.I0(Q[6]),
        .I1(\b_reg[15]_0 [6]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__2_0 ),
        .O(words_reg_0_127_0_0_i_43_n_0));
  LUT4 #(
    .INIT(16'h56A6)) 
    words_reg_0_127_0_0_i_45
       (.I0(Q[4]),
        .I1(\b_reg[15]_0 [4]),
        .I2(\result0_inferred__0/i__carry__2 ),
        .I3(\result0_inferred__0/i__carry__0 [4]),
        .O(words_reg_0_127_0_0_i_45_n_0));
endmodule

module hex_display
   (CATHODE_OBUF,
    digit_select_reg_0,
    CLK_IBUF_BUFG,
    Q,
    cpu_reset,
    address_button,
    out);
  output CATHODE_OBUF;
  output digit_select_reg_0;
  input CLK_IBUF_BUFG;
  input [0:0]Q;
  input cpu_reset;
  input address_button;
  input [0:0]out;

  wire CATHODE_OBUF;
  wire CLK_IBUF_BUFG;
  wire [0:0]Q;
  wire address_button;
  wire [0:0]count;
  wire count0_carry__0_n_0;
  wire count0_carry__1_n_0;
  wire count0_carry_n_0;
  wire \count[16]_i_3_n_0 ;
  wire \count[16]_i_4_n_0 ;
  wire \count[16]_i_5_n_0 ;
  wire \count_reg_n_0_[0] ;
  wire \count_reg_n_0_[10] ;
  wire \count_reg_n_0_[11] ;
  wire \count_reg_n_0_[12] ;
  wire \count_reg_n_0_[13] ;
  wire \count_reg_n_0_[14] ;
  wire \count_reg_n_0_[15] ;
  wire \count_reg_n_0_[16] ;
  wire \count_reg_n_0_[1] ;
  wire \count_reg_n_0_[2] ;
  wire \count_reg_n_0_[3] ;
  wire \count_reg_n_0_[4] ;
  wire \count_reg_n_0_[5] ;
  wire \count_reg_n_0_[6] ;
  wire \count_reg_n_0_[7] ;
  wire \count_reg_n_0_[8] ;
  wire \count_reg_n_0_[9] ;
  wire cpu_reset;
  wire [16:1]data0;
  wire digit_select;
  wire digit_select_i_1_n_0;
  wire digit_select_reg_0;
  wire [0:0]out;
  wire [2:0]NLW_count0_carry_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__0_CO_UNCONNECTED;
  wire [2:0]NLW_count0_carry__1_CO_UNCONNECTED;
  wire [3:0]NLW_count0_carry__2_CO_UNCONNECTED;

  LUT5 #(
    .INIT(32'hAEAAAAAA)) 
    \SEG_OUT_OBUF[6]_inst_i_6 
       (.I0(CATHODE_OBUF),
        .I1(Q),
        .I2(cpu_reset),
        .I3(address_button),
        .I4(out),
        .O(digit_select_reg_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry
       (.CI(1'b0),
        .CO({count0_carry_n_0,NLW_count0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(\count_reg_n_0_[0] ),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[4:1]),
        .S({\count_reg_n_0_[4] ,\count_reg_n_0_[3] ,\count_reg_n_0_[2] ,\count_reg_n_0_[1] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__0
       (.CI(count0_carry_n_0),
        .CO({count0_carry__0_n_0,NLW_count0_carry__0_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[8:5]),
        .S({\count_reg_n_0_[8] ,\count_reg_n_0_[7] ,\count_reg_n_0_[6] ,\count_reg_n_0_[5] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__1
       (.CI(count0_carry__0_n_0),
        .CO({count0_carry__1_n_0,NLW_count0_carry__1_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[12:9]),
        .S({\count_reg_n_0_[12] ,\count_reg_n_0_[11] ,\count_reg_n_0_[10] ,\count_reg_n_0_[9] }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 count0_carry__2
       (.CI(count0_carry__1_n_0),
        .CO(NLW_count0_carry__2_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O(data0[16:13]),
        .S({\count_reg_n_0_[16] ,\count_reg_n_0_[15] ,\count_reg_n_0_[14] ,\count_reg_n_0_[13] }));
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1__3 
       (.I0(\count_reg_n_0_[0] ),
        .O(count));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'h0000000000000010)) 
    \count[16]_i_2 
       (.I0(\count_reg_n_0_[4] ),
        .I1(\count_reg_n_0_[3] ),
        .I2(\count_reg_n_0_[6] ),
        .I3(\count_reg_n_0_[5] ),
        .I4(\count[16]_i_3_n_0 ),
        .I5(\count[16]_i_4_n_0 ),
        .O(digit_select));
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \count[16]_i_3 
       (.I0(\count_reg_n_0_[0] ),
        .I1(\count_reg_n_0_[15] ),
        .I2(\count_reg_n_0_[16] ),
        .I3(\count_reg_n_0_[2] ),
        .I4(\count_reg_n_0_[1] ),
        .O(\count[16]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \count[16]_i_4 
       (.I0(\count_reg_n_0_[9] ),
        .I1(\count_reg_n_0_[10] ),
        .I2(\count_reg_n_0_[7] ),
        .I3(\count_reg_n_0_[8] ),
        .I4(\count[16]_i_5_n_0 ),
        .O(\count[16]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hDFFF)) 
    \count[16]_i_5 
       (.I0(\count_reg_n_0_[11] ),
        .I1(\count_reg_n_0_[12] ),
        .I2(\count_reg_n_0_[14] ),
        .I3(\count_reg_n_0_[13] ),
        .O(\count[16]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[0] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(count),
        .Q(\count_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[10] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[10]),
        .Q(\count_reg_n_0_[10] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[11] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[11]),
        .Q(\count_reg_n_0_[11] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[12] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[12]),
        .Q(\count_reg_n_0_[12] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[13] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[13]),
        .Q(\count_reg_n_0_[13] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[14] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[14]),
        .Q(\count_reg_n_0_[14] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[15] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[15]),
        .Q(\count_reg_n_0_[15] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[16] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[16]),
        .Q(\count_reg_n_0_[16] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[1] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[1]),
        .Q(\count_reg_n_0_[1] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[2] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[2]),
        .Q(\count_reg_n_0_[2] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[3] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[3]),
        .Q(\count_reg_n_0_[3] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[4] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[4]),
        .Q(\count_reg_n_0_[4] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[5] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[5]),
        .Q(\count_reg_n_0_[5] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[6] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[6]),
        .Q(\count_reg_n_0_[6] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[7] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[7]),
        .Q(\count_reg_n_0_[7] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[8] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[8]),
        .Q(\count_reg_n_0_[8] ),
        .R(digit_select));
  FDRE #(
    .INIT(1'b0)) 
    \count_reg[9] 
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(data0[9]),
        .Q(\count_reg_n_0_[9] ),
        .R(digit_select));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT2 #(
    .INIT(4'h6)) 
    digit_select_i_1
       (.I0(digit_select),
        .I1(CATHODE_OBUF),
        .O(digit_select_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    digit_select_reg
       (.C(CLK_IBUF_BUFG),
        .CE(1'b1),
        .D(digit_select_i_1_n_0),
        .Q(CATHODE_OBUF),
        .R(1'b0));
endmodule

module instruction_fetch
   (D,
    \ir_reg[2] ,
    \ir_reg[15] ,
    \ir_reg[0] ,
    \ir_reg[5] ,
    \ir_reg[15]_0 ,
    \b_reg[7] ,
    \ir_reg[5]_0 ,
    \ir_reg[14] ,
    \b_reg[11] ,
    \ir_reg[5]_1 ,
    \ir_reg[5]_2 ,
    \b_reg[15] ,
    \ir_reg[5]_3 ,
    \ir_reg[5]_4 ,
    \ir_reg[5]_5 ,
    S,
    \ir_reg[3] ,
    \ir_reg[5]_6 ,
    E,
    \a_reg[0] ,
    \ir_reg[0]_0 ,
    \FSM_onehot_state_reg[3] ,
    \FSM_onehot_state_reg[3]_0 ,
    \FSM_onehot_state_reg[3]_1 ,
    \FSM_onehot_state_reg[3]_2 ,
    \FSM_onehot_state_reg[3]_3 ,
    \FSM_onehot_state_reg[3]_4 ,
    \ir_reg[12] ,
    \ir_reg[14]_0 ,
    \ir_reg[15]_1 ,
    DI,
    \pc_reg[1] ,
    \pc_reg[6] ,
    \pc_reg[3] ,
    \pc_reg[5] ,
    \pc_reg[4] ,
    \pc_reg[3]_0 ,
    \pc_reg[7] ,
    \pc_reg[6]_0 ,
    \pc_reg[3]_1 ,
    \ir_reg[6] ,
    \b_reg[6] ,
    \b_reg[10] ,
    \b_reg[12] ,
    \ir_reg[2]_0 ,
    \FSM_onehot_state_reg[3]_5 ,
    \FSM_onehot_state_reg[3]_6 ,
    \FSM_onehot_state_reg[3]_7 ,
    \FSM_onehot_state_reg[3]_8 ,
    \b_reg[15]_0 ,
    \last_write_address_reg[6] ,
    \registers_reg[0][11]_i_2 ,
    data1,
    Q,
    \registers_reg[0][15]_i_14 ,
    \last_write_address_reg[7] ,
    \registers_reg[0][8] ,
    \registers_reg[0][9] ,
    \registers_reg[0][10] ,
    \registers_reg[0][11] ,
    \last_write_address_reg[1] ,
    \last_write_address_reg[2] ,
    \last_write_address_reg[3] ,
    \last_write_address_reg[4] ,
    \last_write_address_reg[5] ,
    \last_write_address_reg[0] ,
    \FSM_onehot_state_reg[4] ,
    datapath_enable,
    \pc_reg[4]_0 ,
    \pc_reg[2] ,
    p_3_in,
    \pc_reg[7]_0 ,
    p_1_in,
    \pc_reg[5]_0 ,
    \pc_reg[6]_1 ,
    \pc_reg[7]_1 ,
    cpu_reset,
    \pc_reg[0] ,
    \ir_reg[15]_2 ,
    \ir_reg[12]_0 ,
    \pc_reg[0]_0 ,
    \pc_reg[0]_1 ,
    alu_or_mem,
    read_data0,
    \pc_reg[7]_2 ,
    CLK,
    \ir_reg[0]_1 );
  output [7:0]D;
  output \ir_reg[2] ;
  output \ir_reg[15] ;
  output \ir_reg[0] ;
  output \ir_reg[5] ;
  output [14:0]\ir_reg[15]_0 ;
  output [1:0]\b_reg[7] ;
  output \ir_reg[5]_0 ;
  output \ir_reg[14] ;
  output [2:0]\b_reg[11] ;
  output \ir_reg[5]_1 ;
  output \ir_reg[5]_2 ;
  output [2:0]\b_reg[15] ;
  output \ir_reg[5]_3 ;
  output \ir_reg[5]_4 ;
  output \ir_reg[5]_5 ;
  output [1:0]S;
  output \ir_reg[3] ;
  output \ir_reg[5]_6 ;
  output [0:0]E;
  output \a_reg[0] ;
  output \ir_reg[0]_0 ;
  output [0:0]\FSM_onehot_state_reg[3] ;
  output [0:0]\FSM_onehot_state_reg[3]_0 ;
  output [0:0]\FSM_onehot_state_reg[3]_1 ;
  output [0:0]\FSM_onehot_state_reg[3]_2 ;
  output [0:0]\FSM_onehot_state_reg[3]_3 ;
  output [4:0]\FSM_onehot_state_reg[3]_4 ;
  output \ir_reg[12] ;
  output \ir_reg[14]_0 ;
  output \ir_reg[15]_1 ;
  output [2:0]DI;
  output [0:0]\pc_reg[1] ;
  output [1:0]\pc_reg[6] ;
  output [2:0]\pc_reg[3] ;
  output [1:0]\pc_reg[5] ;
  output \pc_reg[4] ;
  output \pc_reg[3]_0 ;
  output [2:0]\pc_reg[7] ;
  output [2:0]\pc_reg[6]_0 ;
  output [3:0]\pc_reg[3]_1 ;
  output [3:0]\ir_reg[6] ;
  output [1:0]\b_reg[6] ;
  output [0:0]\b_reg[10] ;
  output [0:0]\b_reg[12] ;
  output [1:0]\ir_reg[2]_0 ;
  output [0:0]\FSM_onehot_state_reg[3]_5 ;
  output [0:0]\FSM_onehot_state_reg[3]_6 ;
  output [0:0]\FSM_onehot_state_reg[3]_7 ;
  output [11:0]\FSM_onehot_state_reg[3]_8 ;
  output \b_reg[15]_0 ;
  input \last_write_address_reg[6] ;
  input [11:0]\registers_reg[0][11]_i_2 ;
  input [11:0]data1;
  input [15:0]Q;
  input [15:0]\registers_reg[0][15]_i_14 ;
  input \last_write_address_reg[7] ;
  input \registers_reg[0][8] ;
  input \registers_reg[0][9] ;
  input \registers_reg[0][10] ;
  input \registers_reg[0][11] ;
  input \last_write_address_reg[1] ;
  input \last_write_address_reg[2] ;
  input \last_write_address_reg[3] ;
  input \last_write_address_reg[4] ;
  input \last_write_address_reg[5] ;
  input \last_write_address_reg[0] ;
  input [3:0]\FSM_onehot_state_reg[4] ;
  input datapath_enable;
  input [2:0]\pc_reg[4]_0 ;
  input \pc_reg[2] ;
  input [3:0]p_3_in;
  input \pc_reg[7]_0 ;
  input [3:0]p_1_in;
  input \pc_reg[5]_0 ;
  input \pc_reg[6]_1 ;
  input \pc_reg[7]_1 ;
  input cpu_reset;
  input [0:0]\pc_reg[0] ;
  input [1:0]\ir_reg[15]_2 ;
  input \ir_reg[12]_0 ;
  input \pc_reg[0]_0 ;
  input \pc_reg[0]_1 ;
  input alu_or_mem;
  input [12:0]read_data0;
  input [0:0]\pc_reg[7]_2 ;
  input CLK;
  input [0:0]\ir_reg[0]_1 ;

  wire CLK;
  wire [7:0]D;
  wire [2:0]DI;
  wire [0:0]E;
  wire [0:0]\FSM_onehot_state_reg[3] ;
  wire [0:0]\FSM_onehot_state_reg[3]_0 ;
  wire [0:0]\FSM_onehot_state_reg[3]_1 ;
  wire [0:0]\FSM_onehot_state_reg[3]_2 ;
  wire [0:0]\FSM_onehot_state_reg[3]_3 ;
  wire [4:0]\FSM_onehot_state_reg[3]_4 ;
  wire [0:0]\FSM_onehot_state_reg[3]_5 ;
  wire [0:0]\FSM_onehot_state_reg[3]_6 ;
  wire [0:0]\FSM_onehot_state_reg[3]_7 ;
  wire [11:0]\FSM_onehot_state_reg[3]_8 ;
  wire [3:0]\FSM_onehot_state_reg[4] ;
  wire [15:0]Q;
  wire [1:0]S;
  wire \a_reg[0] ;
  wire alu_or_mem;
  wire [0:0]\b_reg[10] ;
  wire [2:0]\b_reg[11] ;
  wire [0:0]\b_reg[12] ;
  wire [2:0]\b_reg[15] ;
  wire \b_reg[15]_0 ;
  wire [1:0]\b_reg[6] ;
  wire [1:0]\b_reg[7] ;
  wire cpu_reset;
  wire [11:0]data1;
  wire datapath_enable;
  wire [3:0]fetch_opcode;
  wire [10:0]instruction;
  wire \ir_reg[0] ;
  wire \ir_reg[0]_0 ;
  wire [0:0]\ir_reg[0]_1 ;
  wire \ir_reg[12] ;
  wire \ir_reg[12]_0 ;
  wire \ir_reg[14] ;
  wire \ir_reg[14]_0 ;
  wire \ir_reg[15] ;
  wire [14:0]\ir_reg[15]_0 ;
  wire \ir_reg[15]_1 ;
  wire [1:0]\ir_reg[15]_2 ;
  wire \ir_reg[2] ;
  wire [1:0]\ir_reg[2]_0 ;
  wire \ir_reg[3] ;
  wire \ir_reg[5] ;
  wire \ir_reg[5]_0 ;
  wire \ir_reg[5]_1 ;
  wire \ir_reg[5]_2 ;
  wire \ir_reg[5]_3 ;
  wire \ir_reg[5]_4 ;
  wire \ir_reg[5]_5 ;
  wire \ir_reg[5]_6 ;
  wire [3:0]\ir_reg[6] ;
  wire ir_unit_n_58;
  wire \last_write_address_reg[0] ;
  wire \last_write_address_reg[1] ;
  wire \last_write_address_reg[2] ;
  wire \last_write_address_reg[3] ;
  wire \last_write_address_reg[4] ;
  wire \last_write_address_reg[5] ;
  wire \last_write_address_reg[6] ;
  wire \last_write_address_reg[7] ;
  wire [0:0]next_pc;
  wire [3:0]p_1_in;
  wire [3:0]p_3_in;
  wire [0:0]\pc_reg[0] ;
  wire \pc_reg[0]_0 ;
  wire \pc_reg[0]_1 ;
  wire [0:0]\pc_reg[1] ;
  wire \pc_reg[2] ;
  wire [2:0]\pc_reg[3] ;
  wire \pc_reg[3]_0 ;
  wire [3:0]\pc_reg[3]_1 ;
  wire \pc_reg[4] ;
  wire [2:0]\pc_reg[4]_0 ;
  wire [1:0]\pc_reg[5] ;
  wire \pc_reg[5]_0 ;
  wire [1:0]\pc_reg[6] ;
  wire [2:0]\pc_reg[6]_0 ;
  wire \pc_reg[6]_1 ;
  wire [2:0]\pc_reg[7] ;
  wire \pc_reg[7]_0 ;
  wire \pc_reg[7]_1 ;
  wire [0:0]\pc_reg[7]_2 ;
  wire pc_unit_n_21;
  wire pc_unit_n_22;
  wire pc_unit_n_23;
  wire pc_unit_n_24;
  wire pc_unit_n_25;
  wire pc_unit_n_27;
  wire pc_unit_n_6;
  wire pc_unit_n_9;
  wire [12:0]read_data0;
  wire \registers_reg[0][10] ;
  wire \registers_reg[0][11] ;
  wire [11:0]\registers_reg[0][11]_i_2 ;
  wire [15:0]\registers_reg[0][15]_i_14 ;
  wire \registers_reg[0][8] ;
  wire \registers_reg[0][9] ;

  instruction_register ir_unit
       (.CLK(CLK),
        .D(D),
        .DI(DI),
        .E(E),
        .\FSM_onehot_state_reg[0] (\FSM_onehot_state_reg[4] [3:1]),
        .\FSM_onehot_state_reg[3] (\FSM_onehot_state_reg[3] ),
        .\FSM_onehot_state_reg[3]_0 (\FSM_onehot_state_reg[3]_0 ),
        .\FSM_onehot_state_reg[3]_1 (\FSM_onehot_state_reg[3]_1 ),
        .\FSM_onehot_state_reg[3]_2 (\FSM_onehot_state_reg[3]_2 ),
        .\FSM_onehot_state_reg[3]_3 (\FSM_onehot_state_reg[3]_3 ),
        .\FSM_onehot_state_reg[3]_4 (\FSM_onehot_state_reg[3]_5 ),
        .\FSM_onehot_state_reg[3]_5 (\FSM_onehot_state_reg[3]_6 ),
        .\FSM_onehot_state_reg[3]_6 (\FSM_onehot_state_reg[3]_7 ),
        .\FSM_onehot_state_reg[3]_7 (\FSM_onehot_state_reg[3]_8 ),
        .Q(Q),
        .S(S),
        .\a_reg[0] (\a_reg[0] ),
        .alu_or_mem(alu_or_mem),
        .\b_reg[10] (\b_reg[10] ),
        .\b_reg[11] (\b_reg[11] ),
        .\b_reg[12] (\b_reg[12] ),
        .\b_reg[15] (\b_reg[15] ),
        .\b_reg[15]_0 (\b_reg[15]_0 ),
        .\b_reg[6] (\b_reg[6] ),
        .\b_reg[7] (\b_reg[7] ),
        .cpu_reset(cpu_reset),
        .data1(data1),
        .datapath_enable(datapath_enable),
        .\ir_reg[0]_0 (\ir_reg[0] ),
        .\ir_reg[0]_1 (\ir_reg[0]_0 ),
        .\ir_reg[0]_2 (\pc_reg[3]_1 [0]),
        .\ir_reg[0]_3 (\ir_reg[0]_1 ),
        .\ir_reg[11]_0 (next_pc),
        .\ir_reg[12]_0 (\ir_reg[12] ),
        .\ir_reg[12]_1 (ir_unit_n_58),
        .\ir_reg[13]_0 ({\FSM_onehot_state_reg[3]_4 [3:2],\FSM_onehot_state_reg[3]_4 [0]}),
        .\ir_reg[14]_0 (\ir_reg[14] ),
        .\ir_reg[14]_1 (\ir_reg[14]_0 ),
        .\ir_reg[15]_0 (\ir_reg[15] ),
        .\ir_reg[15]_1 (\ir_reg[15]_0 ),
        .\ir_reg[15]_2 (\ir_reg[15]_1 ),
        .\ir_reg[15]_3 ({fetch_opcode,pc_unit_n_6,instruction[10:9],pc_unit_n_9,instruction[7:0]}),
        .\ir_reg[2]_0 (\ir_reg[2] ),
        .\ir_reg[2]_1 (\ir_reg[2]_0 ),
        .\ir_reg[3]_0 (\ir_reg[3] ),
        .\ir_reg[3]_1 (\pc_reg[6] [0]),
        .\ir_reg[5]_0 (\ir_reg[5] ),
        .\ir_reg[5]_1 (\ir_reg[5]_0 ),
        .\ir_reg[5]_2 (\ir_reg[5]_1 ),
        .\ir_reg[5]_3 (\ir_reg[5]_2 ),
        .\ir_reg[5]_4 (\ir_reg[5]_3 ),
        .\ir_reg[5]_5 (\ir_reg[5]_4 ),
        .\ir_reg[5]_6 (\ir_reg[5]_5 ),
        .\ir_reg[5]_7 (\ir_reg[5]_6 ),
        .\ir_reg[5]_8 (\pc_reg[7] [1]),
        .\ir_reg[6]_0 (\ir_reg[6] [3:1]),
        .\ir_reg[8]_0 (\pc_reg[6]_0 [1:0]),
        .jump_target_carry__0({pc_unit_n_21,pc_unit_n_22,pc_unit_n_23,pc_unit_n_24,pc_unit_n_25,\pc_reg[1] ,pc_unit_n_27}),
        .\last_write_address_reg[0] (\last_write_address_reg[0] ),
        .\last_write_address_reg[1] (\last_write_address_reg[1] ),
        .\last_write_address_reg[2] (\last_write_address_reg[2] ),
        .\last_write_address_reg[3] (\last_write_address_reg[3] ),
        .\last_write_address_reg[4] (\last_write_address_reg[4] ),
        .\last_write_address_reg[5] (\last_write_address_reg[5] ),
        .\last_write_address_reg[6] (\last_write_address_reg[6] ),
        .\last_write_address_reg[7] (\last_write_address_reg[7] ),
        .\pc_reg[0] (\pc_reg[0] ),
        .\pc_reg[0]_0 (\pc_reg[0]_0 ),
        .\pc_reg[0]_1 (\pc_reg[0]_1 ),
        .\pc_reg[0]_2 (\pc_reg[7]_0 ),
        .read_data0(read_data0),
        .\registers_reg[0][10] (\registers_reg[0][10] ),
        .\registers_reg[0][11] (\registers_reg[0][11] ),
        .\registers_reg[0][11]_i_2_0 (\registers_reg[0][11]_i_2 ),
        .\registers_reg[0][15]_i_14 (\registers_reg[0][15]_i_14 ),
        .\registers_reg[0][8] (\registers_reg[0][8] ),
        .\registers_reg[0][9] (\registers_reg[0][9] ));
  program_counter pc_unit
       (.CLK(CLK),
        .D({\pc_reg[4]_0 ,next_pc}),
        .\FSM_onehot_state_reg[3] ({\FSM_onehot_state_reg[3]_4 [4],\FSM_onehot_state_reg[3]_4 [1]}),
        .\FSM_onehot_state_reg[4] ({\FSM_onehot_state_reg[4] [3],\FSM_onehot_state_reg[4] [0]}),
        .\FSM_onehot_state_reg[4]_0 (ir_unit_n_58),
        .Q({pc_unit_n_21,pc_unit_n_22,pc_unit_n_23,pc_unit_n_24,pc_unit_n_25,\pc_reg[1] ,pc_unit_n_27}),
        .cpu_reset(cpu_reset),
        .\ir_reg[12] (\ir_reg[12]_0 ),
        .\ir_reg[15] (\ir_reg[15]_2 ),
        .jump_target_carry__0(\ir_reg[15]_0 [10:0]),
        .p_1_in(p_1_in),
        .p_3_in(p_3_in),
        .\pc_reg[1]_0 (\ir_reg[6] [0]),
        .\pc_reg[2]_0 (\pc_reg[2] ),
        .\pc_reg[3]_0 (\pc_reg[3] ),
        .\pc_reg[3]_1 (\pc_reg[3]_0 ),
        .\pc_reg[3]_2 (\pc_reg[3]_1 [3:1]),
        .\pc_reg[4]_0 ({fetch_opcode,pc_unit_n_6,instruction[10:9],pc_unit_n_9,instruction[7:0]}),
        .\pc_reg[4]_1 (\pc_reg[4] ),
        .\pc_reg[5]_0 (\pc_reg[5] ),
        .\pc_reg[5]_1 (\pc_reg[5]_0 ),
        .\pc_reg[6]_0 (\pc_reg[6]_0 [2]),
        .\pc_reg[6]_1 (\pc_reg[6] [1]),
        .\pc_reg[6]_2 (\pc_reg[6]_1 ),
        .\pc_reg[7]_0 ({\pc_reg[7] [2],\pc_reg[7] [0]}),
        .\pc_reg[7]_1 (\pc_reg[7]_0 ),
        .\pc_reg[7]_2 (\ir_reg[15]_1 ),
        .\pc_reg[7]_3 (\pc_reg[7]_1 ),
        .\pc_reg[7]_4 (\pc_reg[7]_2 ));
endmodule

module instruction_register
   (D,
    \ir_reg[2]_0 ,
    \ir_reg[15]_0 ,
    \ir_reg[0]_0 ,
    \ir_reg[5]_0 ,
    \ir_reg[15]_1 ,
    \b_reg[7] ,
    \ir_reg[5]_1 ,
    \ir_reg[14]_0 ,
    \b_reg[11] ,
    \ir_reg[5]_2 ,
    \ir_reg[5]_3 ,
    \b_reg[15] ,
    \ir_reg[5]_4 ,
    \ir_reg[5]_5 ,
    \ir_reg[5]_6 ,
    S,
    \ir_reg[3]_0 ,
    \ir_reg[5]_7 ,
    E,
    \a_reg[0] ,
    \ir_reg[0]_1 ,
    \FSM_onehot_state_reg[3] ,
    \FSM_onehot_state_reg[3]_0 ,
    \FSM_onehot_state_reg[3]_1 ,
    \FSM_onehot_state_reg[3]_2 ,
    \FSM_onehot_state_reg[3]_3 ,
    \ir_reg[13]_0 ,
    \ir_reg[12]_0 ,
    \ir_reg[12]_1 ,
    \ir_reg[14]_1 ,
    \ir_reg[15]_2 ,
    DI,
    \ir_reg[3]_1 ,
    \ir_reg[5]_8 ,
    \ir_reg[6]_0 ,
    \ir_reg[8]_0 ,
    \b_reg[6] ,
    \b_reg[10] ,
    \b_reg[12] ,
    \ir_reg[2]_1 ,
    \FSM_onehot_state_reg[3]_4 ,
    \FSM_onehot_state_reg[3]_5 ,
    \FSM_onehot_state_reg[3]_6 ,
    \ir_reg[0]_2 ,
    \ir_reg[11]_0 ,
    \FSM_onehot_state_reg[3]_7 ,
    \b_reg[15]_0 ,
    \last_write_address_reg[6] ,
    \registers_reg[0][11]_i_2_0 ,
    data1,
    Q,
    \registers_reg[0][15]_i_14 ,
    \last_write_address_reg[7] ,
    \registers_reg[0][8] ,
    \registers_reg[0][9] ,
    \registers_reg[0][10] ,
    \registers_reg[0][11] ,
    \last_write_address_reg[1] ,
    \last_write_address_reg[2] ,
    \last_write_address_reg[3] ,
    \last_write_address_reg[4] ,
    \last_write_address_reg[5] ,
    \last_write_address_reg[0] ,
    \FSM_onehot_state_reg[0] ,
    datapath_enable,
    cpu_reset,
    \pc_reg[0] ,
    jump_target_carry__0,
    \pc_reg[0]_0 ,
    \pc_reg[0]_1 ,
    \pc_reg[0]_2 ,
    alu_or_mem,
    read_data0,
    \ir_reg[0]_3 ,
    \ir_reg[15]_3 ,
    CLK);
  output [7:0]D;
  output \ir_reg[2]_0 ;
  output \ir_reg[15]_0 ;
  output \ir_reg[0]_0 ;
  output \ir_reg[5]_0 ;
  output [14:0]\ir_reg[15]_1 ;
  output [1:0]\b_reg[7] ;
  output \ir_reg[5]_1 ;
  output \ir_reg[14]_0 ;
  output [2:0]\b_reg[11] ;
  output \ir_reg[5]_2 ;
  output \ir_reg[5]_3 ;
  output [2:0]\b_reg[15] ;
  output \ir_reg[5]_4 ;
  output \ir_reg[5]_5 ;
  output \ir_reg[5]_6 ;
  output [1:0]S;
  output \ir_reg[3]_0 ;
  output \ir_reg[5]_7 ;
  output [0:0]E;
  output \a_reg[0] ;
  output \ir_reg[0]_1 ;
  output [0:0]\FSM_onehot_state_reg[3] ;
  output [0:0]\FSM_onehot_state_reg[3]_0 ;
  output [0:0]\FSM_onehot_state_reg[3]_1 ;
  output [0:0]\FSM_onehot_state_reg[3]_2 ;
  output [0:0]\FSM_onehot_state_reg[3]_3 ;
  output [2:0]\ir_reg[13]_0 ;
  output \ir_reg[12]_0 ;
  output \ir_reg[12]_1 ;
  output \ir_reg[14]_1 ;
  output \ir_reg[15]_2 ;
  output [2:0]DI;
  output [0:0]\ir_reg[3]_1 ;
  output [0:0]\ir_reg[5]_8 ;
  output [2:0]\ir_reg[6]_0 ;
  output [1:0]\ir_reg[8]_0 ;
  output [1:0]\b_reg[6] ;
  output [0:0]\b_reg[10] ;
  output [0:0]\b_reg[12] ;
  output [1:0]\ir_reg[2]_1 ;
  output [0:0]\FSM_onehot_state_reg[3]_4 ;
  output [0:0]\FSM_onehot_state_reg[3]_5 ;
  output [0:0]\FSM_onehot_state_reg[3]_6 ;
  output [0:0]\ir_reg[0]_2 ;
  output [0:0]\ir_reg[11]_0 ;
  output [11:0]\FSM_onehot_state_reg[3]_7 ;
  output \b_reg[15]_0 ;
  input \last_write_address_reg[6] ;
  input [11:0]\registers_reg[0][11]_i_2_0 ;
  input [11:0]data1;
  input [15:0]Q;
  input [15:0]\registers_reg[0][15]_i_14 ;
  input \last_write_address_reg[7] ;
  input \registers_reg[0][8] ;
  input \registers_reg[0][9] ;
  input \registers_reg[0][10] ;
  input \registers_reg[0][11] ;
  input \last_write_address_reg[1] ;
  input \last_write_address_reg[2] ;
  input \last_write_address_reg[3] ;
  input \last_write_address_reg[4] ;
  input \last_write_address_reg[5] ;
  input \last_write_address_reg[0] ;
  input [2:0]\FSM_onehot_state_reg[0] ;
  input datapath_enable;
  input cpu_reset;
  input [0:0]\pc_reg[0] ;
  input [6:0]jump_target_carry__0;
  input \pc_reg[0]_0 ;
  input \pc_reg[0]_1 ;
  input \pc_reg[0]_2 ;
  input alu_or_mem;
  input [12:0]read_data0;
  input [0:0]\ir_reg[0]_3 ;
  input [15:0]\ir_reg[15]_3 ;
  input CLK;

  wire CLK;
  wire [7:0]D;
  wire [2:0]DI;
  wire [0:0]E;
  wire \FSM_onehot_state[0]_i_2_n_0 ;
  wire [2:0]\FSM_onehot_state_reg[0] ;
  wire [0:0]\FSM_onehot_state_reg[3] ;
  wire [0:0]\FSM_onehot_state_reg[3]_0 ;
  wire [0:0]\FSM_onehot_state_reg[3]_1 ;
  wire [0:0]\FSM_onehot_state_reg[3]_2 ;
  wire [0:0]\FSM_onehot_state_reg[3]_3 ;
  wire [0:0]\FSM_onehot_state_reg[3]_4 ;
  wire [0:0]\FSM_onehot_state_reg[3]_5 ;
  wire [0:0]\FSM_onehot_state_reg[3]_6 ;
  wire [11:0]\FSM_onehot_state_reg[3]_7 ;
  wire [15:0]Q;
  wire [1:0]S;
  wire \a_reg[0] ;
  wire alu_or_mem;
  wire [0:0]\b_reg[10] ;
  wire [2:0]\b_reg[11] ;
  wire [0:0]\b_reg[12] ;
  wire [2:0]\b_reg[15] ;
  wire \b_reg[15]_0 ;
  wire [1:0]\b_reg[6] ;
  wire [1:0]\b_reg[7] ;
  wire cpu_reset;
  wire [11:0]data1;
  wire datapath_enable;
  wire [14:14]ir;
  wire \ir_reg[0]_0 ;
  wire \ir_reg[0]_1 ;
  wire [0:0]\ir_reg[0]_2 ;
  wire [0:0]\ir_reg[0]_3 ;
  wire [0:0]\ir_reg[11]_0 ;
  wire \ir_reg[12]_0 ;
  wire \ir_reg[12]_1 ;
  wire [2:0]\ir_reg[13]_0 ;
  wire \ir_reg[14]_0 ;
  wire \ir_reg[14]_1 ;
  wire \ir_reg[15]_0 ;
  wire [14:0]\ir_reg[15]_1 ;
  wire \ir_reg[15]_2 ;
  wire [15:0]\ir_reg[15]_3 ;
  wire \ir_reg[2]_0 ;
  wire [1:0]\ir_reg[2]_1 ;
  wire \ir_reg[3]_0 ;
  wire [0:0]\ir_reg[3]_1 ;
  wire \ir_reg[5]_0 ;
  wire \ir_reg[5]_1 ;
  wire \ir_reg[5]_2 ;
  wire \ir_reg[5]_3 ;
  wire \ir_reg[5]_4 ;
  wire \ir_reg[5]_5 ;
  wire \ir_reg[5]_6 ;
  wire \ir_reg[5]_7 ;
  wire [0:0]\ir_reg[5]_8 ;
  wire [2:0]\ir_reg[6]_0 ;
  wire [1:0]\ir_reg[8]_0 ;
  wire [6:0]jump_target_carry__0;
  wire \last_write_address_reg[0] ;
  wire \last_write_address_reg[1] ;
  wire \last_write_address_reg[2] ;
  wire \last_write_address_reg[3] ;
  wire \last_write_address_reg[4] ;
  wire \last_write_address_reg[5] ;
  wire \last_write_address_reg[6] ;
  wire \last_write_address_reg[7] ;
  wire \pc[7]_i_8_n_0 ;
  wire \pc[7]_i_9_n_0 ;
  wire [0:0]\pc_reg[0] ;
  wire \pc_reg[0]_0 ;
  wire \pc_reg[0]_1 ;
  wire \pc_reg[0]_2 ;
  wire [12:0]read_data0;
  wire \registers[0][10]_i_3_n_0 ;
  wire \registers[0][11]_i_3_n_0 ;
  wire \registers[0][11]_i_6_n_0 ;
  wire \registers[0][15]_i_3_n_0 ;
  wire \registers[0][15]_i_4_n_0 ;
  wire \registers[0][15]_i_5_n_0 ;
  wire \registers[0][15]_i_6_n_0 ;
  wire \registers[0][8]_i_3_n_0 ;
  wire \registers[0][8]_i_5_n_0 ;
  wire \registers[0][9]_i_3_n_0 ;
  wire \registers[0][9]_i_5_n_0 ;
  wire \registers_reg[0][10] ;
  wire \registers_reg[0][10]_i_2_n_0 ;
  wire \registers_reg[0][11] ;
  wire [11:0]\registers_reg[0][11]_i_2_0 ;
  wire \registers_reg[0][11]_i_2_n_0 ;
  wire [15:0]\registers_reg[0][15]_i_14 ;
  wire \registers_reg[0][8] ;
  wire \registers_reg[0][8]_i_2_n_0 ;
  wire \registers_reg[0][9] ;
  wire \registers_reg[0][9]_i_2_n_0 ;
  wire words_reg_0_127_0_0_i_12_n_0;
  wire words_reg_0_127_0_0_i_13_n_0;
  wire words_reg_0_127_0_0_i_15_n_0;
  wire words_reg_0_127_0_0_i_17_n_0;
  wire words_reg_0_127_0_0_i_19_n_0;
  wire words_reg_0_127_0_0_i_21_n_0;
  wire words_reg_0_127_0_0_i_23_n_0;
  wire words_reg_0_127_0_0_i_25_n_0;
  wire words_reg_0_127_0_0_i_31_n_0;
  wire words_reg_0_127_0_0_i_33_n_0;
  wire words_reg_0_127_0_0_i_35_n_0;
  wire words_reg_0_127_0_0_i_37_n_0;

  LUT6 #(
    .INIT(64'hAAEAAAEAAAEAAEEE)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(\FSM_onehot_state[0]_i_2_n_0 ),
        .I1(\FSM_onehot_state_reg[0] [2]),
        .I2(ir),
        .I3(\ir_reg[15]_1 [14]),
        .I4(\ir_reg[15]_1 [13]),
        .I5(\ir_reg[15]_1 [12]),
        .O(\ir_reg[13]_0 [0]));
  LUT6 #(
    .INIT(64'h02020F0002020000)) 
    \FSM_onehot_state[0]_i_2 
       (.I0(\FSM_onehot_state_reg[0] [1]),
        .I1(\ir_reg[15]_1 [14]),
        .I2(ir),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [13]),
        .I5(\FSM_onehot_state_reg[0] [0]),
        .O(\FSM_onehot_state[0]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hAA8A)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg[0] [0]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [12]),
        .I3(ir),
        .O(\ir_reg[13]_0 [1]));
  LUT4 #(
    .INIT(16'hFD00)) 
    \FSM_onehot_state[3]_i_1 
       (.I0(\ir_reg[15]_1 [13]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [14]),
        .I3(\FSM_onehot_state_reg[0] [1]),
        .O(\ir_reg[13]_0 [2]));
  LUT4 #(
    .INIT(16'hF0EE)) 
    \FSM_onehot_state[4]_i_4 
       (.I0(\ir_reg[15]_1 [12]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [14]),
        .I3(ir),
        .O(\ir_reg[12]_1 ));
  LUT2 #(
    .INIT(4'h8)) 
    branch_target__0_carry__0_i_2
       (.I0(\ir_reg[15]_1 [3]),
        .I1(jump_target_carry__0[4]),
        .O(\ir_reg[3]_1 ));
  LUT4 #(
    .INIT(16'h9666)) 
    branch_target__0_carry__0_i_4
       (.I0(\ir_reg[15]_1 [5]),
        .I1(jump_target_carry__0[6]),
        .I2(jump_target_carry__0[5]),
        .I3(\ir_reg[15]_1 [4]),
        .O(\ir_reg[5]_8 ));
  LUT2 #(
    .INIT(4'h8)) 
    branch_target__0_carry_i_1
       (.I0(\ir_reg[15]_1 [2]),
        .I1(jump_target_carry__0[3]),
        .O(DI[2]));
  LUT2 #(
    .INIT(4'h8)) 
    branch_target__0_carry_i_2
       (.I0(\ir_reg[15]_1 [1]),
        .I1(jump_target_carry__0[2]),
        .O(DI[1]));
  LUT2 #(
    .INIT(4'hE)) 
    branch_target__0_carry_i_3
       (.I0(\ir_reg[15]_1 [0]),
        .I1(jump_target_carry__0[1]),
        .O(DI[0]));
  LUT2 #(
    .INIT(4'h9)) 
    branch_target__0_carry_i_7
       (.I0(\ir_reg[15]_1 [0]),
        .I1(jump_target_carry__0[1]),
        .O(\ir_reg[0]_2 ));
  LUT4 #(
    .INIT(16'h758A)) 
    i__carry__0_i_2__0
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [6]),
        .I3(Q[6]),
        .O(\b_reg[6] [1]));
  LUT4 #(
    .INIT(16'hB847)) 
    i__carry__0_i_4__0
       (.I0(\ir_reg[15]_1 [4]),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [4]),
        .I3(Q[4]),
        .O(\b_reg[6] [0]));
  LUT5 #(
    .INIT(32'hDFFFFFD7)) 
    i__carry__0_i_5__0
       (.I0(\ir_reg[15]_1 [5]),
        .I1(\ir_reg[15]_1 [14]),
        .I2(ir),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [13]),
        .O(\ir_reg[5]_1 ));
  LUT4 #(
    .INIT(16'h758A)) 
    i__carry__1_i_2
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [10]),
        .I3(Q[10]),
        .O(\b_reg[10] ));
  LUT4 #(
    .INIT(16'h758A)) 
    i__carry__2_i_4
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [12]),
        .I3(Q[12]),
        .O(\b_reg[12] ));
  LUT6 #(
    .INIT(64'h00014444FFFD7777)) 
    i__carry_i_10
       (.I0(\ir_reg[15]_1 [3]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [3]),
        .O(\ir_reg[3]_0 ));
  LUT6 #(
    .INIT(64'h00014444FFFD7777)) 
    i__carry_i_11
       (.I0(\ir_reg[15]_1 [0]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [0]),
        .O(\ir_reg[0]_1 ));
  LUT4 #(
    .INIT(16'hB847)) 
    i__carry_i_2__0
       (.I0(\ir_reg[15]_1 [2]),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [2]),
        .I3(Q[2]),
        .O(\ir_reg[2]_1 [1]));
  LUT4 #(
    .INIT(16'hB847)) 
    i__carry_i_4__0
       (.I0(\ir_reg[15]_1 [0]),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [0]),
        .I3(Q[0]),
        .O(\ir_reg[2]_1 [0]));
  LUT4 #(
    .INIT(16'h01AA)) 
    i__carry_i_5__0
       (.I0(ir),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [12]),
        .I3(\ir_reg[15]_1 [14]),
        .O(\ir_reg[14]_0 ));
  LUT6 #(
    .INIT(64'h00014444FFFD7777)) 
    i__carry_i_9
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [5]),
        .O(\ir_reg[5]_7 ));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[0] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [0]),
        .Q(\ir_reg[15]_1 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[10] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [10]),
        .Q(\ir_reg[15]_1 [10]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[11] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [11]),
        .Q(\ir_reg[15]_1 [11]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[12] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [12]),
        .Q(\ir_reg[15]_1 [12]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[13] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [13]),
        .Q(\ir_reg[15]_1 [13]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[14] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [14]),
        .Q(ir),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[15] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [15]),
        .Q(\ir_reg[15]_1 [14]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[1] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [1]),
        .Q(\ir_reg[15]_1 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[2] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [2]),
        .Q(\ir_reg[15]_1 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[3] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [3]),
        .Q(\ir_reg[15]_1 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[4] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [4]),
        .Q(\ir_reg[15]_1 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[5] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [5]),
        .Q(\ir_reg[15]_1 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[6] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [6]),
        .Q(\ir_reg[15]_1 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[7] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [7]),
        .Q(\ir_reg[15]_1 [7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[8] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [8]),
        .Q(\ir_reg[15]_1 [8]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \ir_reg[9] 
       (.C(CLK),
        .CE(\ir_reg[0]_3 ),
        .D(\ir_reg[15]_3 [9]),
        .Q(\ir_reg[15]_1 [9]),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h8778)) 
    jump_target_carry__0_i_4
       (.I0(\ir_reg[15]_1 [8]),
        .I1(jump_target_carry__0[5]),
        .I2(jump_target_carry__0[6]),
        .I3(\ir_reg[15]_1 [9]),
        .O(\ir_reg[8]_0 [1]));
  LUT4 #(
    .INIT(16'h8778)) 
    jump_target_carry__0_i_5
       (.I0(\ir_reg[15]_1 [7]),
        .I1(jump_target_carry__0[4]),
        .I2(\ir_reg[15]_1 [8]),
        .I3(jump_target_carry__0[5]),
        .O(\ir_reg[8]_0 [0]));
  LUT4 #(
    .INIT(16'h8778)) 
    jump_target_carry_i_4
       (.I0(\ir_reg[15]_1 [6]),
        .I1(jump_target_carry__0[3]),
        .I2(\ir_reg[15]_1 [7]),
        .I3(jump_target_carry__0[4]),
        .O(\ir_reg[6]_0 [2]));
  LUT4 #(
    .INIT(16'h8778)) 
    jump_target_carry_i_5
       (.I0(\ir_reg[15]_1 [5]),
        .I1(jump_target_carry__0[2]),
        .I2(\ir_reg[15]_1 [6]),
        .I3(jump_target_carry__0[3]),
        .O(\ir_reg[6]_0 [1]));
  LUT4 #(
    .INIT(16'hE11E)) 
    jump_target_carry_i_6
       (.I0(\ir_reg[15]_1 [4]),
        .I1(jump_target_carry__0[1]),
        .I2(\ir_reg[15]_1 [5]),
        .I3(jump_target_carry__0[2]),
        .O(\ir_reg[6]_0 [0]));
  LUT3 #(
    .INIT(8'h35)) 
    \last_write_address[0]_i_1 
       (.I0(\a_reg[0] ),
        .I1(\last_write_address_reg[0] ),
        .I2(\ir_reg[2]_0 ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'hFFFF1DFF00001D00)) 
    \pc[0]_i_1 
       (.I0(\pc_reg[0]_0 ),
        .I1(\ir_reg[15]_1 [11]),
        .I2(\pc_reg[0]_1 ),
        .I3(\ir_reg[15]_2 ),
        .I4(\pc_reg[0]_2 ),
        .I5(jump_target_carry__0[0]),
        .O(\ir_reg[11]_0 ));
  LUT6 #(
    .INIT(64'h00000000F0EEFFFF)) 
    \pc[7]_i_3 
       (.I0(\ir_reg[15]_1 [12]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [14]),
        .I3(ir),
        .I4(\FSM_onehot_state_reg[0] [2]),
        .I5(\FSM_onehot_state[0]_i_2_n_0 ),
        .O(\ir_reg[12]_0 ));
  LUT6 #(
    .INIT(64'h0101015501550101)) 
    \pc[7]_i_5 
       (.I0(cpu_reset),
        .I1(\ir_reg[15]_1 [14]),
        .I2(\pc[7]_i_8_n_0 ),
        .I3(\pc[7]_i_9_n_0 ),
        .I4(\pc_reg[0] ),
        .I5(\ir_reg[15]_1 [12]),
        .O(\ir_reg[15]_2 ));
  LUT4 #(
    .INIT(16'hFFDF)) 
    \pc[7]_i_8 
       (.I0(\FSM_onehot_state_reg[0] [0]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [12]),
        .I3(ir),
        .O(\pc[7]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFDFF)) 
    \pc[7]_i_9 
       (.I0(\ir_reg[15]_1 [13]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [14]),
        .I3(\FSM_onehot_state_reg[0] [1]),
        .O(\pc[7]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'h44A44AAA)) 
    \registers[0][0]_i_1 
       (.I0(alu_or_mem),
        .I1(read_data0[0]),
        .I2(\ir_reg[2]_0 ),
        .I3(\last_write_address_reg[0] ),
        .I4(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [0]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][10]_i_1 
       (.I0(\registers_reg[0][10]_i_2_n_0 ),
        .I1(alu_or_mem),
        .I2(read_data0[10]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [10]));
  LUT6 #(
    .INIT(64'hA0CFA0C0AFCFA0CF)) 
    \registers[0][10]_i_3 
       (.I0(\registers_reg[0][11]_i_2_0 [10]),
        .I1(data1[10]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[0]_0 ),
        .I4(Q[10]),
        .I5(\ir_reg[5]_2 ),
        .O(\registers[0][10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][10]_i_5 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [10]),
        .O(\ir_reg[5]_2 ));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][11]_i_1 
       (.I0(\registers_reg[0][11]_i_2_n_0 ),
        .I1(alu_or_mem),
        .I2(read_data0[11]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [11]));
  LUT4 #(
    .INIT(16'h8A75)) 
    \registers[0][11]_i_10 
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [8]),
        .I3(Q[8]),
        .O(\b_reg[11] [0]));
  LUT6 #(
    .INIT(64'hA0CFA0C0AFCFA0CF)) 
    \registers[0][11]_i_3 
       (.I0(\registers_reg[0][11]_i_2_0 [11]),
        .I1(data1[11]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[0]_0 ),
        .I4(Q[11]),
        .I5(\registers[0][11]_i_6_n_0 ),
        .O(\registers[0][11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][11]_i_6 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [11]),
        .O(\registers[0][11]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h8A75)) 
    \registers[0][11]_i_7 
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [11]),
        .I3(Q[11]),
        .O(\b_reg[11] [2]));
  LUT4 #(
    .INIT(16'h8A75)) 
    \registers[0][11]_i_9 
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [9]),
        .I3(Q[9]),
        .O(\b_reg[11] [1]));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][12]_i_5 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [12]),
        .O(\ir_reg[5]_3 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][13]_i_5 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [13]),
        .O(\ir_reg[5]_4 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][14]_i_5 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [14]),
        .O(\ir_reg[5]_5 ));
  LUT6 #(
    .INIT(64'h0000100000000000)) 
    \registers[0][15]_i_1 
       (.I0(\registers[0][15]_i_3_n_0 ),
        .I1(\registers[0][15]_i_4_n_0 ),
        .I2(\FSM_onehot_state_reg[0] [2]),
        .I3(datapath_enable),
        .I4(\registers[0][15]_i_5_n_0 ),
        .I5(\registers[0][15]_i_6_n_0 ),
        .O(\FSM_onehot_state_reg[3]_4 ));
  LUT2 #(
    .INIT(4'h2)) 
    \registers[0][15]_i_11 
       (.I0(ir),
        .I1(\ir_reg[15]_1 [14]),
        .O(\ir_reg[14]_1 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][15]_i_15 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [15]),
        .O(\ir_reg[5]_6 ));
  LUT4 #(
    .INIT(16'h8A75)) 
    \registers[0][15]_i_16 
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [15]),
        .I3(Q[15]),
        .O(\b_reg[15] [2]));
  LUT4 #(
    .INIT(16'h8A75)) 
    \registers[0][15]_i_17 
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [14]),
        .I3(Q[14]),
        .O(\b_reg[15] [1]));
  LUT4 #(
    .INIT(16'h8A75)) 
    \registers[0][15]_i_18 
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [13]),
        .I3(Q[13]),
        .O(\b_reg[15] [0]));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAA8)) 
    \registers[0][15]_i_3 
       (.I0(\ir_reg[15]_1 [8]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [12]),
        .I3(\ir_reg[15]_1 [14]),
        .I4(ir),
        .I5(\ir_reg[15]_1 [5]),
        .O(\registers[0][15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAABAAAAAAA8)) 
    \registers[0][15]_i_4 
       (.I0(\ir_reg[15]_1 [6]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [12]),
        .I3(\ir_reg[15]_1 [14]),
        .I4(ir),
        .I5(\ir_reg[15]_1 [3]),
        .O(\registers[0][15]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'hF0FE)) 
    \registers[0][15]_i_5 
       (.I0(\ir_reg[15]_1 [12]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [14]),
        .I3(ir),
        .O(\registers[0][15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h5555555455555557)) 
    \registers[0][15]_i_6 
       (.I0(\ir_reg[15]_1 [7]),
        .I1(\ir_reg[15]_1 [13]),
        .I2(\ir_reg[15]_1 [12]),
        .I3(\ir_reg[15]_1 [14]),
        .I4(ir),
        .I5(\ir_reg[15]_1 [4]),
        .O(\registers[0][15]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'hA280)) 
    \registers[0][15]_i_8 
       (.I0(read_data0[12]),
        .I1(\ir_reg[2]_0 ),
        .I2(\last_write_address_reg[0] ),
        .I3(\a_reg[0] ),
        .O(\b_reg[15]_0 ));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][1]_i_1 
       (.I0(D[1]),
        .I1(alu_or_mem),
        .I2(read_data0[1]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [1]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][2]_i_1 
       (.I0(D[2]),
        .I1(alu_or_mem),
        .I2(read_data0[2]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [2]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][3]_i_1 
       (.I0(D[3]),
        .I1(alu_or_mem),
        .I2(read_data0[3]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [3]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][4]_i_1 
       (.I0(D[4]),
        .I1(alu_or_mem),
        .I2(read_data0[4]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [4]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][5]_i_1 
       (.I0(D[5]),
        .I1(alu_or_mem),
        .I2(read_data0[5]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [5]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][6]_i_1 
       (.I0(D[6]),
        .I1(alu_or_mem),
        .I2(read_data0[6]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [6]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][7]_i_1 
       (.I0(D[7]),
        .I1(alu_or_mem),
        .I2(read_data0[7]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [7]));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][8]_i_1 
       (.I0(\registers_reg[0][8]_i_2_n_0 ),
        .I1(alu_or_mem),
        .I2(read_data0[8]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [8]));
  LUT6 #(
    .INIT(64'hA0AFCFCFA0A0C0CF)) 
    \registers[0][8]_i_3 
       (.I0(\registers_reg[0][11]_i_2_0 [8]),
        .I1(data1[8]),
        .I2(\ir_reg[15]_0 ),
        .I3(\registers[0][8]_i_5_n_0 ),
        .I4(\ir_reg[0]_0 ),
        .I5(Q[8]),
        .O(\registers[0][8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][8]_i_5 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [8]),
        .O(\registers[0][8]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hB8B888B8B8888888)) 
    \registers[0][9]_i_1 
       (.I0(\registers_reg[0][9]_i_2_n_0 ),
        .I1(alu_or_mem),
        .I2(read_data0[9]),
        .I3(\ir_reg[2]_0 ),
        .I4(\last_write_address_reg[0] ),
        .I5(\a_reg[0] ),
        .O(\FSM_onehot_state_reg[3]_7 [9]));
  LUT6 #(
    .INIT(64'hA0AFCFCFA0A0C0CF)) 
    \registers[0][9]_i_3 
       (.I0(\registers_reg[0][11]_i_2_0 [9]),
        .I1(data1[9]),
        .I2(\ir_reg[15]_0 ),
        .I3(\registers[0][9]_i_5_n_0 ),
        .I4(\ir_reg[0]_0 ),
        .I5(Q[9]),
        .O(\registers[0][9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    \registers[0][9]_i_5 
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [9]),
        .O(\registers[0][9]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \registers[1][15]_i_1 
       (.I0(\registers[0][15]_i_6_n_0 ),
        .I1(\registers[0][15]_i_4_n_0 ),
        .I2(\FSM_onehot_state_reg[0] [2]),
        .I3(datapath_enable),
        .I4(\registers[0][15]_i_5_n_0 ),
        .I5(\registers[0][15]_i_3_n_0 ),
        .O(\FSM_onehot_state_reg[3]_3 ));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \registers[2][15]_i_1 
       (.I0(\registers[0][15]_i_3_n_0 ),
        .I1(\registers[0][15]_i_4_n_0 ),
        .I2(\FSM_onehot_state_reg[0] [2]),
        .I3(datapath_enable),
        .I4(\registers[0][15]_i_5_n_0 ),
        .I5(\registers[0][15]_i_6_n_0 ),
        .O(\FSM_onehot_state_reg[3] ));
  LUT6 #(
    .INIT(64'h0000000000004000)) 
    \registers[3][15]_i_1 
       (.I0(\registers[0][15]_i_6_n_0 ),
        .I1(\registers[0][15]_i_4_n_0 ),
        .I2(\FSM_onehot_state_reg[0] [2]),
        .I3(datapath_enable),
        .I4(\registers[0][15]_i_5_n_0 ),
        .I5(\registers[0][15]_i_3_n_0 ),
        .O(\FSM_onehot_state_reg[3]_6 ));
  LUT6 #(
    .INIT(64'h0040000000000000)) 
    \registers[4][15]_i_1 
       (.I0(\registers[0][15]_i_5_n_0 ),
        .I1(datapath_enable),
        .I2(\FSM_onehot_state_reg[0] [2]),
        .I3(\registers[0][15]_i_4_n_0 ),
        .I4(\registers[0][15]_i_6_n_0 ),
        .I5(\registers[0][15]_i_3_n_0 ),
        .O(\FSM_onehot_state_reg[3]_0 ));
  LUT6 #(
    .INIT(64'h4000000000000000)) 
    \registers[5][15]_i_1 
       (.I0(\registers[0][15]_i_5_n_0 ),
        .I1(datapath_enable),
        .I2(\FSM_onehot_state_reg[0] [2]),
        .I3(\registers[0][15]_i_4_n_0 ),
        .I4(\registers[0][15]_i_6_n_0 ),
        .I5(\registers[0][15]_i_3_n_0 ),
        .O(\FSM_onehot_state_reg[3]_2 ));
  LUT6 #(
    .INIT(64'h0010000000000000)) 
    \registers[6][15]_i_1 
       (.I0(\registers[0][15]_i_4_n_0 ),
        .I1(\registers[0][15]_i_6_n_0 ),
        .I2(\registers[0][15]_i_3_n_0 ),
        .I3(\registers[0][15]_i_5_n_0 ),
        .I4(datapath_enable),
        .I5(\FSM_onehot_state_reg[0] [2]),
        .O(\FSM_onehot_state_reg[3]_5 ));
  LUT6 #(
    .INIT(64'h0020000000000000)) 
    \registers[7][15]_i_1 
       (.I0(\registers[0][15]_i_4_n_0 ),
        .I1(\registers[0][15]_i_6_n_0 ),
        .I2(\registers[0][15]_i_3_n_0 ),
        .I3(\registers[0][15]_i_5_n_0 ),
        .I4(datapath_enable),
        .I5(\FSM_onehot_state_reg[0] [2]),
        .O(\FSM_onehot_state_reg[3]_1 ));
  MUXF7 \registers_reg[0][10]_i_2 
       (.I0(\registers[0][10]_i_3_n_0 ),
        .I1(\registers_reg[0][10] ),
        .O(\registers_reg[0][10]_i_2_n_0 ),
        .S(\ir_reg[2]_0 ));
  MUXF7 \registers_reg[0][11]_i_2 
       (.I0(\registers[0][11]_i_3_n_0 ),
        .I1(\registers_reg[0][11] ),
        .O(\registers_reg[0][11]_i_2_n_0 ),
        .S(\ir_reg[2]_0 ));
  MUXF7 \registers_reg[0][8]_i_2 
       (.I0(\registers[0][8]_i_3_n_0 ),
        .I1(\registers_reg[0][8] ),
        .O(\registers_reg[0][8]_i_2_n_0 ),
        .S(\ir_reg[2]_0 ));
  MUXF7 \registers_reg[0][9]_i_2 
       (.I0(\registers[0][9]_i_3_n_0 ),
        .I1(\registers_reg[0][9] ),
        .O(\registers_reg[0][9]_i_2_n_0 ),
        .S(\ir_reg[2]_0 ));
  LUT6 #(
    .INIT(64'hE200000000000000)) 
    words_reg_0_127_0_0_i_1
       (.I0(\a_reg[0] ),
        .I1(\ir_reg[2]_0 ),
        .I2(\last_write_address_reg[0] ),
        .I3(words_reg_0_127_0_0_i_12_n_0),
        .I4(\FSM_onehot_state_reg[0] [2]),
        .I5(datapath_enable),
        .O(E));
  LUT5 #(
    .INIT(32'h00000002)) 
    words_reg_0_127_0_0_i_10
       (.I0(\ir_reg[15]_1 [2]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [14]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [13]),
        .O(\ir_reg[2]_0 ));
  LUT4 #(
    .INIT(16'h0002)) 
    words_reg_0_127_0_0_i_12
       (.I0(\ir_reg[15]_1 [14]),
        .I1(\ir_reg[15]_1 [12]),
        .I2(\ir_reg[15]_1 [13]),
        .I3(ir),
        .O(words_reg_0_127_0_0_i_12_n_0));
  LUT6 #(
    .INIT(64'hA0CFA0C0AFCFA0CF)) 
    words_reg_0_127_0_0_i_13
       (.I0(\registers_reg[0][11]_i_2_0 [7]),
        .I1(data1[7]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[0]_0 ),
        .I4(Q[7]),
        .I5(words_reg_0_127_0_0_i_31_n_0),
        .O(words_reg_0_127_0_0_i_13_n_0));
  LUT6 #(
    .INIT(64'hA0CFA0C0AFCFA0CF)) 
    words_reg_0_127_0_0_i_15
       (.I0(\registers_reg[0][11]_i_2_0 [6]),
        .I1(data1[6]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[0]_0 ),
        .I4(Q[6]),
        .I5(\ir_reg[5]_0 ),
        .O(words_reg_0_127_0_0_i_15_n_0));
  LUT6 #(
    .INIT(64'hA0AFCFCFA0A0C0CF)) 
    words_reg_0_127_0_0_i_17
       (.I0(\registers_reg[0][11]_i_2_0 [5]),
        .I1(data1[5]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[5]_7 ),
        .I4(\ir_reg[0]_0 ),
        .I5(Q[5]),
        .O(words_reg_0_127_0_0_i_17_n_0));
  LUT6 #(
    .INIT(64'hA0AFCFCFA0A0C0CF)) 
    words_reg_0_127_0_0_i_19
       (.I0(\registers_reg[0][11]_i_2_0 [4]),
        .I1(data1[4]),
        .I2(\ir_reg[15]_0 ),
        .I3(words_reg_0_127_0_0_i_33_n_0),
        .I4(\ir_reg[0]_0 ),
        .I5(Q[4]),
        .O(words_reg_0_127_0_0_i_19_n_0));
  MUXF7 words_reg_0_127_0_0_i_2
       (.I0(words_reg_0_127_0_0_i_13_n_0),
        .I1(\last_write_address_reg[7] ),
        .O(D[7]),
        .S(\ir_reg[2]_0 ));
  LUT6 #(
    .INIT(64'hA0CFA0C0AFCFA0CF)) 
    words_reg_0_127_0_0_i_21
       (.I0(\registers_reg[0][11]_i_2_0 [3]),
        .I1(data1[3]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[0]_0 ),
        .I4(Q[3]),
        .I5(\ir_reg[3]_0 ),
        .O(words_reg_0_127_0_0_i_21_n_0));
  LUT6 #(
    .INIT(64'hA0CFA0C0AFCFA0CF)) 
    words_reg_0_127_0_0_i_23
       (.I0(\registers_reg[0][11]_i_2_0 [2]),
        .I1(data1[2]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[0]_0 ),
        .I4(Q[2]),
        .I5(words_reg_0_127_0_0_i_35_n_0),
        .O(words_reg_0_127_0_0_i_23_n_0));
  LUT6 #(
    .INIT(64'hF202FBFBF2020B0B)) 
    words_reg_0_127_0_0_i_25
       (.I0(Q[1]),
        .I1(words_reg_0_127_0_0_i_37_n_0),
        .I2(\ir_reg[15]_0 ),
        .I3(\registers_reg[0][11]_i_2_0 [1]),
        .I4(\ir_reg[0]_0 ),
        .I5(data1[1]),
        .O(words_reg_0_127_0_0_i_25_n_0));
  LUT5 #(
    .INIT(32'hEBFEEBFF)) 
    words_reg_0_127_0_0_i_28
       (.I0(\ir_reg[15]_1 [14]),
        .I1(\ir_reg[15]_1 [12]),
        .I2(\ir_reg[15]_1 [13]),
        .I3(ir),
        .I4(\ir_reg[15]_1 [1]),
        .O(\ir_reg[15]_0 ));
  LUT5 #(
    .INIT(32'hFFFFCFFD)) 
    words_reg_0_127_0_0_i_29
       (.I0(\ir_reg[15]_1 [0]),
        .I1(\ir_reg[15]_1 [12]),
        .I2(\ir_reg[15]_1 [13]),
        .I3(ir),
        .I4(\ir_reg[15]_1 [14]),
        .O(\ir_reg[0]_0 ));
  MUXF7 words_reg_0_127_0_0_i_3
       (.I0(words_reg_0_127_0_0_i_15_n_0),
        .I1(\last_write_address_reg[6] ),
        .O(D[6]),
        .S(\ir_reg[2]_0 ));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    words_reg_0_127_0_0_i_31
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [7]),
        .O(words_reg_0_127_0_0_i_31_n_0));
  LUT6 #(
    .INIT(64'h00014CC4FFFD7FF7)) 
    words_reg_0_127_0_0_i_32
       (.I0(\ir_reg[15]_1 [5]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [6]),
        .O(\ir_reg[5]_0 ));
  LUT6 #(
    .INIT(64'h00014444FFFD7777)) 
    words_reg_0_127_0_0_i_33
       (.I0(\ir_reg[15]_1 [4]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [4]),
        .O(words_reg_0_127_0_0_i_33_n_0));
  LUT6 #(
    .INIT(64'h00014444FFFD7777)) 
    words_reg_0_127_0_0_i_35
       (.I0(\ir_reg[15]_1 [2]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [2]),
        .O(words_reg_0_127_0_0_i_35_n_0));
  LUT6 #(
    .INIT(64'h00014444FFFD7777)) 
    words_reg_0_127_0_0_i_37
       (.I0(\ir_reg[15]_1 [1]),
        .I1(ir),
        .I2(\ir_reg[15]_1 [13]),
        .I3(\ir_reg[15]_1 [12]),
        .I4(\ir_reg[15]_1 [14]),
        .I5(\registers_reg[0][15]_i_14 [1]),
        .O(words_reg_0_127_0_0_i_37_n_0));
  LUT4 #(
    .INIT(16'h47B8)) 
    words_reg_0_127_0_0_i_38
       (.I0(\ir_reg[15]_1 [3]),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [3]),
        .I3(Q[3]),
        .O(S[1]));
  MUXF7 words_reg_0_127_0_0_i_4
       (.I0(words_reg_0_127_0_0_i_17_n_0),
        .I1(\last_write_address_reg[5] ),
        .O(D[5]),
        .S(\ir_reg[2]_0 ));
  LUT4 #(
    .INIT(16'h47B8)) 
    words_reg_0_127_0_0_i_40
       (.I0(\ir_reg[15]_1 [1]),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [1]),
        .I3(Q[1]),
        .O(S[0]));
  LUT4 #(
    .INIT(16'h8A75)) 
    words_reg_0_127_0_0_i_42
       (.I0(\ir_reg[5]_1 ),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [7]),
        .I3(Q[7]),
        .O(\b_reg[7] [1]));
  LUT4 #(
    .INIT(16'h47B8)) 
    words_reg_0_127_0_0_i_44
       (.I0(\ir_reg[15]_1 [5]),
        .I1(\ir_reg[14]_0 ),
        .I2(\registers_reg[0][15]_i_14 [5]),
        .I3(Q[5]),
        .O(\b_reg[7] [0]));
  MUXF7 words_reg_0_127_0_0_i_5
       (.I0(words_reg_0_127_0_0_i_19_n_0),
        .I1(\last_write_address_reg[4] ),
        .O(D[4]),
        .S(\ir_reg[2]_0 ));
  MUXF7 words_reg_0_127_0_0_i_6
       (.I0(words_reg_0_127_0_0_i_21_n_0),
        .I1(\last_write_address_reg[3] ),
        .O(D[3]),
        .S(\ir_reg[2]_0 ));
  MUXF7 words_reg_0_127_0_0_i_7
       (.I0(words_reg_0_127_0_0_i_23_n_0),
        .I1(\last_write_address_reg[2] ),
        .O(D[2]),
        .S(\ir_reg[2]_0 ));
  MUXF7 words_reg_0_127_0_0_i_8
       (.I0(words_reg_0_127_0_0_i_25_n_0),
        .I1(\last_write_address_reg[1] ),
        .O(D[1]),
        .S(\ir_reg[2]_0 ));
  LUT6 #(
    .INIT(64'h5F3050305F3F5F30)) 
    words_reg_0_127_0_0_i_9
       (.I0(\registers_reg[0][11]_i_2_0 [0]),
        .I1(data1[0]),
        .I2(\ir_reg[15]_0 ),
        .I3(\ir_reg[0]_0 ),
        .I4(\ir_reg[0]_1 ),
        .I5(Q[0]),
        .O(\a_reg[0] ));
endmodule

module next_pc_logic
   (\pc_reg[6] ,
    \pc_reg[5] ,
    \ir_reg[11] ,
    DI,
    \pc_reg[4] ,
    \pc_reg[7] ,
    \pc_reg[7]_0 ,
    \pc_reg[4]_0 ,
    \pc_reg[4]_1 ,
    \pc_reg[7]_1 ,
    \pc_reg[7]_2 ,
    \pc_reg[1] ,
    \pc_reg[1]_0 ,
    \pc_reg[1]_1 ,
    \pc_reg[1]_2 ,
    \pc_reg[3] ,
    \pc_reg[3]_0 ,
    \pc_reg[4]_2 ,
    \pc_reg[4]_3 );
  output [3:0]\pc_reg[6] ;
  output [3:0]\pc_reg[5] ;
  output [2:0]\ir_reg[11] ;
  input [2:0]DI;
  input [3:0]\pc_reg[4] ;
  input [1:0]\pc_reg[7] ;
  input [2:0]\pc_reg[7]_0 ;
  input [2:0]\pc_reg[4]_0 ;
  input [3:0]\pc_reg[4]_1 ;
  input [1:0]\pc_reg[7]_1 ;
  input [2:0]\pc_reg[7]_2 ;
  input [0:0]\pc_reg[1] ;
  input \pc_reg[1]_0 ;
  input \pc_reg[1]_1 ;
  input \pc_reg[1]_2 ;
  input \pc_reg[3] ;
  input \pc_reg[3]_0 ;
  input \pc_reg[4]_2 ;
  input \pc_reg[4]_3 ;

  wire [2:0]DI;
  wire branch_target__0_carry_n_0;
  wire [2:0]\ir_reg[11] ;
  wire jump_target_carry_n_0;
  wire [4:1]p_1_in;
  wire [4:1]p_3_in;
  wire [0:0]\pc_reg[1] ;
  wire \pc_reg[1]_0 ;
  wire \pc_reg[1]_1 ;
  wire \pc_reg[1]_2 ;
  wire \pc_reg[3] ;
  wire \pc_reg[3]_0 ;
  wire [3:0]\pc_reg[4] ;
  wire [2:0]\pc_reg[4]_0 ;
  wire [3:0]\pc_reg[4]_1 ;
  wire \pc_reg[4]_2 ;
  wire \pc_reg[4]_3 ;
  wire [3:0]\pc_reg[5] ;
  wire [3:0]\pc_reg[6] ;
  wire [1:0]\pc_reg[7] ;
  wire [2:0]\pc_reg[7]_0 ;
  wire [1:0]\pc_reg[7]_1 ;
  wire [2:0]\pc_reg[7]_2 ;
  wire [2:0]NLW_branch_target__0_carry_CO_UNCONNECTED;
  wire [3:0]NLW_branch_target__0_carry__0_CO_UNCONNECTED;
  wire [3:3]NLW_branch_target__0_carry__0_O_UNCONNECTED;
  wire [2:0]NLW_jump_target_carry_CO_UNCONNECTED;
  wire [3:0]NLW_jump_target_carry__0_CO_UNCONNECTED;
  wire [3:3]NLW_jump_target_carry__0_O_UNCONNECTED;

  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 branch_target__0_carry
       (.CI(1'b0),
        .CO({branch_target__0_carry_n_0,NLW_branch_target__0_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({DI,1'b0}),
        .O({p_1_in[4:3],\pc_reg[6] [0],p_1_in[1]}),
        .S(\pc_reg[4] ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 branch_target__0_carry__0
       (.CI(branch_target__0_carry_n_0),
        .CO(NLW_branch_target__0_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\pc_reg[7] }),
        .O({NLW_branch_target__0_carry__0_O_UNCONNECTED[3],\pc_reg[6] [3:1]}),
        .S({1'b0,\pc_reg[7]_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  (* OPT_MODIFIED = "PROPCONST" *) 
  CARRY4 jump_target_carry
       (.CI(1'b0),
        .CO({jump_target_carry_n_0,NLW_jump_target_carry_CO_UNCONNECTED[2:0]}),
        .CYINIT(1'b0),
        .DI({\pc_reg[4]_0 ,1'b0}),
        .O({p_3_in[4:3],\pc_reg[5] [0],p_3_in[1]}),
        .S(\pc_reg[4]_1 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 jump_target_carry__0
       (.CI(jump_target_carry_n_0),
        .CO(NLW_jump_target_carry__0_CO_UNCONNECTED[3:0]),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,\pc_reg[7]_1 }),
        .O({NLW_jump_target_carry__0_O_UNCONNECTED[3],\pc_reg[5] [3:1]}),
        .S({1'b0,\pc_reg[7]_2 }));
  LUT6 #(
    .INIT(64'hF000AA33F0FFAA33)) 
    \pc[1]_i_1 
       (.I0(p_3_in[1]),
        .I1(\pc_reg[1] ),
        .I2(p_1_in[1]),
        .I3(\pc_reg[1]_0 ),
        .I4(\pc_reg[1]_1 ),
        .I5(\pc_reg[1]_2 ),
        .O(\ir_reg[11] [0]));
  LUT6 #(
    .INIT(64'hCC55F000CC55F0FF)) 
    \pc[3]_i_1 
       (.I0(\pc_reg[3] ),
        .I1(p_1_in[3]),
        .I2(p_3_in[3]),
        .I3(\pc_reg[1]_0 ),
        .I4(\pc_reg[1]_1 ),
        .I5(\pc_reg[3]_0 ),
        .O(\ir_reg[11] [1]));
  LUT6 #(
    .INIT(64'hF3A0F3AF03A003AF)) 
    \pc[4]_i_1 
       (.I0(p_3_in[4]),
        .I1(\pc_reg[4]_2 ),
        .I2(\pc_reg[1]_0 ),
        .I3(\pc_reg[1]_1 ),
        .I4(\pc_reg[4]_3 ),
        .I5(p_1_in[4]),
        .O(\ir_reg[11] [2]));
endmodule

module program_counter
   (\FSM_onehot_state_reg[3] ,
    \pc_reg[4]_0 ,
    \pc_reg[3]_0 ,
    Q,
    \pc_reg[5]_0 ,
    \pc_reg[4]_1 ,
    \pc_reg[3]_1 ,
    \pc_reg[7]_0 ,
    \pc_reg[6]_0 ,
    \pc_reg[6]_1 ,
    \pc_reg[3]_2 ,
    \pc_reg[1]_0 ,
    \FSM_onehot_state_reg[4] ,
    \FSM_onehot_state_reg[4]_0 ,
    D,
    \pc_reg[2]_0 ,
    p_3_in,
    \pc_reg[7]_1 ,
    \pc_reg[7]_2 ,
    p_1_in,
    \pc_reg[5]_1 ,
    \pc_reg[6]_2 ,
    \pc_reg[7]_3 ,
    jump_target_carry__0,
    \ir_reg[15] ,
    \ir_reg[12] ,
    cpu_reset,
    \pc_reg[7]_4 ,
    CLK);
  output [1:0]\FSM_onehot_state_reg[3] ;
  output [15:0]\pc_reg[4]_0 ;
  output [2:0]\pc_reg[3]_0 ;
  output [6:0]Q;
  output [1:0]\pc_reg[5]_0 ;
  output \pc_reg[4]_1 ;
  output \pc_reg[3]_1 ;
  output [1:0]\pc_reg[7]_0 ;
  output [0:0]\pc_reg[6]_0 ;
  output [0:0]\pc_reg[6]_1 ;
  output [2:0]\pc_reg[3]_2 ;
  output [0:0]\pc_reg[1]_0 ;
  input [1:0]\FSM_onehot_state_reg[4] ;
  input \FSM_onehot_state_reg[4]_0 ;
  input [3:0]D;
  input \pc_reg[2]_0 ;
  input [3:0]p_3_in;
  input \pc_reg[7]_1 ;
  input \pc_reg[7]_2 ;
  input [3:0]p_1_in;
  input \pc_reg[5]_1 ;
  input \pc_reg[6]_2 ;
  input \pc_reg[7]_3 ;
  input [10:0]jump_target_carry__0;
  input [1:0]\ir_reg[15] ;
  input \ir_reg[12] ;
  input cpu_reset;
  input [0:0]\pc_reg[7]_4 ;
  input CLK;

  wire CLK;
  wire [3:0]D;
  wire \FSM_onehot_state[4]_i_6_n_0 ;
  wire \FSM_onehot_state[4]_i_7_n_0 ;
  wire \FSM_onehot_state[4]_i_8_n_0 ;
  wire \FSM_onehot_state[4]_i_9_n_0 ;
  wire [1:0]\FSM_onehot_state_reg[3] ;
  wire [1:0]\FSM_onehot_state_reg[4] ;
  wire \FSM_onehot_state_reg[4]_0 ;
  wire [6:0]Q;
  wire cpu_reset;
  wire \ir[0]_i_2_n_0 ;
  wire \ir[0]_i_3_n_0 ;
  wire \ir[10]_i_2_n_0 ;
  wire \ir[10]_i_3_n_0 ;
  wire \ir[11]_i_2_n_0 ;
  wire \ir[11]_i_3_n_0 ;
  wire \ir[12]_i_2_n_0 ;
  wire \ir[12]_i_3_n_0 ;
  wire \ir[12]_i_4_n_0 ;
  wire \ir[12]_i_5_n_0 ;
  wire \ir[14]_i_2_n_0 ;
  wire \ir[14]_i_3_n_0 ;
  wire \ir[14]_i_4_n_0 ;
  wire \ir[15]_i_3_n_0 ;
  wire \ir[15]_i_4_n_0 ;
  wire \ir[15]_i_5_n_0 ;
  wire \ir[15]_i_6_n_0 ;
  wire \ir[15]_i_7_n_0 ;
  wire \ir[15]_i_8_n_0 ;
  wire \ir[1]_i_2_n_0 ;
  wire \ir[1]_i_3_n_0 ;
  wire \ir[1]_i_4_n_0 ;
  wire \ir[2]_i_2_n_0 ;
  wire \ir[2]_i_3_n_0 ;
  wire \ir[2]_i_4_n_0 ;
  wire \ir[3]_i_2_n_0 ;
  wire \ir[3]_i_3_n_0 ;
  wire \ir[3]_i_4_n_0 ;
  wire \ir[3]_i_5_n_0 ;
  wire \ir[3]_i_6_n_0 ;
  wire \ir[4]_i_2_n_0 ;
  wire \ir[4]_i_3_n_0 ;
  wire \ir[4]_i_4_n_0 ;
  wire \ir[4]_i_5_n_0 ;
  wire \ir[5]_i_2_n_0 ;
  wire \ir[5]_i_3_n_0 ;
  wire \ir[5]_i_4_n_0 ;
  wire \ir[5]_i_5_n_0 ;
  wire \ir[6]_i_2_n_0 ;
  wire \ir[6]_i_3_n_0 ;
  wire \ir[6]_i_4_n_0 ;
  wire \ir[6]_i_5_n_0 ;
  wire \ir[6]_i_6_n_0 ;
  wire \ir[6]_i_7_n_0 ;
  wire \ir[7]_i_2_n_0 ;
  wire \ir[7]_i_3_n_0 ;
  wire \ir[7]_i_4_n_0 ;
  wire \ir[8]_i_2_n_0 ;
  wire \ir[8]_i_3_n_0 ;
  wire \ir[9]_i_2_n_0 ;
  wire \ir[9]_i_3_n_0 ;
  wire \ir[9]_i_4_n_0 ;
  wire \ir_reg[12] ;
  wire [1:0]\ir_reg[15] ;
  wire [10:0]jump_target_carry__0;
  wire [7:2]next_pc;
  wire [3:0]p_1_in;
  wire [3:0]p_3_in;
  wire \pc[2]_i_2_n_0 ;
  wire \pc[5]_i_2_n_0 ;
  wire \pc[6]_i_2_n_0 ;
  wire \pc[7]_i_10_n_0 ;
  wire \pc[7]_i_6_n_0 ;
  wire [0:0]\pc_reg[1]_0 ;
  wire \pc_reg[2]_0 ;
  wire [2:0]\pc_reg[3]_0 ;
  wire \pc_reg[3]_1 ;
  wire [2:0]\pc_reg[3]_2 ;
  wire [15:0]\pc_reg[4]_0 ;
  wire \pc_reg[4]_1 ;
  wire [1:0]\pc_reg[5]_0 ;
  wire \pc_reg[5]_1 ;
  wire [0:0]\pc_reg[6]_0 ;
  wire [0:0]\pc_reg[6]_1 ;
  wire \pc_reg[6]_2 ;
  wire [1:0]\pc_reg[7]_0 ;
  wire \pc_reg[7]_1 ;
  wire \pc_reg[7]_2 ;
  wire \pc_reg[7]_3 ;
  wire [0:0]\pc_reg[7]_4 ;
  wire \pc_reg_n_0_[7] ;

  (* OPT_MODIFIED = "RETARGET" *) 
  LUT3 #(
    .INIT(8'h2A)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(\FSM_onehot_state_reg[4] [0]),
        .I1(\pc_reg[4]_0 [13]),
        .I2(\pc_reg[4]_0 [15]),
        .O(\FSM_onehot_state_reg[3] [0]));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT5 #(
    .INIT(32'hF8888888)) 
    \FSM_onehot_state[4]_i_3 
       (.I0(\FSM_onehot_state_reg[4] [1]),
        .I1(\FSM_onehot_state_reg[4]_0 ),
        .I2(\pc_reg[4]_0 [15]),
        .I3(\pc_reg[4]_0 [13]),
        .I4(\FSM_onehot_state_reg[4] [0]),
        .O(\FSM_onehot_state_reg[3] [1]));
  (* OPT_MODIFIED = "RETARGET" *) 
  LUT6 #(
    .INIT(64'hFFFFFFFF000DFFFF)) 
    \FSM_onehot_state[4]_i_5 
       (.I0(\FSM_onehot_state[4]_i_6_n_0 ),
        .I1(\FSM_onehot_state[4]_i_7_n_0 ),
        .I2(\ir[14]_i_3_n_0 ),
        .I3(\FSM_onehot_state[4]_i_8_n_0 ),
        .I4(\ir[15]_i_7_n_0 ),
        .I5(\FSM_onehot_state[4]_i_9_n_0 ),
        .O(\pc_reg[4]_0 [13]));
  LUT6 #(
    .INIT(64'h747DCAF2FFFFFFFF)) 
    \FSM_onehot_state[4]_i_6 
       (.I0(Q[1]),
        .I1(\ir_reg[15] [1]),
        .I2(\ir_reg[15] [0]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(Q[4]),
        .O(\FSM_onehot_state[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8BAA8BAA8BAB8BAA)) 
    \FSM_onehot_state[4]_i_7 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(\ir_reg[12] ),
        .I3(Q[3]),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(\FSM_onehot_state[4]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h0200)) 
    \FSM_onehot_state[4]_i_8 
       (.I0(Q[5]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(\ir_reg[15] [1]),
        .O(\FSM_onehot_state[4]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h002200AAA82082AA)) 
    \FSM_onehot_state[4]_i_9 
       (.I0(\ir[14]_i_3_n_0 ),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(Q[2]),
        .I3(\ir_reg[15] [1]),
        .I4(\ir_reg[15] [0]),
        .I5(Q[1]),
        .O(\FSM_onehot_state[4]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    branch_target__0_carry__0_i_1
       (.I0(Q[6]),
        .I1(jump_target_carry__0[5]),
        .O(\pc_reg[6]_1 ));
  LUT3 #(
    .INIT(8'h9A)) 
    branch_target__0_carry__0_i_3
       (.I0(\pc_reg_n_0_[7] ),
        .I1(Q[6]),
        .I2(jump_target_carry__0[5]),
        .O(\pc_reg[7]_0 [1]));
  LUT4 #(
    .INIT(16'h8778)) 
    branch_target__0_carry__0_i_5
       (.I0(Q[4]),
        .I1(jump_target_carry__0[3]),
        .I2(Q[5]),
        .I3(jump_target_carry__0[4]),
        .O(\pc_reg[7]_0 [0]));
  LUT4 #(
    .INIT(16'h8778)) 
    branch_target__0_carry_i_4
       (.I0(Q[3]),
        .I1(jump_target_carry__0[2]),
        .I2(Q[4]),
        .I3(jump_target_carry__0[3]),
        .O(\pc_reg[3]_2 [2]));
  LUT4 #(
    .INIT(16'h8778)) 
    branch_target__0_carry_i_5
       (.I0(Q[2]),
        .I1(jump_target_carry__0[1]),
        .I2(Q[3]),
        .I3(jump_target_carry__0[2]),
        .O(\pc_reg[3]_2 [1]));
  LUT4 #(
    .INIT(16'hE11E)) 
    branch_target__0_carry_i_6
       (.I0(Q[1]),
        .I1(jump_target_carry__0[0]),
        .I2(Q[2]),
        .I3(jump_target_carry__0[1]),
        .O(\pc_reg[3]_2 [0]));
  LUT6 #(
    .INIT(64'h0100010001000101)) 
    \ir[0]_i_1 
       (.I0(Q[6]),
        .I1(Q[0]),
        .I2(\pc_reg_n_0_[7] ),
        .I3(\ir[0]_i_2_n_0 ),
        .I4(Q[5]),
        .I5(\ir[0]_i_3_n_0 ),
        .O(\pc_reg[4]_0 [0]));
  LUT6 #(
    .INIT(64'h0A208080800A0000)) 
    \ir[0]_i_2 
       (.I0(\ir[14]_i_3_n_0 ),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(\ir_reg[15] [0]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [1]),
        .I5(Q[2]),
        .O(\ir[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF8C7FB6AFFFAB6E)) 
    \ir[0]_i_3 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [1]),
        .I5(\ir_reg[15] [0]),
        .O(\ir[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h22220A2222AA0AAA)) 
    \ir[10]_i_1 
       (.I0(\ir[15]_i_7_n_0 ),
        .I1(\ir[12]_i_2_n_0 ),
        .I2(\ir[10]_i_2_n_0 ),
        .I3(Q[5]),
        .I4(Q[4]),
        .I5(\ir[10]_i_3_n_0 ),
        .O(\pc_reg[4]_0 [10]));
  LUT5 #(
    .INIT(32'h44877F7F)) 
    \ir[10]_i_2 
       (.I0(Q[2]),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(\ir_reg[15] [0]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [1]),
        .O(\ir[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h77FFFFFF92DB575F)) 
    \ir[10]_i_3 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(\ir_reg[15] [1]),
        .I3(Q[3]),
        .I4(Q[1]),
        .I5(\ir_reg[15] [0]),
        .O(\ir[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0A002A0A0AAA2A0A)) 
    \ir[11]_i_1 
       (.I0(\ir[15]_i_7_n_0 ),
        .I1(\ir[11]_i_2_n_0 ),
        .I2(\ir[12]_i_2_n_0 ),
        .I3(Q[4]),
        .I4(Q[5]),
        .I5(\ir[11]_i_3_n_0 ),
        .O(\pc_reg[4]_0 [11]));
  LUT5 #(
    .INIT(32'hFBFFF7D9)) 
    \ir[11]_i_2 
       (.I0(Q[3]),
        .I1(\ir_reg[15] [1]),
        .I2(\ir_reg[15] [0]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(\ir[11]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h97FEFDFF)) 
    \ir[11]_i_3 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir_reg[15] [1]),
        .O(\ir[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000FF005D005D00)) 
    \ir[12]_i_1 
       (.I0(\ir[12]_i_2_n_0 ),
        .I1(\ir[12]_i_3_n_0 ),
        .I2(\ir[12]_i_4_n_0 ),
        .I3(\ir[15]_i_7_n_0 ),
        .I4(\ir[12]_i_5_n_0 ),
        .I5(\ir[14]_i_3_n_0 ),
        .O(\pc_reg[4]_0 [12]));
  LUT6 #(
    .INIT(64'hFFF6FFFFFFFFFFFF)) 
    \ir[12]_i_2 
       (.I0(\ir_reg[15] [0]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(\ir[15]_i_5_n_0 ),
        .I5(\ir_reg[15] [1]),
        .O(\ir[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hD555F75D5F55D57D)) 
    \ir[12]_i_3 
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(\ir_reg[15] [0]),
        .I5(\ir_reg[15] [1]),
        .O(\ir[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAACFFEFFCF)) 
    \ir[12]_i_4 
       (.I0(Q[5]),
        .I1(\ir_reg[12] ),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(Q[4]),
        .O(\ir[12]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hB7FFDF7F)) 
    \ir[12]_i_5 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(\ir_reg[15] [1]),
        .I2(\ir_reg[15] [0]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(\ir[12]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF100F1000000F100)) 
    \ir[14]_i_1 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(\ir[14]_i_2_n_0 ),
        .I2(\ir[15]_i_6_n_0 ),
        .I3(\ir[15]_i_7_n_0 ),
        .I4(\ir[14]_i_3_n_0 ),
        .I5(\ir[14]_i_4_n_0 ),
        .O(\pc_reg[4]_0 [14]));
  LUT6 #(
    .INIT(64'h7F00DFCE659EDEEA)) 
    \ir[14]_i_2 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [1]),
        .I5(\ir_reg[15] [0]),
        .O(\ir[14]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \ir[14]_i_3 
       (.I0(Q[5]),
        .I1(Q[4]),
        .O(\ir[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00400000775DD5DD)) 
    \ir[14]_i_4 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(\ir_reg[15] [1]),
        .I2(Q[1]),
        .I3(Q[2]),
        .I4(\ir_reg[15] [0]),
        .I5(Q[3]),
        .O(\ir[14]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00FDFFFF)) 
    \ir[15]_i_2 
       (.I0(\ir[15]_i_3_n_0 ),
        .I1(\ir[15]_i_4_n_0 ),
        .I2(\ir[15]_i_5_n_0 ),
        .I3(\ir[15]_i_6_n_0 ),
        .I4(\ir[15]_i_7_n_0 ),
        .I5(\ir[15]_i_8_n_0 ),
        .O(\pc_reg[4]_0 [15]));
  LUT6 #(
    .INIT(64'hBBFEBBEFBAEFABFF)) 
    \ir[15]_i_3 
       (.I0(Q[4]),
        .I1(\ir_reg[15] [0]),
        .I2(\ir_reg[15] [1]),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(Q[3]),
        .O(\ir[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h020002888A000222)) 
    \ir[15]_i_4 
       (.I0(Q[4]),
        .I1(\ir_reg[15] [1]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [0]),
        .I5(Q[3]),
        .O(\ir[15]_i_4_n_0 ));
  LUT3 #(
    .INIT(8'h8A)) 
    \ir[15]_i_5 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[3]),
        .O(\ir[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hAAEAAAAAAAEAAAEA)) 
    \ir[15]_i_6 
       (.I0(\ir[14]_i_3_n_0 ),
        .I1(\ir_reg[15] [0]),
        .I2(\FSM_onehot_state[4]_i_8_n_0 ),
        .I3(Q[3]),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(\ir[15]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \ir[15]_i_7 
       (.I0(\pc_reg_n_0_[7] ),
        .I1(Q[0]),
        .I2(Q[6]),
        .O(\ir[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h840F9F0F00000000)) 
    \ir[15]_i_8 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(\ir_reg[15] [1]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir[15]_i_5_n_0 ),
        .I5(\ir[14]_i_3_n_0 ),
        .O(\ir[15]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hFF00BA000000BA00)) 
    \ir[1]_i_1 
       (.I0(\ir[1]_i_2_n_0 ),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(\ir[1]_i_3_n_0 ),
        .I3(\ir[15]_i_7_n_0 ),
        .I4(\ir[14]_i_3_n_0 ),
        .I5(\ir[1]_i_4_n_0 ),
        .O(\pc_reg[4]_0 [1]));
  LUT6 #(
    .INIT(64'h0000000000002800)) 
    \ir[1]_i_2 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(Q[1]),
        .I2(\ir_reg[15] [0]),
        .I3(\ir_reg[15] [1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\ir[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7D1E08E20818E1A5)) 
    \ir[1]_i_3 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(\ir_reg[15] [1]),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(\ir_reg[15] [0]),
        .O(\ir[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h4028EA2C)) 
    \ir[1]_i_4 
       (.I0(\ir_reg[15] [1]),
        .I1(\ir_reg[15] [0]),
        .I2(Q[2]),
        .I3(\ir[15]_i_5_n_0 ),
        .I4(Q[1]),
        .O(\ir[1]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000EEEF0000)) 
    \ir[2]_i_1 
       (.I0(\ir[15]_i_6_n_0 ),
        .I1(\ir[2]_i_2_n_0 ),
        .I2(\ir[15]_i_5_n_0 ),
        .I3(\ir[2]_i_3_n_0 ),
        .I4(\ir[15]_i_7_n_0 ),
        .I5(\ir[2]_i_4_n_0 ),
        .O(\pc_reg[4]_0 [2]));
  LUT6 #(
    .INIT(64'h4440444004004404)) 
    \ir[2]_i_2 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(\ir_reg[15] [0]),
        .I3(\ir_reg[15] [1]),
        .I4(Q[2]),
        .I5(Q[1]),
        .O(\ir[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF7DDFDFD7F4ECEFE)) 
    \ir[2]_i_3 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [0]),
        .I5(\ir_reg[15] [1]),
        .O(\ir[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h8AA282AAAA22A8AA)) 
    \ir[2]_i_4 
       (.I0(\ir[14]_i_3_n_0 ),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir_reg[15] [1]),
        .I5(\ir[15]_i_5_n_0 ),
        .O(\ir[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000101010001)) 
    \ir[3]_i_1 
       (.I0(Q[6]),
        .I1(Q[0]),
        .I2(\pc_reg_n_0_[7] ),
        .I3(\ir[3]_i_2_n_0 ),
        .I4(\ir[14]_i_3_n_0 ),
        .I5(\ir[3]_i_3_n_0 ),
        .O(\pc_reg[4]_0 [3]));
  LUT6 #(
    .INIT(64'h00000000FFFFF755)) 
    \ir[3]_i_2 
       (.I0(\ir[3]_i_4_n_0 ),
        .I1(Q[3]),
        .I2(Q[4]),
        .I3(Q[5]),
        .I4(\ir[3]_i_5_n_0 ),
        .I5(\ir[3]_i_6_n_0 ),
        .O(\ir[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hFFFB5BC7)) 
    \ir[3]_i_3 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(\ir_reg[15] [1]),
        .I2(\ir_reg[15] [0]),
        .I3(Q[1]),
        .I4(Q[2]),
        .O(\ir[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h4C0CDE04FFFFFFFF)) 
    \ir[3]_i_4 
       (.I0(\ir_reg[15] [1]),
        .I1(\ir_reg[15] [0]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[3]),
        .I5(Q[4]),
        .O(\ir[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h5541454555444550)) 
    \ir[3]_i_5 
       (.I0(Q[4]),
        .I1(Q[1]),
        .I2(\ir_reg[15] [0]),
        .I3(Q[2]),
        .I4(\ir_reg[15] [1]),
        .I5(Q[3]),
        .O(\ir[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0004000000000000)) 
    \ir[3]_i_6 
       (.I0(Q[1]),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(Q[2]),
        .I3(Q[3]),
        .I4(\ir_reg[15] [1]),
        .I5(\ir_reg[15] [0]),
        .O(\ir[3]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FF020000)) 
    \ir[4]_i_1 
       (.I0(\ir[4]_i_2_n_0 ),
        .I1(\ir[4]_i_3_n_0 ),
        .I2(\ir[15]_i_5_n_0 ),
        .I3(\ir[4]_i_4_n_0 ),
        .I4(\ir[15]_i_7_n_0 ),
        .I5(\ir[4]_i_5_n_0 ),
        .O(\pc_reg[4]_0 [4]));
  LUT6 #(
    .INIT(64'hFFFFFFFF08500003)) 
    \ir[4]_i_2 
       (.I0(Q[1]),
        .I1(Q[2]),
        .I2(\ir_reg[15] [0]),
        .I3(\ir_reg[15] [1]),
        .I4(Q[3]),
        .I5(Q[4]),
        .O(\ir[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAA2A0AA8A8AA0A)) 
    \ir[4]_i_3 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[1]),
        .I3(Q[3]),
        .I4(\ir_reg[15] [0]),
        .I5(\ir_reg[15] [1]),
        .O(\ir[4]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h0200FF00)) 
    \ir[4]_i_4 
       (.I0(\ir_reg[15] [1]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(Q[5]),
        .I4(Q[4]),
        .O(\ir[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA208AAAAAA)) 
    \ir[4]_i_5 
       (.I0(\ir[14]_i_3_n_0 ),
        .I1(\ir_reg[15] [0]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [1]),
        .I5(\ir[15]_i_5_n_0 ),
        .O(\ir[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFF005D0000005D00)) 
    \ir[5]_i_1 
       (.I0(\ir[5]_i_2_n_0 ),
        .I1(\ir[5]_i_3_n_0 ),
        .I2(\ir[5]_i_4_n_0 ),
        .I3(\ir[15]_i_7_n_0 ),
        .I4(\ir[14]_i_3_n_0 ),
        .I5(\ir[5]_i_5_n_0 ),
        .O(\pc_reg[4]_0 [5]));
  LUT5 #(
    .INIT(32'hFFF7FFFF)) 
    \ir[5]_i_2 
       (.I0(\ir_reg[15] [0]),
        .I1(\ir_reg[15] [1]),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[5]),
        .O(\ir[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h33F33B3333333B33)) 
    \ir[5]_i_3 
       (.I0(Q[1]),
        .I1(Q[4]),
        .I2(\ir_reg[15] [0]),
        .I3(\ir_reg[15] [1]),
        .I4(Q[3]),
        .I5(Q[2]),
        .O(\ir[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAFFFEF3FE)) 
    \ir[5]_i_4 
       (.I0(Q[5]),
        .I1(\ir_reg[15] [1]),
        .I2(\ir_reg[15] [0]),
        .I3(Q[3]),
        .I4(\pc[7]_i_10_n_0 ),
        .I5(Q[4]),
        .O(\ir[5]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h40800000)) 
    \ir[5]_i_5 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(\ir_reg[15] [1]),
        .I2(\ir_reg[15] [0]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(\ir[5]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0000000300020002)) 
    \ir[6]_i_1 
       (.I0(\ir[6]_i_2_n_0 ),
        .I1(\pc_reg_n_0_[7] ),
        .I2(Q[0]),
        .I3(Q[6]),
        .I4(\ir[6]_i_3_n_0 ),
        .I5(\ir[14]_i_3_n_0 ),
        .O(\pc_reg[4]_0 [6]));
  LUT6 #(
    .INIT(64'hF000000044444444)) 
    \ir[6]_i_2 
       (.I0(\ir[6]_i_4_n_0 ),
        .I1(\ir[6]_i_5_n_0 ),
        .I2(\ir[6]_i_6_n_0 ),
        .I3(\ir_reg[15] [1]),
        .I4(\ir[6]_i_7_n_0 ),
        .I5(\ir[15]_i_5_n_0 ),
        .O(\ir[6]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hB747B7B3)) 
    \ir[6]_i_3 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(\ir_reg[15] [0]),
        .I2(\ir_reg[15] [1]),
        .I3(Q[2]),
        .I4(Q[1]),
        .O(\ir[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0802808A808AA2AA)) 
    \ir[6]_i_4 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir_reg[15] [1]),
        .I5(Q[1]),
        .O(\ir[6]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEEC0CF1D)) 
    \ir[6]_i_5 
       (.I0(Q[1]),
        .I1(\ir_reg[15] [1]),
        .I2(Q[2]),
        .I3(\ir_reg[15] [0]),
        .I4(Q[3]),
        .I5(Q[4]),
        .O(\ir[6]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \ir[6]_i_6 
       (.I0(Q[2]),
        .I1(Q[3]),
        .O(\ir[6]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \ir[6]_i_7 
       (.I0(Q[1]),
        .I1(\ir_reg[15] [0]),
        .O(\ir[6]_i_7_n_0 ));
  LUT5 #(
    .INIT(32'h0000AB00)) 
    \ir[7]_i_1 
       (.I0(\ir[7]_i_2_n_0 ),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(\ir[7]_i_3_n_0 ),
        .I3(\ir[15]_i_7_n_0 ),
        .I4(\ir[7]_i_4_n_0 ),
        .O(\pc_reg[4]_0 [7]));
  LUT6 #(
    .INIT(64'h3030307030303030)) 
    \ir[7]_i_2 
       (.I0(\ir_reg[15] [0]),
        .I1(Q[4]),
        .I2(Q[5]),
        .I3(Q[2]),
        .I4(Q[3]),
        .I5(\ir_reg[15] [1]),
        .O(\ir[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h7FF7A1EE7F37A9EF)) 
    \ir[7]_i_3 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[2]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir_reg[15] [1]),
        .I5(Q[1]),
        .O(\ir[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hF4F336FF00000000)) 
    \ir[7]_i_4 
       (.I0(Q[1]),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(Q[2]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir_reg[15] [1]),
        .I5(\ir[14]_i_3_n_0 ),
        .O(\ir[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h22A222022AAA2A0A)) 
    \ir[8]_i_1 
       (.I0(\ir[15]_i_7_n_0 ),
        .I1(\ir[12]_i_2_n_0 ),
        .I2(Q[5]),
        .I3(Q[4]),
        .I4(\ir[8]_i_2_n_0 ),
        .I5(\ir[8]_i_3_n_0 ),
        .O(\pc_reg[4]_0 [8]));
  LUT5 #(
    .INIT(32'h83808000)) 
    \ir[8]_i_2 
       (.I0(\ir_reg[15] [1]),
        .I1(Q[1]),
        .I2(Q[2]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir[15]_i_5_n_0 ),
        .O(\ir[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFF2F4D6F177F77F)) 
    \ir[8]_i_3 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(\ir_reg[15] [0]),
        .I3(\ir_reg[15] [1]),
        .I4(Q[1]),
        .I5(Q[3]),
        .O(\ir[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFF00570000005700)) 
    \ir[9]_i_1 
       (.I0(\ir[9]_i_2_n_0 ),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(\ir[9]_i_3_n_0 ),
        .I3(\ir[15]_i_7_n_0 ),
        .I4(\ir[14]_i_3_n_0 ),
        .I5(\ir[9]_i_4_n_0 ),
        .O(\pc_reg[4]_0 [9]));
  LUT6 #(
    .INIT(64'hFFF7FFF7FFFFFFF7)) 
    \ir[9]_i_2 
       (.I0(\ir_reg[15] [1]),
        .I1(\ir[15]_i_5_n_0 ),
        .I2(Q[3]),
        .I3(Q[2]),
        .I4(Q[1]),
        .I5(\ir_reg[15] [0]),
        .O(\ir[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hDF8DFFBAFF572D5F)) 
    \ir[9]_i_3 
       (.I0(Q[4]),
        .I1(Q[2]),
        .I2(Q[3]),
        .I3(\ir_reg[15] [0]),
        .I4(\ir_reg[15] [1]),
        .I5(Q[1]),
        .O(\ir[9]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hEBBAAAAA00808000)) 
    \ir[9]_i_4 
       (.I0(\ir[15]_i_5_n_0 ),
        .I1(\ir_reg[15] [0]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(\ir_reg[15] [1]),
        .I5(Q[3]),
        .O(\ir[9]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    jump_target_carry__0_i_1
       (.I0(Q[5]),
        .I1(jump_target_carry__0[8]),
        .O(\pc_reg[5]_0 [1]));
  LUT2 #(
    .INIT(4'h8)) 
    jump_target_carry__0_i_2
       (.I0(Q[4]),
        .I1(jump_target_carry__0[7]),
        .O(\pc_reg[5]_0 [0]));
  LUT4 #(
    .INIT(16'h8778)) 
    jump_target_carry__0_i_3
       (.I0(Q[6]),
        .I1(jump_target_carry__0[9]),
        .I2(\pc_reg_n_0_[7] ),
        .I3(jump_target_carry__0[10]),
        .O(\pc_reg[6]_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    jump_target_carry_i_1
       (.I0(Q[3]),
        .I1(jump_target_carry__0[6]),
        .O(\pc_reg[3]_0 [2]));
  LUT2 #(
    .INIT(4'h8)) 
    jump_target_carry_i_2
       (.I0(Q[2]),
        .I1(jump_target_carry__0[5]),
        .O(\pc_reg[3]_0 [1]));
  LUT2 #(
    .INIT(4'hE)) 
    jump_target_carry_i_3
       (.I0(Q[1]),
        .I1(jump_target_carry__0[4]),
        .O(\pc_reg[3]_0 [0]));
  LUT2 #(
    .INIT(4'h9)) 
    jump_target_carry_i_7
       (.I0(Q[1]),
        .I1(jump_target_carry__0[4]),
        .O(\pc_reg[1]_0 ));
  LUT6 #(
    .INIT(64'hFF33F0AA0033F0AA)) 
    \pc[2]_i_1 
       (.I0(\pc[2]_i_2_n_0 ),
        .I1(\pc_reg[2]_0 ),
        .I2(p_3_in[0]),
        .I3(\pc_reg[7]_1 ),
        .I4(\pc_reg[7]_2 ),
        .I5(p_1_in[0]),
        .O(next_pc[2]));
  LUT2 #(
    .INIT(4'h6)) 
    \pc[2]_i_2 
       (.I0(Q[1]),
        .I1(Q[2]),
        .O(\pc[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h95)) 
    \pc[3]_i_2 
       (.I0(Q[3]),
        .I1(Q[2]),
        .I2(Q[1]),
        .O(\pc_reg[3]_1 ));
  LUT4 #(
    .INIT(16'h9555)) 
    \pc[4]_i_2 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[1]),
        .I3(Q[2]),
        .O(\pc_reg[4]_1 ));
  LUT6 #(
    .INIT(64'hF3A0F3AF03A003AF)) 
    \pc[5]_i_1 
       (.I0(p_3_in[1]),
        .I1(\pc_reg[5]_1 ),
        .I2(\pc_reg[7]_1 ),
        .I3(\pc_reg[7]_2 ),
        .I4(\pc[5]_i_2_n_0 ),
        .I5(p_1_in[1]),
        .O(next_pc[5]));
  LUT5 #(
    .INIT(32'h95555555)) 
    \pc[5]_i_2 
       (.I0(Q[5]),
        .I1(Q[4]),
        .I2(Q[2]),
        .I3(Q[1]),
        .I4(Q[3]),
        .O(\pc[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hF3A0F3AF03A003AF)) 
    \pc[6]_i_1 
       (.I0(p_3_in[2]),
        .I1(\pc_reg[6]_2 ),
        .I2(\pc_reg[7]_1 ),
        .I3(\pc_reg[7]_2 ),
        .I4(\pc[6]_i_2_n_0 ),
        .I5(p_1_in[2]),
        .O(next_pc[6]));
  LUT6 #(
    .INIT(64'h9555555555555555)) 
    \pc[6]_i_2 
       (.I0(Q[6]),
        .I1(Q[5]),
        .I2(Q[3]),
        .I3(Q[1]),
        .I4(Q[2]),
        .I5(Q[4]),
        .O(\pc[6]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \pc[7]_i_10 
       (.I0(Q[1]),
        .I1(Q[2]),
        .O(\pc[7]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hC5F0C5FFC500C50F)) 
    \pc[7]_i_2 
       (.I0(\pc_reg[7]_3 ),
        .I1(p_1_in[3]),
        .I2(\pc_reg[7]_1 ),
        .I3(\pc_reg[7]_2 ),
        .I4(\pc[7]_i_6_n_0 ),
        .I5(p_3_in[3]),
        .O(next_pc[7]));
  LUT6 #(
    .INIT(64'h5955555555555555)) 
    \pc[7]_i_6 
       (.I0(\pc_reg_n_0_[7] ),
        .I1(Q[4]),
        .I2(\pc[7]_i_10_n_0 ),
        .I3(Q[3]),
        .I4(Q[5]),
        .I5(Q[6]),
        .O(\pc[7]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[0] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(D[0]),
        .Q(Q[0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[1] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(D[1]),
        .Q(Q[1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[2] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(next_pc[2]),
        .Q(Q[2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[3] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(D[2]),
        .Q(Q[3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[4] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(D[3]),
        .Q(Q[4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[5] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(next_pc[5]),
        .Q(Q[5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[6] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(next_pc[6]),
        .Q(Q[6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \pc_reg[7] 
       (.C(CLK),
        .CE(\pc_reg[7]_4 ),
        .D(next_pc[7]),
        .Q(\pc_reg_n_0_[7] ),
        .R(cpu_reset));
endmodule

module register_file
   (\ir_reg[8] ,
    \ir_reg[11] ,
    \ir_reg[11]_0 ,
    \ir_reg[11]_1 ,
    \ir_reg[11]_2 ,
    \ir_reg[11]_3 ,
    \ir_reg[11]_4 ,
    \ir_reg[11]_5 ,
    \ir_reg[11]_6 ,
    \registers_reg[3][0]_0 ,
    \registers_reg[7][0]_0 ,
    \a_reg[15] ,
    cpu_reset,
    E,
    D,
    CLK,
    \registers_reg[1][15]_0 ,
    \registers_reg[2][15]_0 ,
    \registers_reg[3][0]_1 ,
    \registers_reg[4][15]_0 ,
    \registers_reg[5][15]_0 ,
    \registers_reg[6][0]_0 ,
    \registers_reg[7][15]_0 );
  output [15:0]\ir_reg[8] ;
  output [15:0]\ir_reg[11] ;
  output \ir_reg[11]_0 ;
  output \ir_reg[11]_1 ;
  output \ir_reg[11]_2 ;
  output \ir_reg[11]_3 ;
  output \ir_reg[11]_4 ;
  output \ir_reg[11]_5 ;
  output \ir_reg[11]_6 ;
  output \registers_reg[3][0]_0 ;
  output \registers_reg[7][0]_0 ;
  input [5:0]\a_reg[15] ;
  input cpu_reset;
  input [0:0]E;
  input [15:0]D;
  input CLK;
  input [0:0]\registers_reg[1][15]_0 ;
  input [0:0]\registers_reg[2][15]_0 ;
  input [0:0]\registers_reg[3][0]_1 ;
  input [0:0]\registers_reg[4][15]_0 ;
  input [0:0]\registers_reg[5][15]_0 ;
  input [0:0]\registers_reg[6][0]_0 ;
  input [0:0]\registers_reg[7][15]_0 ;

  wire CLK;
  wire [15:0]D;
  wire [0:0]E;
  wire \a[10]_i_2_n_0 ;
  wire \a[10]_i_3_n_0 ;
  wire \a[11]_i_2_n_0 ;
  wire \a[11]_i_3_n_0 ;
  wire \a[12]_i_2_n_0 ;
  wire \a[12]_i_3_n_0 ;
  wire \a[13]_i_2_n_0 ;
  wire \a[13]_i_3_n_0 ;
  wire \a[14]_i_2_n_0 ;
  wire \a[14]_i_3_n_0 ;
  wire \a[15]_i_2_n_0 ;
  wire \a[15]_i_3_n_0 ;
  wire \a[1]_i_3_n_0 ;
  wire \a[1]_i_4_n_0 ;
  wire \a[2]_i_3_n_0 ;
  wire \a[2]_i_4_n_0 ;
  wire \a[3]_i_3_n_0 ;
  wire \a[3]_i_4_n_0 ;
  wire \a[4]_i_3_n_0 ;
  wire \a[4]_i_4_n_0 ;
  wire \a[5]_i_3_n_0 ;
  wire \a[5]_i_4_n_0 ;
  wire \a[6]_i_3_n_0 ;
  wire \a[6]_i_4_n_0 ;
  wire \a[7]_i_3_n_0 ;
  wire \a[7]_i_4_n_0 ;
  wire \a[8]_i_2_n_0 ;
  wire \a[8]_i_3_n_0 ;
  wire \a[9]_i_2_n_0 ;
  wire \a[9]_i_3_n_0 ;
  wire [5:0]\a_reg[15] ;
  wire \b[0]_i_2_n_0 ;
  wire \b[0]_i_3_n_0 ;
  wire \b[10]_i_2_n_0 ;
  wire \b[10]_i_3_n_0 ;
  wire \b[11]_i_2_n_0 ;
  wire \b[11]_i_3_n_0 ;
  wire \b[12]_i_2_n_0 ;
  wire \b[12]_i_3_n_0 ;
  wire \b[13]_i_2_n_0 ;
  wire \b[13]_i_3_n_0 ;
  wire \b[14]_i_2_n_0 ;
  wire \b[14]_i_3_n_0 ;
  wire \b[15]_i_7_n_0 ;
  wire \b[15]_i_8_n_0 ;
  wire \b[1]_i_2_n_0 ;
  wire \b[1]_i_3_n_0 ;
  wire \b[2]_i_2_n_0 ;
  wire \b[2]_i_3_n_0 ;
  wire \b[3]_i_2_n_0 ;
  wire \b[3]_i_3_n_0 ;
  wire \b[4]_i_2_n_0 ;
  wire \b[4]_i_3_n_0 ;
  wire \b[5]_i_2_n_0 ;
  wire \b[5]_i_3_n_0 ;
  wire \b[6]_i_2_n_0 ;
  wire \b[6]_i_3_n_0 ;
  wire \b[7]_i_2_n_0 ;
  wire \b[7]_i_3_n_0 ;
  wire \b[8]_i_2_n_0 ;
  wire \b[8]_i_3_n_0 ;
  wire \b[9]_i_2_n_0 ;
  wire \b[9]_i_3_n_0 ;
  wire cpu_reset;
  wire [15:0]\ir_reg[11] ;
  wire \ir_reg[11]_0 ;
  wire \ir_reg[11]_1 ;
  wire \ir_reg[11]_2 ;
  wire \ir_reg[11]_3 ;
  wire \ir_reg[11]_4 ;
  wire \ir_reg[11]_5 ;
  wire \ir_reg[11]_6 ;
  wire [15:0]\ir_reg[8] ;
  wire [15:0]\registers_reg[0]_5 ;
  wire [0:0]\registers_reg[1][15]_0 ;
  wire [15:0]\registers_reg[1]_6 ;
  wire [0:0]\registers_reg[2][15]_0 ;
  wire [15:0]\registers_reg[2]_7 ;
  wire \registers_reg[3][0]_0 ;
  wire [0:0]\registers_reg[3][0]_1 ;
  wire [15:0]\registers_reg[3]_8 ;
  wire [0:0]\registers_reg[4][15]_0 ;
  wire [15:0]\registers_reg[4]_9 ;
  wire [0:0]\registers_reg[5][15]_0 ;
  wire [15:0]\registers_reg[5]_10 ;
  wire [0:0]\registers_reg[6][0]_0 ;
  wire [15:0]\registers_reg[6]_11 ;
  wire \registers_reg[7][0]_0 ;
  wire [0:0]\registers_reg[7][15]_0 ;
  wire [15:0]\registers_reg[7]_12 ;

  LUT3 #(
    .INIT(8'h1D)) 
    \a[0]_i_1 
       (.I0(\registers_reg[3][0]_0 ),
        .I1(\a_reg[15] [5]),
        .I2(\registers_reg[7][0]_0 ),
        .O(\ir_reg[11] [0]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[0]_i_2 
       (.I0(\registers_reg[3]_8 [0]),
        .I1(\registers_reg[2]_7 [0]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [0]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [0]),
        .O(\registers_reg[3][0]_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[0]_i_3 
       (.I0(\registers_reg[7]_12 [0]),
        .I1(\registers_reg[6]_11 [0]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [0]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [0]),
        .O(\registers_reg[7][0]_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[10]_i_2 
       (.I0(\registers_reg[3]_8 [10]),
        .I1(\registers_reg[2]_7 [10]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [10]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [10]),
        .O(\a[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[10]_i_3 
       (.I0(\registers_reg[7]_12 [10]),
        .I1(\registers_reg[6]_11 [10]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [10]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [10]),
        .O(\a[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[11]_i_2 
       (.I0(\registers_reg[3]_8 [11]),
        .I1(\registers_reg[2]_7 [11]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [11]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [11]),
        .O(\a[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[11]_i_3 
       (.I0(\registers_reg[7]_12 [11]),
        .I1(\registers_reg[6]_11 [11]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [11]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [11]),
        .O(\a[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[12]_i_2 
       (.I0(\registers_reg[3]_8 [12]),
        .I1(\registers_reg[2]_7 [12]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [12]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [12]),
        .O(\a[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[12]_i_3 
       (.I0(\registers_reg[7]_12 [12]),
        .I1(\registers_reg[6]_11 [12]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [12]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [12]),
        .O(\a[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[13]_i_2 
       (.I0(\registers_reg[3]_8 [13]),
        .I1(\registers_reg[2]_7 [13]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [13]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [13]),
        .O(\a[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[13]_i_3 
       (.I0(\registers_reg[7]_12 [13]),
        .I1(\registers_reg[6]_11 [13]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [13]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [13]),
        .O(\a[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[14]_i_2 
       (.I0(\registers_reg[3]_8 [14]),
        .I1(\registers_reg[2]_7 [14]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [14]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [14]),
        .O(\a[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[14]_i_3 
       (.I0(\registers_reg[7]_12 [14]),
        .I1(\registers_reg[6]_11 [14]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [14]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [14]),
        .O(\a[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[15]_i_2 
       (.I0(\registers_reg[3]_8 [15]),
        .I1(\registers_reg[2]_7 [15]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [15]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [15]),
        .O(\a[15]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[15]_i_3 
       (.I0(\registers_reg[7]_12 [15]),
        .I1(\registers_reg[6]_11 [15]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [15]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [15]),
        .O(\a[15]_i_3_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \a[1]_i_1 
       (.I0(\ir_reg[11]_6 ),
        .O(\ir_reg[11] [1]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[1]_i_3 
       (.I0(\registers_reg[3]_8 [1]),
        .I1(\registers_reg[2]_7 [1]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [1]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [1]),
        .O(\a[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[1]_i_4 
       (.I0(\registers_reg[7]_12 [1]),
        .I1(\registers_reg[6]_11 [1]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [1]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [1]),
        .O(\a[1]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \a[2]_i_1 
       (.I0(\ir_reg[11]_5 ),
        .O(\ir_reg[11] [2]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[2]_i_3 
       (.I0(\registers_reg[3]_8 [2]),
        .I1(\registers_reg[2]_7 [2]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [2]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [2]),
        .O(\a[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[2]_i_4 
       (.I0(\registers_reg[7]_12 [2]),
        .I1(\registers_reg[6]_11 [2]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [2]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [2]),
        .O(\a[2]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \a[3]_i_1 
       (.I0(\ir_reg[11]_4 ),
        .O(\ir_reg[11] [3]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[3]_i_3 
       (.I0(\registers_reg[3]_8 [3]),
        .I1(\registers_reg[2]_7 [3]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [3]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [3]),
        .O(\a[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[3]_i_4 
       (.I0(\registers_reg[7]_12 [3]),
        .I1(\registers_reg[6]_11 [3]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [3]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [3]),
        .O(\a[3]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \a[4]_i_1 
       (.I0(\ir_reg[11]_3 ),
        .O(\ir_reg[11] [4]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[4]_i_3 
       (.I0(\registers_reg[3]_8 [4]),
        .I1(\registers_reg[2]_7 [4]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [4]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [4]),
        .O(\a[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[4]_i_4 
       (.I0(\registers_reg[7]_12 [4]),
        .I1(\registers_reg[6]_11 [4]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [4]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [4]),
        .O(\a[4]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \a[5]_i_1 
       (.I0(\ir_reg[11]_2 ),
        .O(\ir_reg[11] [5]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[5]_i_3 
       (.I0(\registers_reg[3]_8 [5]),
        .I1(\registers_reg[2]_7 [5]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [5]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [5]),
        .O(\a[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[5]_i_4 
       (.I0(\registers_reg[7]_12 [5]),
        .I1(\registers_reg[6]_11 [5]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [5]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [5]),
        .O(\a[5]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \a[6]_i_1 
       (.I0(\ir_reg[11]_1 ),
        .O(\ir_reg[11] [6]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[6]_i_3 
       (.I0(\registers_reg[3]_8 [6]),
        .I1(\registers_reg[2]_7 [6]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [6]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [6]),
        .O(\a[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[6]_i_4 
       (.I0(\registers_reg[7]_12 [6]),
        .I1(\registers_reg[6]_11 [6]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [6]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [6]),
        .O(\a[6]_i_4_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \a[7]_i_1 
       (.I0(\ir_reg[11]_0 ),
        .O(\ir_reg[11] [7]));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[7]_i_3 
       (.I0(\registers_reg[3]_8 [7]),
        .I1(\registers_reg[2]_7 [7]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [7]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [7]),
        .O(\a[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h505F3030505F3F3F)) 
    \a[7]_i_4 
       (.I0(\registers_reg[7]_12 [7]),
        .I1(\registers_reg[6]_11 [7]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [7]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [7]),
        .O(\a[7]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[8]_i_2 
       (.I0(\registers_reg[3]_8 [8]),
        .I1(\registers_reg[2]_7 [8]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [8]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [8]),
        .O(\a[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[8]_i_3 
       (.I0(\registers_reg[7]_12 [8]),
        .I1(\registers_reg[6]_11 [8]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [8]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [8]),
        .O(\a[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[9]_i_2 
       (.I0(\registers_reg[3]_8 [9]),
        .I1(\registers_reg[2]_7 [9]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[1]_6 [9]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[0]_5 [9]),
        .O(\a[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \a[9]_i_3 
       (.I0(\registers_reg[7]_12 [9]),
        .I1(\registers_reg[6]_11 [9]),
        .I2(\a_reg[15] [4]),
        .I3(\registers_reg[5]_10 [9]),
        .I4(\a_reg[15] [3]),
        .I5(\registers_reg[4]_9 [9]),
        .O(\a[9]_i_3_n_0 ));
  MUXF7 \a_reg[10]_i_1 
       (.I0(\a[10]_i_2_n_0 ),
        .I1(\a[10]_i_3_n_0 ),
        .O(\ir_reg[11] [10]),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[11]_i_1 
       (.I0(\a[11]_i_2_n_0 ),
        .I1(\a[11]_i_3_n_0 ),
        .O(\ir_reg[11] [11]),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[12]_i_1 
       (.I0(\a[12]_i_2_n_0 ),
        .I1(\a[12]_i_3_n_0 ),
        .O(\ir_reg[11] [12]),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[13]_i_1 
       (.I0(\a[13]_i_2_n_0 ),
        .I1(\a[13]_i_3_n_0 ),
        .O(\ir_reg[11] [13]),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[14]_i_1 
       (.I0(\a[14]_i_2_n_0 ),
        .I1(\a[14]_i_3_n_0 ),
        .O(\ir_reg[11] [14]),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[15]_i_1 
       (.I0(\a[15]_i_2_n_0 ),
        .I1(\a[15]_i_3_n_0 ),
        .O(\ir_reg[11] [15]),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[1]_i_2 
       (.I0(\a[1]_i_3_n_0 ),
        .I1(\a[1]_i_4_n_0 ),
        .O(\ir_reg[11]_6 ),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[2]_i_2 
       (.I0(\a[2]_i_3_n_0 ),
        .I1(\a[2]_i_4_n_0 ),
        .O(\ir_reg[11]_5 ),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[3]_i_2 
       (.I0(\a[3]_i_3_n_0 ),
        .I1(\a[3]_i_4_n_0 ),
        .O(\ir_reg[11]_4 ),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[4]_i_2 
       (.I0(\a[4]_i_3_n_0 ),
        .I1(\a[4]_i_4_n_0 ),
        .O(\ir_reg[11]_3 ),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[5]_i_2 
       (.I0(\a[5]_i_3_n_0 ),
        .I1(\a[5]_i_4_n_0 ),
        .O(\ir_reg[11]_2 ),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[6]_i_2 
       (.I0(\a[6]_i_3_n_0 ),
        .I1(\a[6]_i_4_n_0 ),
        .O(\ir_reg[11]_1 ),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[7]_i_2 
       (.I0(\a[7]_i_3_n_0 ),
        .I1(\a[7]_i_4_n_0 ),
        .O(\ir_reg[11]_0 ),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[8]_i_1 
       (.I0(\a[8]_i_2_n_0 ),
        .I1(\a[8]_i_3_n_0 ),
        .O(\ir_reg[11] [8]),
        .S(\a_reg[15] [5]));
  MUXF7 \a_reg[9]_i_1 
       (.I0(\a[9]_i_2_n_0 ),
        .I1(\a[9]_i_3_n_0 ),
        .O(\ir_reg[11] [9]),
        .S(\a_reg[15] [5]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[0]_i_2 
       (.I0(\registers_reg[3]_8 [0]),
        .I1(\registers_reg[2]_7 [0]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [0]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [0]),
        .O(\b[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[0]_i_3 
       (.I0(\registers_reg[7]_12 [0]),
        .I1(\registers_reg[6]_11 [0]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [0]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [0]),
        .O(\b[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[10]_i_2 
       (.I0(\registers_reg[3]_8 [10]),
        .I1(\registers_reg[2]_7 [10]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [10]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [10]),
        .O(\b[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[10]_i_3 
       (.I0(\registers_reg[7]_12 [10]),
        .I1(\registers_reg[6]_11 [10]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [10]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [10]),
        .O(\b[10]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[11]_i_2 
       (.I0(\registers_reg[3]_8 [11]),
        .I1(\registers_reg[2]_7 [11]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [11]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [11]),
        .O(\b[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[11]_i_3 
       (.I0(\registers_reg[7]_12 [11]),
        .I1(\registers_reg[6]_11 [11]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [11]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [11]),
        .O(\b[11]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[12]_i_2 
       (.I0(\registers_reg[3]_8 [12]),
        .I1(\registers_reg[2]_7 [12]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [12]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [12]),
        .O(\b[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[12]_i_3 
       (.I0(\registers_reg[7]_12 [12]),
        .I1(\registers_reg[6]_11 [12]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [12]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [12]),
        .O(\b[12]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[13]_i_2 
       (.I0(\registers_reg[3]_8 [13]),
        .I1(\registers_reg[2]_7 [13]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [13]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [13]),
        .O(\b[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[13]_i_3 
       (.I0(\registers_reg[7]_12 [13]),
        .I1(\registers_reg[6]_11 [13]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [13]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [13]),
        .O(\b[13]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[14]_i_2 
       (.I0(\registers_reg[3]_8 [14]),
        .I1(\registers_reg[2]_7 [14]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [14]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [14]),
        .O(\b[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[14]_i_3 
       (.I0(\registers_reg[7]_12 [14]),
        .I1(\registers_reg[6]_11 [14]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [14]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [14]),
        .O(\b[14]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[15]_i_7 
       (.I0(\registers_reg[3]_8 [15]),
        .I1(\registers_reg[2]_7 [15]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [15]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [15]),
        .O(\b[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[15]_i_8 
       (.I0(\registers_reg[7]_12 [15]),
        .I1(\registers_reg[6]_11 [15]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [15]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [15]),
        .O(\b[15]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[1]_i_2 
       (.I0(\registers_reg[3]_8 [1]),
        .I1(\registers_reg[2]_7 [1]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [1]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [1]),
        .O(\b[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[1]_i_3 
       (.I0(\registers_reg[7]_12 [1]),
        .I1(\registers_reg[6]_11 [1]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [1]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [1]),
        .O(\b[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[2]_i_2 
       (.I0(\registers_reg[3]_8 [2]),
        .I1(\registers_reg[2]_7 [2]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [2]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [2]),
        .O(\b[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[2]_i_3 
       (.I0(\registers_reg[7]_12 [2]),
        .I1(\registers_reg[6]_11 [2]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [2]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [2]),
        .O(\b[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[3]_i_2 
       (.I0(\registers_reg[3]_8 [3]),
        .I1(\registers_reg[2]_7 [3]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [3]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [3]),
        .O(\b[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[3]_i_3 
       (.I0(\registers_reg[7]_12 [3]),
        .I1(\registers_reg[6]_11 [3]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [3]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [3]),
        .O(\b[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[4]_i_2 
       (.I0(\registers_reg[3]_8 [4]),
        .I1(\registers_reg[2]_7 [4]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [4]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [4]),
        .O(\b[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[4]_i_3 
       (.I0(\registers_reg[7]_12 [4]),
        .I1(\registers_reg[6]_11 [4]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [4]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [4]),
        .O(\b[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[5]_i_2 
       (.I0(\registers_reg[3]_8 [5]),
        .I1(\registers_reg[2]_7 [5]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [5]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [5]),
        .O(\b[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[5]_i_3 
       (.I0(\registers_reg[7]_12 [5]),
        .I1(\registers_reg[6]_11 [5]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [5]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [5]),
        .O(\b[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[6]_i_2 
       (.I0(\registers_reg[3]_8 [6]),
        .I1(\registers_reg[2]_7 [6]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [6]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [6]),
        .O(\b[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[6]_i_3 
       (.I0(\registers_reg[7]_12 [6]),
        .I1(\registers_reg[6]_11 [6]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [6]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [6]),
        .O(\b[6]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[7]_i_2 
       (.I0(\registers_reg[3]_8 [7]),
        .I1(\registers_reg[2]_7 [7]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [7]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [7]),
        .O(\b[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[7]_i_3 
       (.I0(\registers_reg[7]_12 [7]),
        .I1(\registers_reg[6]_11 [7]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [7]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [7]),
        .O(\b[7]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[8]_i_2 
       (.I0(\registers_reg[3]_8 [8]),
        .I1(\registers_reg[2]_7 [8]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [8]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [8]),
        .O(\b[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[8]_i_3 
       (.I0(\registers_reg[7]_12 [8]),
        .I1(\registers_reg[6]_11 [8]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [8]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [8]),
        .O(\b[8]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[9]_i_2 
       (.I0(\registers_reg[3]_8 [9]),
        .I1(\registers_reg[2]_7 [9]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[1]_6 [9]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[0]_5 [9]),
        .O(\b[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \b[9]_i_3 
       (.I0(\registers_reg[7]_12 [9]),
        .I1(\registers_reg[6]_11 [9]),
        .I2(\a_reg[15] [1]),
        .I3(\registers_reg[5]_10 [9]),
        .I4(\a_reg[15] [0]),
        .I5(\registers_reg[4]_9 [9]),
        .O(\b[9]_i_3_n_0 ));
  MUXF7 \b_reg[0]_i_1 
       (.I0(\b[0]_i_2_n_0 ),
        .I1(\b[0]_i_3_n_0 ),
        .O(\ir_reg[8] [0]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[10]_i_1 
       (.I0(\b[10]_i_2_n_0 ),
        .I1(\b[10]_i_3_n_0 ),
        .O(\ir_reg[8] [10]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[11]_i_1 
       (.I0(\b[11]_i_2_n_0 ),
        .I1(\b[11]_i_3_n_0 ),
        .O(\ir_reg[8] [11]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[12]_i_1 
       (.I0(\b[12]_i_2_n_0 ),
        .I1(\b[12]_i_3_n_0 ),
        .O(\ir_reg[8] [12]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[13]_i_1 
       (.I0(\b[13]_i_2_n_0 ),
        .I1(\b[13]_i_3_n_0 ),
        .O(\ir_reg[8] [13]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[14]_i_1 
       (.I0(\b[14]_i_2_n_0 ),
        .I1(\b[14]_i_3_n_0 ),
        .O(\ir_reg[8] [14]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[15]_i_2 
       (.I0(\b[15]_i_7_n_0 ),
        .I1(\b[15]_i_8_n_0 ),
        .O(\ir_reg[8] [15]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[1]_i_1 
       (.I0(\b[1]_i_2_n_0 ),
        .I1(\b[1]_i_3_n_0 ),
        .O(\ir_reg[8] [1]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[2]_i_1 
       (.I0(\b[2]_i_2_n_0 ),
        .I1(\b[2]_i_3_n_0 ),
        .O(\ir_reg[8] [2]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[3]_i_1 
       (.I0(\b[3]_i_2_n_0 ),
        .I1(\b[3]_i_3_n_0 ),
        .O(\ir_reg[8] [3]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[4]_i_1 
       (.I0(\b[4]_i_2_n_0 ),
        .I1(\b[4]_i_3_n_0 ),
        .O(\ir_reg[8] [4]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[5]_i_1 
       (.I0(\b[5]_i_2_n_0 ),
        .I1(\b[5]_i_3_n_0 ),
        .O(\ir_reg[8] [5]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[6]_i_1 
       (.I0(\b[6]_i_2_n_0 ),
        .I1(\b[6]_i_3_n_0 ),
        .O(\ir_reg[8] [6]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[7]_i_1 
       (.I0(\b[7]_i_2_n_0 ),
        .I1(\b[7]_i_3_n_0 ),
        .O(\ir_reg[8] [7]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[8]_i_1 
       (.I0(\b[8]_i_2_n_0 ),
        .I1(\b[8]_i_3_n_0 ),
        .O(\ir_reg[8] [8]),
        .S(\a_reg[15] [2]));
  MUXF7 \b_reg[9]_i_1 
       (.I0(\b[9]_i_2_n_0 ),
        .I1(\b[9]_i_3_n_0 ),
        .O(\ir_reg[8] [9]),
        .S(\a_reg[15] [2]));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][0] 
       (.C(CLK),
        .CE(E),
        .D(D[0]),
        .Q(\registers_reg[0]_5 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][10] 
       (.C(CLK),
        .CE(E),
        .D(D[10]),
        .Q(\registers_reg[0]_5 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][11] 
       (.C(CLK),
        .CE(E),
        .D(D[11]),
        .Q(\registers_reg[0]_5 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][12] 
       (.C(CLK),
        .CE(E),
        .D(D[12]),
        .Q(\registers_reg[0]_5 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][13] 
       (.C(CLK),
        .CE(E),
        .D(D[13]),
        .Q(\registers_reg[0]_5 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][14] 
       (.C(CLK),
        .CE(E),
        .D(D[14]),
        .Q(\registers_reg[0]_5 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][15] 
       (.C(CLK),
        .CE(E),
        .D(D[15]),
        .Q(\registers_reg[0]_5 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][1] 
       (.C(CLK),
        .CE(E),
        .D(D[1]),
        .Q(\registers_reg[0]_5 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][2] 
       (.C(CLK),
        .CE(E),
        .D(D[2]),
        .Q(\registers_reg[0]_5 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][3] 
       (.C(CLK),
        .CE(E),
        .D(D[3]),
        .Q(\registers_reg[0]_5 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][4] 
       (.C(CLK),
        .CE(E),
        .D(D[4]),
        .Q(\registers_reg[0]_5 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][5] 
       (.C(CLK),
        .CE(E),
        .D(D[5]),
        .Q(\registers_reg[0]_5 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][6] 
       (.C(CLK),
        .CE(E),
        .D(D[6]),
        .Q(\registers_reg[0]_5 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][7] 
       (.C(CLK),
        .CE(E),
        .D(D[7]),
        .Q(\registers_reg[0]_5 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][8] 
       (.C(CLK),
        .CE(E),
        .D(D[8]),
        .Q(\registers_reg[0]_5 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[0][9] 
       (.C(CLK),
        .CE(E),
        .D(D[9]),
        .Q(\registers_reg[0]_5 [9]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][0] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[0]),
        .Q(\registers_reg[1]_6 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][10] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[10]),
        .Q(\registers_reg[1]_6 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][11] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[11]),
        .Q(\registers_reg[1]_6 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][12] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[12]),
        .Q(\registers_reg[1]_6 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][13] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[13]),
        .Q(\registers_reg[1]_6 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][14] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[14]),
        .Q(\registers_reg[1]_6 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][15] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[15]),
        .Q(\registers_reg[1]_6 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][1] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[1]),
        .Q(\registers_reg[1]_6 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][2] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[2]),
        .Q(\registers_reg[1]_6 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][3] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[3]),
        .Q(\registers_reg[1]_6 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][4] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[4]),
        .Q(\registers_reg[1]_6 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][5] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[5]),
        .Q(\registers_reg[1]_6 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][6] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[6]),
        .Q(\registers_reg[1]_6 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][7] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[7]),
        .Q(\registers_reg[1]_6 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][8] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[8]),
        .Q(\registers_reg[1]_6 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[1][9] 
       (.C(CLK),
        .CE(\registers_reg[1][15]_0 ),
        .D(D[9]),
        .Q(\registers_reg[1]_6 [9]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][0] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[0]),
        .Q(\registers_reg[2]_7 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][10] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[10]),
        .Q(\registers_reg[2]_7 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][11] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[11]),
        .Q(\registers_reg[2]_7 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][12] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[12]),
        .Q(\registers_reg[2]_7 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][13] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[13]),
        .Q(\registers_reg[2]_7 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][14] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[14]),
        .Q(\registers_reg[2]_7 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][15] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[15]),
        .Q(\registers_reg[2]_7 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][1] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[1]),
        .Q(\registers_reg[2]_7 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][2] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[2]),
        .Q(\registers_reg[2]_7 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][3] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[3]),
        .Q(\registers_reg[2]_7 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][4] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[4]),
        .Q(\registers_reg[2]_7 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][5] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[5]),
        .Q(\registers_reg[2]_7 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][6] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[6]),
        .Q(\registers_reg[2]_7 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][7] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[7]),
        .Q(\registers_reg[2]_7 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][8] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[8]),
        .Q(\registers_reg[2]_7 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[2][9] 
       (.C(CLK),
        .CE(\registers_reg[2][15]_0 ),
        .D(D[9]),
        .Q(\registers_reg[2]_7 [9]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][0] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[0]),
        .Q(\registers_reg[3]_8 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][10] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[10]),
        .Q(\registers_reg[3]_8 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][11] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[11]),
        .Q(\registers_reg[3]_8 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][12] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[12]),
        .Q(\registers_reg[3]_8 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][13] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[13]),
        .Q(\registers_reg[3]_8 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][14] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[14]),
        .Q(\registers_reg[3]_8 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][15] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[15]),
        .Q(\registers_reg[3]_8 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][1] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[1]),
        .Q(\registers_reg[3]_8 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][2] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[2]),
        .Q(\registers_reg[3]_8 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][3] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[3]),
        .Q(\registers_reg[3]_8 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][4] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[4]),
        .Q(\registers_reg[3]_8 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][5] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[5]),
        .Q(\registers_reg[3]_8 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][6] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[6]),
        .Q(\registers_reg[3]_8 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][7] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[7]),
        .Q(\registers_reg[3]_8 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][8] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[8]),
        .Q(\registers_reg[3]_8 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[3][9] 
       (.C(CLK),
        .CE(\registers_reg[3][0]_1 ),
        .D(D[9]),
        .Q(\registers_reg[3]_8 [9]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][0] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[0]),
        .Q(\registers_reg[4]_9 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][10] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[10]),
        .Q(\registers_reg[4]_9 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][11] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[11]),
        .Q(\registers_reg[4]_9 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][12] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[12]),
        .Q(\registers_reg[4]_9 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][13] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[13]),
        .Q(\registers_reg[4]_9 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][14] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[14]),
        .Q(\registers_reg[4]_9 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][15] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[15]),
        .Q(\registers_reg[4]_9 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][1] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[1]),
        .Q(\registers_reg[4]_9 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][2] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[2]),
        .Q(\registers_reg[4]_9 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][3] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[3]),
        .Q(\registers_reg[4]_9 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][4] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[4]),
        .Q(\registers_reg[4]_9 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][5] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[5]),
        .Q(\registers_reg[4]_9 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][6] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[6]),
        .Q(\registers_reg[4]_9 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][7] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[7]),
        .Q(\registers_reg[4]_9 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][8] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[8]),
        .Q(\registers_reg[4]_9 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[4][9] 
       (.C(CLK),
        .CE(\registers_reg[4][15]_0 ),
        .D(D[9]),
        .Q(\registers_reg[4]_9 [9]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][0] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[0]),
        .Q(\registers_reg[5]_10 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][10] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[10]),
        .Q(\registers_reg[5]_10 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][11] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[11]),
        .Q(\registers_reg[5]_10 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][12] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[12]),
        .Q(\registers_reg[5]_10 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][13] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[13]),
        .Q(\registers_reg[5]_10 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][14] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[14]),
        .Q(\registers_reg[5]_10 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][15] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[15]),
        .Q(\registers_reg[5]_10 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][1] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[1]),
        .Q(\registers_reg[5]_10 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][2] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[2]),
        .Q(\registers_reg[5]_10 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][3] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[3]),
        .Q(\registers_reg[5]_10 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][4] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[4]),
        .Q(\registers_reg[5]_10 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][5] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[5]),
        .Q(\registers_reg[5]_10 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][6] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[6]),
        .Q(\registers_reg[5]_10 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][7] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[7]),
        .Q(\registers_reg[5]_10 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][8] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[8]),
        .Q(\registers_reg[5]_10 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[5][9] 
       (.C(CLK),
        .CE(\registers_reg[5][15]_0 ),
        .D(D[9]),
        .Q(\registers_reg[5]_10 [9]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][0] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[0]),
        .Q(\registers_reg[6]_11 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][10] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[10]),
        .Q(\registers_reg[6]_11 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][11] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[11]),
        .Q(\registers_reg[6]_11 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][12] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[12]),
        .Q(\registers_reg[6]_11 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][13] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[13]),
        .Q(\registers_reg[6]_11 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][14] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[14]),
        .Q(\registers_reg[6]_11 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][15] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[15]),
        .Q(\registers_reg[6]_11 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][1] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[1]),
        .Q(\registers_reg[6]_11 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][2] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[2]),
        .Q(\registers_reg[6]_11 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][3] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[3]),
        .Q(\registers_reg[6]_11 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][4] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[4]),
        .Q(\registers_reg[6]_11 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][5] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[5]),
        .Q(\registers_reg[6]_11 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][6] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[6]),
        .Q(\registers_reg[6]_11 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][7] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[7]),
        .Q(\registers_reg[6]_11 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][8] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[8]),
        .Q(\registers_reg[6]_11 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[6][9] 
       (.C(CLK),
        .CE(\registers_reg[6][0]_0 ),
        .D(D[9]),
        .Q(\registers_reg[6]_11 [9]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][0] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[0]),
        .Q(\registers_reg[7]_12 [0]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][10] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[10]),
        .Q(\registers_reg[7]_12 [10]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][11] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[11]),
        .Q(\registers_reg[7]_12 [11]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][12] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[12]),
        .Q(\registers_reg[7]_12 [12]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][13] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[13]),
        .Q(\registers_reg[7]_12 [13]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][14] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[14]),
        .Q(\registers_reg[7]_12 [14]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][15] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[15]),
        .Q(\registers_reg[7]_12 [15]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][1] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[1]),
        .Q(\registers_reg[7]_12 [1]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][2] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[2]),
        .Q(\registers_reg[7]_12 [2]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][3] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[3]),
        .Q(\registers_reg[7]_12 [3]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][4] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[4]),
        .Q(\registers_reg[7]_12 [4]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][5] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[5]),
        .Q(\registers_reg[7]_12 [5]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][6] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[6]),
        .Q(\registers_reg[7]_12 [6]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][7] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[7]),
        .Q(\registers_reg[7]_12 [7]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][8] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[8]),
        .Q(\registers_reg[7]_12 [8]),
        .R(cpu_reset));
  FDRE #(
    .INIT(1'b0)) 
    \registers_reg[7][9] 
       (.C(CLK),
        .CE(\registers_reg[7][15]_0 ),
        .D(D[9]),
        .Q(\registers_reg[7]_12 [9]),
        .R(cpu_reset));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
