// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
// Date        : Tue Aug 19 15:04:48 2025
// Host        : DESKTOP-JUTT43E running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_dac_0_4_sim_netlist.v
// Design      : design_1_dac_0_4
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_DAC_wrapper
   (s00_axis_tready,
    s00_axis_tvalid,
    s00_axis_aclk,
    s00_axis_aresetn);
  output s00_axis_tready;
  input s00_axis_tvalid;
  input s00_axis_aclk;
  input s00_axis_aresetn;

  wire fifo_dac_n_0;
  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire s00_axis_tready;
  wire s00_axis_tvalid;
  wire spi_dac_n_0;
  wire tready;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo fifo_dac
       (.\count_reg[4]_0 (fifo_dac_n_0),
        .\count_reg[4]_1 (spi_dac_n_0),
        .s00_axis_aclk(s00_axis_aclk),
        .s00_axis_tready(s00_axis_tready),
        .s00_axis_tvalid(s00_axis_tvalid),
        .tready(tready));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_spi spi_dac
       (.s00_axis_aclk(s00_axis_aclk),
        .s00_axis_aresetn(s00_axis_aresetn),
        .s00_axis_aresetn_0(spi_dac_n_0),
        .start_transmission_reg_0(fifo_dac_n_0),
        .tready(tready));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dac_v1_0
   (s00_axis_tready,
    s00_axis_tvalid,
    s00_axis_aclk,
    s00_axis_aresetn);
  output s00_axis_tready;
  input s00_axis_tvalid;
  input s00_axis_aclk;
  input s00_axis_aresetn;

  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire s00_axis_tready;
  wire s00_axis_tvalid;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_DAC_wrapper dac
       (.s00_axis_aclk(s00_axis_aclk),
        .s00_axis_aresetn(s00_axis_aresetn),
        .s00_axis_tready(s00_axis_tready),
        .s00_axis_tvalid(s00_axis_tvalid));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_dac_0_4,dac_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "dac_v1_0,Vivado 2023.2.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (s00_axis_aclk,
    s00_axis_aresetn,
    s00_axis_tready,
    s00_axis_tdata,
    s00_axis_tstrb,
    s00_axis_tlast,
    s00_axis_tvalid);
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 S00_AXIS_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS_CLK, ASSOCIATED_BUSIF S00_AXIS, ASSOCIATED_RESET s00_axis_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input s00_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 S00_AXIS_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TREADY" *) output s00_axis_tready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TDATA" *) input [31:0]s00_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TSTRB" *) input [3:0]s00_axis_tstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TLAST" *) input s00_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S00_AXIS TVALID" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input s00_axis_tvalid;

  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire s00_axis_tready;
  wire s00_axis_tvalid;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dac_v1_0 inst
       (.s00_axis_aclk(s00_axis_aclk),
        .s00_axis_aresetn(s00_axis_aresetn),
        .s00_axis_tready(s00_axis_tready),
        .s00_axis_tvalid(s00_axis_tvalid));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo
   (\count_reg[4]_0 ,
    s00_axis_tready,
    s00_axis_aclk,
    \count_reg[4]_1 ,
    s00_axis_tvalid,
    tready);
  output \count_reg[4]_0 ;
  output s00_axis_tready;
  input s00_axis_aclk;
  input \count_reg[4]_1 ;
  input s00_axis_tvalid;
  input tready;

  wire [3:0]count;
  wire \count[4]_i_1_n_0 ;
  wire \count[4]_i_2_n_0 ;
  wire \count[4]_i_3_n_0 ;
  wire [4:0]count_reg;
  wire \count_reg[4]_0 ;
  wire \count_reg[4]_1 ;
  wire s00_axis_aclk;
  wire s00_axis_tready;
  wire s00_axis_tvalid;
  wire tready;

  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \count[0]_i_1 
       (.I0(count_reg[0]),
        .O(count[0]));
  LUT6 #(
    .INIT(64'h5555AAAAAAAA555D)) 
    \count[1]_i_1 
       (.I0(s00_axis_tvalid),
        .I1(count_reg[4]),
        .I2(count_reg[2]),
        .I3(count_reg[3]),
        .I4(count_reg[0]),
        .I5(count_reg[1]),
        .O(count[1]));
  LUT6 #(
    .INIT(64'h3CCD3CCCCCC3CCC3)) 
    \count[2]_i_1 
       (.I0(count_reg[3]),
        .I1(count_reg[2]),
        .I2(count_reg[0]),
        .I3(count_reg[1]),
        .I4(count_reg[4]),
        .I5(s00_axis_tvalid),
        .O(count[2]));
  LUT6 #(
    .INIT(64'h77FF8800FFEE1011)) 
    \count[3]_i_1 
       (.I0(count_reg[0]),
        .I1(count_reg[1]),
        .I2(count_reg[4]),
        .I3(s00_axis_tvalid),
        .I4(count_reg[3]),
        .I5(count_reg[2]),
        .O(count[3]));
  LUT4 #(
    .INIT(16'h66CA)) 
    \count[4]_i_1 
       (.I0(s00_axis_tvalid),
        .I1(tready),
        .I2(count_reg[4]),
        .I3(\count[4]_i_3_n_0 ),
        .O(\count[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7F80FF00FE00FE01)) 
    \count[4]_i_2 
       (.I0(count_reg[3]),
        .I1(count_reg[0]),
        .I2(count_reg[1]),
        .I3(count_reg[4]),
        .I4(s00_axis_tvalid),
        .I5(count_reg[2]),
        .O(\count[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \count[4]_i_3 
       (.I0(count_reg[3]),
        .I1(count_reg[2]),
        .I2(count_reg[0]),
        .I3(count_reg[1]),
        .O(\count[4]_i_3_n_0 ));
  FDCE \count_reg[0] 
       (.C(s00_axis_aclk),
        .CE(\count[4]_i_1_n_0 ),
        .CLR(\count_reg[4]_1 ),
        .D(count[0]),
        .Q(count_reg[0]));
  FDCE \count_reg[1] 
       (.C(s00_axis_aclk),
        .CE(\count[4]_i_1_n_0 ),
        .CLR(\count_reg[4]_1 ),
        .D(count[1]),
        .Q(count_reg[1]));
  FDCE \count_reg[2] 
       (.C(s00_axis_aclk),
        .CE(\count[4]_i_1_n_0 ),
        .CLR(\count_reg[4]_1 ),
        .D(count[2]),
        .Q(count_reg[2]));
  FDCE \count_reg[3] 
       (.C(s00_axis_aclk),
        .CE(\count[4]_i_1_n_0 ),
        .CLR(\count_reg[4]_1 ),
        .D(count[3]),
        .Q(count_reg[3]));
  FDCE \count_reg[4] 
       (.C(s00_axis_aclk),
        .CE(\count[4]_i_1_n_0 ),
        .CLR(\count_reg[4]_1 ),
        .D(\count[4]_i_2_n_0 ),
        .Q(count_reg[4]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFFFEFFFF)) 
    s00_axis_tready_INST_0
       (.I0(count_reg[3]),
        .I1(count_reg[2]),
        .I2(count_reg[0]),
        .I3(count_reg[1]),
        .I4(count_reg[4]),
        .O(s00_axis_tready));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    start_transmission_i_2
       (.I0(count_reg[4]),
        .I1(count_reg[1]),
        .I2(count_reg[0]),
        .I3(count_reg[2]),
        .I4(count_reg[3]),
        .O(\count_reg[4]_0 ));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_spi
   (s00_axis_aresetn_0,
    tready,
    s00_axis_aclk,
    start_transmission_reg_0,
    s00_axis_aresetn);
  output s00_axis_aresetn_0;
  output tready;
  input s00_axis_aclk;
  input start_transmission_reg_0;
  input s00_axis_aresetn;

  wire bit_counter;
  wire \bit_counter[0]_i_1_n_0 ;
  wire \bit_counter[1]_i_1_n_0 ;
  wire \bit_counter[2]_i_1_n_0 ;
  wire \bit_counter[3]_i_1_n_0 ;
  wire \bit_counter[4]_i_2_n_0 ;
  wire \bit_counter[4]_i_3_n_0 ;
  wire \bit_counter[4]_i_4_n_0 ;
  wire \bit_counter[4]_i_5_n_0 ;
  wire \bit_counter_reg_n_0_[0] ;
  wire \bit_counter_reg_n_0_[1] ;
  wire \bit_counter_reg_n_0_[2] ;
  wire \bit_counter_reg_n_0_[3] ;
  wire \bit_counter_reg_n_0_[4] ;
  wire [3:0]clk_counter;
  wire \clk_counter[0]_i_1_n_0 ;
  wire \clk_counter[1]_i_1_n_0 ;
  wire \clk_counter[2]_i_1_n_0 ;
  wire \clk_counter[3]_i_1_n_0 ;
  wire \cs_counter[0]_i_1_n_0 ;
  wire \cs_counter[1]_i_1_n_0 ;
  wire \cs_counter[2]_i_1_n_0 ;
  wire \cs_counter[3]_i_1_n_0 ;
  wire \cs_counter[4]_i_1_n_0 ;
  wire \cs_counter[4]_i_2_n_0 ;
  wire \cs_counter[4]_i_3_n_0 ;
  wire \cs_counter_reg_n_0_[0] ;
  wire \cs_counter_reg_n_0_[1] ;
  wire \cs_counter_reg_n_0_[2] ;
  wire \cs_counter_reg_n_0_[3] ;
  wire \cs_counter_reg_n_0_[4] ;
  wire fifo_rd_en_i_1_n_0;
  wire flag_sck_i_1_n_0;
  wire flag_sck_reg_n_0;
  wire s00_axis_aclk;
  wire s00_axis_aresetn;
  wire s00_axis_aresetn_0;
  wire sck_counter1;
  wire \sck_counter[0]_i_1_n_0 ;
  wire \sck_counter[1]_i_1_n_0 ;
  wire \sck_counter[2]_i_1_n_0 ;
  wire \sck_counter[2]_i_2_n_0 ;
  wire \sck_counter_reg_n_0_[0] ;
  wire \sck_counter_reg_n_0_[1] ;
  wire \sck_counter_reg_n_0_[2] ;
  wire sck_int_i_1_n_0;
  wire sck_int_i_2_n_0;
  wire sck_int_reg_n_0;
  wire start_transmission;
  wire start_transmission_i_1_n_0;
  wire start_transmission_i_3_n_0;
  wire start_transmission_reg_0;
  wire transmission_active_i_1_n_0;
  wire transmission_active_reg_n_0;
  wire tready;

  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'hBF)) 
    \bit_counter[0]_i_1 
       (.I0(\bit_counter[4]_i_3_n_0 ),
        .I1(\bit_counter[4]_i_4_n_0 ),
        .I2(\bit_counter_reg_n_0_[0] ),
        .O(\bit_counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hFBBF)) 
    \bit_counter[1]_i_1 
       (.I0(\bit_counter[4]_i_3_n_0 ),
        .I1(\bit_counter[4]_i_4_n_0 ),
        .I2(\bit_counter_reg_n_0_[1] ),
        .I3(\bit_counter_reg_n_0_[0] ),
        .O(\bit_counter[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFBBBBF)) 
    \bit_counter[2]_i_1 
       (.I0(\bit_counter[4]_i_3_n_0 ),
        .I1(\bit_counter[4]_i_4_n_0 ),
        .I2(\bit_counter_reg_n_0_[0] ),
        .I3(\bit_counter_reg_n_0_[1] ),
        .I4(\bit_counter_reg_n_0_[2] ),
        .O(\bit_counter[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFDDDDDDDDF)) 
    \bit_counter[3]_i_1 
       (.I0(\bit_counter[4]_i_4_n_0 ),
        .I1(flag_sck_reg_n_0),
        .I2(\bit_counter_reg_n_0_[2] ),
        .I3(\bit_counter_reg_n_0_[1] ),
        .I4(\bit_counter_reg_n_0_[0] ),
        .I5(\bit_counter_reg_n_0_[3] ),
        .O(\bit_counter[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hF444)) 
    \bit_counter[4]_i_1 
       (.I0(\bit_counter[4]_i_3_n_0 ),
        .I1(\bit_counter[4]_i_4_n_0 ),
        .I2(transmission_active_reg_n_0),
        .I3(start_transmission),
        .O(bit_counter));
  LUT6 #(
    .INIT(64'hFFFFFFFEAAAAAAAB)) 
    \bit_counter[4]_i_2 
       (.I0(\bit_counter[4]_i_5_n_0 ),
        .I1(\bit_counter_reg_n_0_[3] ),
        .I2(\bit_counter_reg_n_0_[0] ),
        .I3(\bit_counter_reg_n_0_[1] ),
        .I4(\bit_counter_reg_n_0_[2] ),
        .I5(\bit_counter_reg_n_0_[4] ),
        .O(\bit_counter[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    \bit_counter[4]_i_3 
       (.I0(flag_sck_reg_n_0),
        .I1(\bit_counter_reg_n_0_[1] ),
        .I2(\bit_counter_reg_n_0_[2] ),
        .I3(\bit_counter_reg_n_0_[4] ),
        .I4(\bit_counter_reg_n_0_[0] ),
        .I5(\bit_counter_reg_n_0_[3] ),
        .O(\bit_counter[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000001000)) 
    \bit_counter[4]_i_4 
       (.I0(clk_counter[1]),
        .I1(clk_counter[0]),
        .I2(transmission_active_reg_n_0),
        .I3(sck_int_reg_n_0),
        .I4(clk_counter[2]),
        .I5(clk_counter[3]),
        .O(\bit_counter[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \bit_counter[4]_i_5 
       (.I0(flag_sck_reg_n_0),
        .I1(\bit_counter[4]_i_4_n_0 ),
        .O(\bit_counter[4]_i_5_n_0 ));
  FDCE \bit_counter_reg[0] 
       (.C(s00_axis_aclk),
        .CE(bit_counter),
        .CLR(s00_axis_aresetn_0),
        .D(\bit_counter[0]_i_1_n_0 ),
        .Q(\bit_counter_reg_n_0_[0] ));
  FDCE \bit_counter_reg[1] 
       (.C(s00_axis_aclk),
        .CE(bit_counter),
        .CLR(s00_axis_aresetn_0),
        .D(\bit_counter[1]_i_1_n_0 ),
        .Q(\bit_counter_reg_n_0_[1] ));
  FDCE \bit_counter_reg[2] 
       (.C(s00_axis_aclk),
        .CE(bit_counter),
        .CLR(s00_axis_aresetn_0),
        .D(\bit_counter[2]_i_1_n_0 ),
        .Q(\bit_counter_reg_n_0_[2] ));
  FDCE \bit_counter_reg[3] 
       (.C(s00_axis_aclk),
        .CE(bit_counter),
        .CLR(s00_axis_aresetn_0),
        .D(\bit_counter[3]_i_1_n_0 ),
        .Q(\bit_counter_reg_n_0_[3] ));
  FDCE \bit_counter_reg[4] 
       (.C(s00_axis_aclk),
        .CE(bit_counter),
        .CLR(s00_axis_aresetn_0),
        .D(\bit_counter[4]_i_2_n_0 ),
        .Q(\bit_counter_reg_n_0_[4] ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \clk_counter[0]_i_1 
       (.I0(flag_sck_reg_n_0),
        .I1(transmission_active_reg_n_0),
        .I2(clk_counter[0]),
        .O(\clk_counter[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000F000E00000)) 
    \clk_counter[1]_i_1 
       (.I0(clk_counter[3]),
        .I1(clk_counter[2]),
        .I2(transmission_active_reg_n_0),
        .I3(flag_sck_reg_n_0),
        .I4(clk_counter[0]),
        .I5(clk_counter[1]),
        .O(\clk_counter[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h04444000)) 
    \clk_counter[2]_i_1 
       (.I0(flag_sck_reg_n_0),
        .I1(transmission_active_reg_n_0),
        .I2(clk_counter[0]),
        .I3(clk_counter[1]),
        .I4(clk_counter[2]),
        .O(\clk_counter[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0444444440000000)) 
    \clk_counter[3]_i_1 
       (.I0(flag_sck_reg_n_0),
        .I1(transmission_active_reg_n_0),
        .I2(clk_counter[2]),
        .I3(clk_counter[1]),
        .I4(clk_counter[0]),
        .I5(clk_counter[3]),
        .O(\clk_counter[3]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \clk_counter[3]_i_2 
       (.I0(s00_axis_aresetn),
        .O(s00_axis_aresetn_0));
  FDCE \clk_counter_reg[0] 
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(\clk_counter[0]_i_1_n_0 ),
        .Q(clk_counter[0]));
  FDCE \clk_counter_reg[1] 
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(\clk_counter[1]_i_1_n_0 ),
        .Q(clk_counter[1]));
  FDCE \clk_counter_reg[2] 
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(\clk_counter[2]_i_1_n_0 ),
        .Q(clk_counter[2]));
  FDCE \clk_counter_reg[3] 
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(\clk_counter[3]_i_1_n_0 ),
        .Q(clk_counter[3]));
  LUT5 #(
    .INIT(32'h55551555)) 
    \cs_counter[0]_i_1 
       (.I0(\cs_counter_reg_n_0_[0] ),
        .I1(\sck_counter_reg_n_0_[2] ),
        .I2(\sck_counter_reg_n_0_[1] ),
        .I3(\sck_counter_reg_n_0_[0] ),
        .I4(\sck_counter[2]_i_2_n_0 ),
        .O(\cs_counter[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6666666606666666)) 
    \cs_counter[1]_i_1 
       (.I0(\cs_counter_reg_n_0_[1] ),
        .I1(\cs_counter_reg_n_0_[0] ),
        .I2(\sck_counter_reg_n_0_[2] ),
        .I3(\sck_counter_reg_n_0_[1] ),
        .I4(\sck_counter_reg_n_0_[0] ),
        .I5(\sck_counter[2]_i_2_n_0 ),
        .O(\cs_counter[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h78787800)) 
    \cs_counter[2]_i_1 
       (.I0(\cs_counter_reg_n_0_[0] ),
        .I1(\cs_counter_reg_n_0_[1] ),
        .I2(\cs_counter_reg_n_0_[2] ),
        .I3(sck_counter1),
        .I4(\sck_counter[2]_i_2_n_0 ),
        .O(\cs_counter[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7F807F807F800000)) 
    \cs_counter[3]_i_1 
       (.I0(\cs_counter_reg_n_0_[1] ),
        .I1(\cs_counter_reg_n_0_[0] ),
        .I2(\cs_counter_reg_n_0_[2] ),
        .I3(\cs_counter_reg_n_0_[3] ),
        .I4(sck_counter1),
        .I5(\sck_counter[2]_i_2_n_0 ),
        .O(\cs_counter[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \cs_counter[3]_i_2 
       (.I0(\sck_counter_reg_n_0_[2] ),
        .I1(\sck_counter_reg_n_0_[1] ),
        .I2(\sck_counter_reg_n_0_[0] ),
        .O(sck_counter1));
  LUT5 #(
    .INIT(32'hAAAAEAAA)) 
    \cs_counter[4]_i_1 
       (.I0(s00_axis_aresetn),
        .I1(\sck_counter_reg_n_0_[2] ),
        .I2(\sck_counter_reg_n_0_[1] ),
        .I3(\sck_counter_reg_n_0_[0] ),
        .I4(\sck_counter[2]_i_2_n_0 ),
        .O(\cs_counter[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hAAAA2AAA)) 
    \cs_counter[4]_i_2 
       (.I0(\cs_counter[4]_i_3_n_0 ),
        .I1(\sck_counter_reg_n_0_[2] ),
        .I2(\sck_counter_reg_n_0_[1] ),
        .I3(\sck_counter_reg_n_0_[0] ),
        .I4(\sck_counter[2]_i_2_n_0 ),
        .O(\cs_counter[4]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \cs_counter[4]_i_3 
       (.I0(\cs_counter_reg_n_0_[4] ),
        .I1(\cs_counter_reg_n_0_[1] ),
        .I2(\cs_counter_reg_n_0_[0] ),
        .I3(\cs_counter_reg_n_0_[2] ),
        .I4(\cs_counter_reg_n_0_[3] ),
        .O(\cs_counter[4]_i_3_n_0 ));
  FDCE \cs_counter_reg[0] 
       (.C(s00_axis_aclk),
        .CE(\cs_counter[4]_i_1_n_0 ),
        .CLR(s00_axis_aresetn_0),
        .D(\cs_counter[0]_i_1_n_0 ),
        .Q(\cs_counter_reg_n_0_[0] ));
  FDCE \cs_counter_reg[1] 
       (.C(s00_axis_aclk),
        .CE(\cs_counter[4]_i_1_n_0 ),
        .CLR(s00_axis_aresetn_0),
        .D(\cs_counter[1]_i_1_n_0 ),
        .Q(\cs_counter_reg_n_0_[1] ));
  FDCE \cs_counter_reg[2] 
       (.C(s00_axis_aclk),
        .CE(\cs_counter[4]_i_1_n_0 ),
        .CLR(s00_axis_aresetn_0),
        .D(\cs_counter[2]_i_1_n_0 ),
        .Q(\cs_counter_reg_n_0_[2] ));
  FDCE \cs_counter_reg[3] 
       (.C(s00_axis_aclk),
        .CE(\cs_counter[4]_i_1_n_0 ),
        .CLR(s00_axis_aresetn_0),
        .D(\cs_counter[3]_i_1_n_0 ),
        .Q(\cs_counter_reg_n_0_[3] ));
  FDCE \cs_counter_reg[4] 
       (.C(s00_axis_aclk),
        .CE(\cs_counter[4]_i_1_n_0 ),
        .CLR(s00_axis_aresetn_0),
        .D(\cs_counter[4]_i_2_n_0 ),
        .Q(\cs_counter_reg_n_0_[4] ));
  LUT6 #(
    .INIT(64'hFFFF00FF00100010)) 
    fifo_rd_en_i_1
       (.I0(start_transmission_reg_0),
        .I1(start_transmission_i_3_n_0),
        .I2(\cs_counter[4]_i_3_n_0 ),
        .I3(start_transmission),
        .I4(transmission_active_reg_n_0),
        .I5(tready),
        .O(fifo_rd_en_i_1_n_0));
  FDCE fifo_rd_en_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(fifo_rd_en_i_1_n_0),
        .Q(tready));
  LUT5 #(
    .INIT(32'h8BBBBBBB)) 
    flag_sck_i_1
       (.I0(flag_sck_reg_n_0),
        .I1(\sck_counter[2]_i_2_n_0 ),
        .I2(\sck_counter_reg_n_0_[2] ),
        .I3(\sck_counter_reg_n_0_[1] ),
        .I4(\sck_counter_reg_n_0_[0] ),
        .O(flag_sck_i_1_n_0));
  FDCE flag_sck_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(flag_sck_i_1_n_0),
        .Q(flag_sck_reg_n_0));
  LUT5 #(
    .INIT(32'hCDDD2222)) 
    \sck_counter[0]_i_1 
       (.I0(s00_axis_aresetn),
        .I1(\sck_counter[2]_i_2_n_0 ),
        .I2(\sck_counter_reg_n_0_[1] ),
        .I3(\sck_counter_reg_n_0_[2] ),
        .I4(\sck_counter_reg_n_0_[0] ),
        .O(\sck_counter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hCC3CCC4C)) 
    \sck_counter[1]_i_1 
       (.I0(\sck_counter_reg_n_0_[2] ),
        .I1(\sck_counter_reg_n_0_[1] ),
        .I2(\sck_counter_reg_n_0_[0] ),
        .I3(\sck_counter[2]_i_2_n_0 ),
        .I4(s00_axis_aresetn),
        .O(\sck_counter[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hAA6AAA2A)) 
    \sck_counter[2]_i_1 
       (.I0(\sck_counter_reg_n_0_[2] ),
        .I1(\sck_counter_reg_n_0_[1] ),
        .I2(\sck_counter_reg_n_0_[0] ),
        .I3(\sck_counter[2]_i_2_n_0 ),
        .I4(s00_axis_aresetn),
        .O(\sck_counter[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h1F)) 
    \sck_counter[2]_i_2 
       (.I0(\bit_counter[4]_i_4_n_0 ),
        .I1(flag_sck_reg_n_0),
        .I2(\bit_counter[4]_i_3_n_0 ),
        .O(\sck_counter[2]_i_2_n_0 ));
  FDCE \sck_counter_reg[0] 
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(\sck_counter[0]_i_1_n_0 ),
        .Q(\sck_counter_reg_n_0_[0] ));
  FDCE \sck_counter_reg[1] 
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(\sck_counter[1]_i_1_n_0 ),
        .Q(\sck_counter_reg_n_0_[1] ));
  FDCE \sck_counter_reg[2] 
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(\sck_counter[2]_i_1_n_0 ),
        .Q(\sck_counter_reg_n_0_[2] ));
  LUT6 #(
    .INIT(64'hAAAAA8AA00000200)) 
    sck_int_i_1
       (.I0(sck_int_i_2_n_0),
        .I1(clk_counter[2]),
        .I2(clk_counter[3]),
        .I3(clk_counter[0]),
        .I4(clk_counter[1]),
        .I5(sck_int_reg_n_0),
        .O(sck_int_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h2)) 
    sck_int_i_2
       (.I0(transmission_active_reg_n_0),
        .I1(flag_sck_reg_n_0),
        .O(sck_int_i_2_n_0));
  FDCE sck_int_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(sck_int_i_1_n_0),
        .Q(sck_int_reg_n_0));
  LUT5 #(
    .INIT(32'h10FF1010)) 
    start_transmission_i_1
       (.I0(start_transmission_reg_0),
        .I1(start_transmission_i_3_n_0),
        .I2(\cs_counter[4]_i_3_n_0 ),
        .I3(transmission_active_reg_n_0),
        .I4(start_transmission),
        .O(start_transmission_i_1_n_0));
  LUT5 #(
    .INIT(32'hFFDFFFFF)) 
    start_transmission_i_3
       (.I0(\cs_counter_reg_n_0_[1] ),
        .I1(transmission_active_reg_n_0),
        .I2(\cs_counter_reg_n_0_[2] ),
        .I3(\cs_counter_reg_n_0_[0] ),
        .I4(\cs_counter_reg_n_0_[3] ),
        .O(start_transmission_i_3_n_0));
  FDCE start_transmission_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(start_transmission_i_1_n_0),
        .Q(start_transmission));
  LUT6 #(
    .INIT(64'hFF7FFF7FFF7F0000)) 
    transmission_active_i_1
       (.I0(\sck_counter_reg_n_0_[2] ),
        .I1(\sck_counter_reg_n_0_[1] ),
        .I2(\sck_counter_reg_n_0_[0] ),
        .I3(\sck_counter[2]_i_2_n_0 ),
        .I4(transmission_active_reg_n_0),
        .I5(start_transmission),
        .O(transmission_active_i_1_n_0));
  FDCE transmission_active_reg
       (.C(s00_axis_aclk),
        .CE(1'b1),
        .CLR(s00_axis_aresetn_0),
        .D(transmission_active_i_1_n_0),
        .Q(transmission_active_reg_n_0));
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
