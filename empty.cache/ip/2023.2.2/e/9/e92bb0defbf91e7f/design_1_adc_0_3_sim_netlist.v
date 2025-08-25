// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
// Date        : Fri Aug 22 15:00:47 2025
// Host        : DESKTOP-JUTT43E running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_adc_0_3_sim_netlist.v
// Design      : design_1_adc_0_3
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_adc_v1_0
   (JA2,
    m01_axis_tdata,
    JA3,
    m01_axis_tvalid,
    JA4,
    m01_axis_aresetn,
    m01_axis_aclk,
    JA7,
    m01_axis_tready);
  output JA2;
  output [1:0]m01_axis_tdata;
  output JA3;
  output m01_axis_tvalid;
  output JA4;
  input m01_axis_aresetn;
  input m01_axis_aclk;
  input JA7;
  input m01_axis_tready;

  wire JA2;
  wire JA3;
  wire JA4;
  wire JA7;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire [1:0]m01_axis_tdata;
  wire m01_axis_tready;
  wire m01_axis_tvalid;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_temp_wrapper adc
       (.JA2(JA2),
        .JA3(JA3),
        .JA4(JA4),
        .JA7(JA7),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .m01_axis_tdata(m01_axis_tdata),
        .m01_axis_tready(m01_axis_tready),
        .m01_axis_tvalid(m01_axis_tvalid));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_comm_sys
   (JA2,
    m01_axis_tdata,
    JA3,
    m01_axis_tvalid,
    JA4,
    m01_axis_aresetn,
    m01_axis_aclk,
    JA7,
    m01_axis_tready);
  output JA2;
  output [1:0]m01_axis_tdata;
  output JA3;
  output m01_axis_tvalid;
  output JA4;
  input m01_axis_aresetn;
  input m01_axis_aclk;
  input JA7;
  input m01_axis_tready;

  wire JA2;
  wire JA3;
  wire JA4;
  wire JA7;
  wire fifo_A_n_1;
  wire fifo_B_n_1;
  wire fifo_ready_A;
  wire fifo_ready_B;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire [1:0]m01_axis_tdata;
  wire m01_axis_tready;
  wire m01_axis_tvalid;
  wire mf_m_valid_A;
  wire mf_m_valid_B;
  wire mf_s_ready_A;
  wire mf_s_ready_B;
  wire p_0_in0;
  wire pop;
  wire pop_0;
  wire spi_valid;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_core_spi core_spi_main
       (.JA2(JA2),
        .JA3(JA3),
        .JA4(JA4),
        .JA7(JA7),
        .SR(p_0_in0),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .mf_s_ready_A(mf_s_ready_A),
        .mf_s_ready_B(mf_s_ready_B),
        .spi_valid(spi_valid));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer data_ch_A
       (.SR(p_0_in0),
        .fifo_ready_A(fifo_ready_A),
        .flag_reg_0(fifo_A_n_1),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .m01_axis_tdata(m01_axis_tdata[1]),
        .m01_axis_tready(m01_axis_tready),
        .m01_axis_tvalid(m01_axis_tvalid),
        .m01_axis_tvalid_0(m01_axis_tdata[0]),
        .pop(pop));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer_0 data_ch_B
       (.SR(p_0_in0),
        .fifo_ready_B(fifo_ready_B),
        .flag_reg_0(fifo_B_n_1),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .m01_axis_tdata(m01_axis_tdata[0]),
        .m01_axis_tready(m01_axis_tready),
        .pop(pop_0));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx fifo_A
       (.SR(p_0_in0),
        .fifo_ready_A(fifo_ready_A),
        .m01_axis_aclk(m01_axis_aclk),
        .mf_m_valid_A(mf_m_valid_A),
        .pop(pop),
        .wr_odd_circle_reg_0(fifo_A_n_1));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx_1 fifo_B
       (.SR(p_0_in0),
        .fifo_ready_B(fifo_ready_B),
        .m01_axis_aclk(m01_axis_aclk),
        .mf_m_valid_B(mf_m_valid_B),
        .pop(pop_0),
        .wr_odd_circle_reg_0(fifo_B_n_1));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter medF_A
       (.SR(p_0_in0),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .m_valid_reg_0(fifo_A_n_1),
        .mf_m_valid_A(mf_m_valid_A),
        .mf_s_ready_A(mf_s_ready_A),
        .spi_valid(spi_valid));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter_2 medF_B
       (.SR(p_0_in0),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .m_valid_reg_0(fifo_B_n_1),
        .mf_m_valid_B(mf_m_valid_B),
        .mf_s_ready_B(mf_s_ready_B),
        .spi_valid(spi_valid));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_core_spi
   (SR,
    JA2,
    spi_valid,
    JA4,
    JA3,
    m01_axis_aclk,
    JA7,
    mf_s_ready_B,
    mf_s_ready_A,
    m01_axis_aresetn);
  output [0:0]SR;
  output JA2;
  output spi_valid;
  output JA4;
  output JA3;
  input m01_axis_aclk;
  input JA7;
  input mf_s_ready_B;
  input mf_s_ready_A;
  input m01_axis_aresetn;

  wire \FSM_onehot_state[0]_i_1_n_0 ;
  wire \FSM_onehot_state[1]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_1_n_0 ;
  wire \FSM_onehot_state[2]_i_2_n_0 ;
  wire \FSM_onehot_state[2]_i_3_n_0 ;
  wire \FSM_onehot_state[2]_i_4_n_0 ;
  wire \FSM_onehot_state[2]_i_5_n_0 ;
  wire \FSM_onehot_state_reg_n_0_[1] ;
  wire \FSM_onehot_state_reg_n_0_[2] ;
  wire JA2;
  wire JA3;
  wire JA4;
  wire JA7;
  wire SCLK;
  wire SCLK_flag_i_1_n_0;
  wire SCLK_flag_reg_n_0;
  wire [0:0]SR;
  wire busy_reg;
  wire cnt_sclk;
  wire \cnt_sclk[0]_i_1_n_0 ;
  wire \cnt_sclk[1]_i_1_n_0 ;
  wire \cnt_sclk[2]_i_1_n_0 ;
  wire \cnt_sclk[3]_i_1_n_0 ;
  wire \cnt_sclk[4]_i_1_n_0 ;
  wire \cnt_sclk[5]_i_2_n_0 ;
  wire \cnt_sclk[5]_i_4_n_0 ;
  wire [5:1]cnt_sclk_reg;
  wire \cnt_sclk_reg_n_0_[0] ;
  wire cnvst_reg_i_2_n_0;
  wire cs_reg;
  wire cs_reg_i_1_n_0;
  wire \delay_reg[0]_i_1_n_0 ;
  wire \delay_reg[1]_i_1_n_0 ;
  wire \delay_reg[2]_i_1_n_0 ;
  wire \delay_reg[3]_i_1_n_0 ;
  wire \delay_reg[4]_i_1_n_0 ;
  wire \delay_reg[5]_i_1_n_0 ;
  wire \delay_reg[5]_i_2_n_0 ;
  wire \delay_reg[6]_i_1_n_0 ;
  wire \delay_reg[7]_i_1_n_0 ;
  wire \delay_reg[7]_i_2_n_0 ;
  wire \delay_reg_extra[0]_i_1_n_0 ;
  wire \delay_reg_extra[1]_i_1_n_0 ;
  wire \delay_reg_extra[2]_i_1_n_0 ;
  wire \delay_reg_extra[3]_i_1_n_0 ;
  wire \delay_reg_extra[4]_i_1_n_0 ;
  wire \delay_reg_extra[5]_i_1_n_0 ;
  wire \delay_reg_extra[5]_i_2_n_0 ;
  wire \delay_reg_extra[6]_i_1_n_0 ;
  wire \delay_reg_extra[7]_i_1_n_0 ;
  wire \delay_reg_extra[7]_i_2_n_0 ;
  wire \delay_reg_extra[7]_i_3_n_0 ;
  wire \delay_reg_extra_reg_n_0_[0] ;
  wire \delay_reg_extra_reg_n_0_[1] ;
  wire \delay_reg_extra_reg_n_0_[2] ;
  wire \delay_reg_extra_reg_n_0_[3] ;
  wire \delay_reg_extra_reg_n_0_[4] ;
  wire \delay_reg_extra_reg_n_0_[5] ;
  wire \delay_reg_extra_reg_n_0_[6] ;
  wire \delay_reg_extra_reg_n_0_[7] ;
  wire \delay_reg_reg_n_0_[0] ;
  wire \delay_reg_reg_n_0_[1] ;
  wire \delay_reg_reg_n_0_[2] ;
  wire \delay_reg_reg_n_0_[3] ;
  wire \delay_reg_reg_n_0_[4] ;
  wire \delay_reg_reg_n_0_[5] ;
  wire \delay_reg_reg_n_0_[6] ;
  wire \delay_reg_reg_n_0_[7] ;
  wire [7:0]delay_spi_reg2;
  wire \delay_spi_reg2[0]_i_1_n_0 ;
  wire \delay_spi_reg2[1]_i_1_n_0 ;
  wire \delay_spi_reg2[2]_i_1_n_0 ;
  wire \delay_spi_reg2[3]_i_1_n_0 ;
  wire \delay_spi_reg2[4]_i_1_n_0 ;
  wire \delay_spi_reg2[5]_i_1_n_0 ;
  wire \delay_spi_reg2[5]_i_2_n_0 ;
  wire \delay_spi_reg2[6]_i_1_n_0 ;
  wire \delay_spi_reg2[7]_i_1_n_0 ;
  wire \delay_spi_reg2[7]_i_2_n_0 ;
  wire \delay_spi_reg2[7]_i_4_n_0 ;
  wire \delay_spi_reg[0]_i_1_n_0 ;
  wire \delay_spi_reg[1]_i_1_n_0 ;
  wire \delay_spi_reg_reg_n_0_[0] ;
  wire \delay_spi_reg_reg_n_0_[1] ;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire m_valid_reg0__0;
  wire m_valid_reg_i_1_n_0;
  wire mf_s_ready_A;
  wire mf_s_ready_B;
  wire spi_done0__5;
  wire spi_done1__3;
  wire spi_done_i_1_n_0;
  wire spi_done_reg_n_0;
  wire spi_valid;

  LUT5 #(
    .INIT(32'hFF00FA22)) 
    \FSM_onehot_state[0]_i_1 
       (.I0(cs_reg),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(spi_done_reg_n_0),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state[2]_i_3_n_0 ),
        .O(\FSM_onehot_state[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAFFFAAAAA888)) 
    \FSM_onehot_state[1]_i_1 
       (.I0(cs_reg),
        .I1(\FSM_onehot_state[2]_i_2_n_0 ),
        .I2(spi_done_reg_n_0),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state[2]_i_3_n_0 ),
        .I5(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAABF8080)) 
    \FSM_onehot_state[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(cs_reg),
        .I2(\FSM_onehot_state[2]_i_2_n_0 ),
        .I3(spi_done_reg_n_0),
        .I4(\FSM_onehot_state_reg_n_0_[2] ),
        .I5(\FSM_onehot_state[2]_i_3_n_0 ),
        .O(\FSM_onehot_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000000055555554)) 
    \FSM_onehot_state[2]_i_2 
       (.I0(spi_done_reg_n_0),
        .I1(\delay_reg_extra_reg_n_0_[4] ),
        .I2(\FSM_onehot_state[2]_i_4_n_0 ),
        .I3(\delay_reg_extra_reg_n_0_[5] ),
        .I4(\delay_reg_extra_reg_n_0_[6] ),
        .I5(busy_reg),
        .O(\FSM_onehot_state[2]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h55540000)) 
    \FSM_onehot_state[2]_i_3 
       (.I0(busy_reg),
        .I1(\delay_reg_reg_n_0_[4] ),
        .I2(\delay_reg_reg_n_0_[3] ),
        .I3(\FSM_onehot_state[2]_i_5_n_0 ),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\FSM_onehot_state[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFEEEAAAA)) 
    \FSM_onehot_state[2]_i_4 
       (.I0(\delay_reg_extra_reg_n_0_[7] ),
        .I1(\delay_reg_extra_reg_n_0_[2] ),
        .I2(\delay_reg_extra_reg_n_0_[0] ),
        .I3(\delay_reg_extra_reg_n_0_[1] ),
        .I4(\delay_reg_extra_reg_n_0_[3] ),
        .O(\FSM_onehot_state[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEEEEEEE)) 
    \FSM_onehot_state[2]_i_5 
       (.I0(\delay_reg_reg_n_0_[6] ),
        .I1(\delay_reg_reg_n_0_[5] ),
        .I2(\delay_reg_reg_n_0_[1] ),
        .I3(\delay_reg_reg_n_0_[0] ),
        .I4(\delay_reg_reg_n_0_[2] ),
        .I5(\delay_reg_reg_n_0_[7] ),
        .O(\FSM_onehot_state[2]_i_5_n_0 ));
  (* FSM_ENCODED_STATES = "IDLE:001,CNV_INIT:010,SPI_FRAME:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_reg[0] 
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[0]_i_1_n_0 ),
        .Q(cs_reg),
        .S(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,CNV_INIT:010,SPI_FRAME:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[1] 
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[1]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[1] ),
        .R(SR));
  (* FSM_ENCODED_STATES = "IDLE:001,CNV_INIT:010,SPI_FRAME:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_reg[2] 
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_reg_n_0_[2] ),
        .R(SR));
  LUT4 #(
    .INIT(16'h7F40)) 
    SCLK_flag_i_1
       (.I0(spi_done1__3),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(\delay_spi_reg_reg_n_0_[1] ),
        .I3(SCLK_flag_reg_n_0),
        .O(SCLK_flag_i_1_n_0));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    SCLK_flag_reg
       (.C(SCLK),
        .CE(1'b1),
        .D(SCLK_flag_i_1_n_0),
        .Q(SCLK_flag_reg_n_0),
        .R(SR));
  FDSE busy_reg_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(JA7),
        .Q(busy_reg),
        .S(SR));
  LUT6 #(
    .INIT(64'h0000000155555555)) 
    \cnt_sclk[0]_i_1 
       (.I0(\cnt_sclk_reg_n_0_[0] ),
        .I1(cnt_sclk_reg[2]),
        .I2(cnt_sclk_reg[1]),
        .I3(cnt_sclk_reg[4]),
        .I4(cnt_sclk_reg[3]),
        .I5(cnt_sclk_reg[5]),
        .O(\cnt_sclk[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000025A5A5A5A)) 
    \cnt_sclk[1]_i_1 
       (.I0(\cnt_sclk_reg_n_0_[0] ),
        .I1(cnt_sclk_reg[2]),
        .I2(cnt_sclk_reg[1]),
        .I3(cnt_sclk_reg[4]),
        .I4(cnt_sclk_reg[3]),
        .I5(cnt_sclk_reg[5]),
        .O(\cnt_sclk[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h006C)) 
    \cnt_sclk[2]_i_1 
       (.I0(\cnt_sclk_reg_n_0_[0] ),
        .I1(cnt_sclk_reg[2]),
        .I2(cnt_sclk_reg[1]),
        .I3(cnt_sclk_reg[5]),
        .O(\cnt_sclk[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00007F80)) 
    \cnt_sclk[3]_i_1 
       (.I0(\cnt_sclk_reg_n_0_[0] ),
        .I1(cnt_sclk_reg[2]),
        .I2(cnt_sclk_reg[1]),
        .I3(cnt_sclk_reg[3]),
        .I4(cnt_sclk_reg[5]),
        .O(\cnt_sclk[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h000000007F80FF00)) 
    \cnt_sclk[4]_i_1 
       (.I0(\cnt_sclk_reg_n_0_[0] ),
        .I1(cnt_sclk_reg[2]),
        .I2(cnt_sclk_reg[1]),
        .I3(cnt_sclk_reg[4]),
        .I4(cnt_sclk_reg[3]),
        .I5(cnt_sclk_reg[5]),
        .O(\cnt_sclk[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'h8A00)) 
    \cnt_sclk[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(spi_done0__5),
        .I2(spi_done1__3),
        .I3(\delay_spi_reg_reg_n_0_[1] ),
        .O(cnt_sclk));
  LUT6 #(
    .INIT(64'h0000000380000000)) 
    \cnt_sclk[5]_i_2 
       (.I0(\cnt_sclk_reg_n_0_[0] ),
        .I1(cnt_sclk_reg[2]),
        .I2(cnt_sclk_reg[1]),
        .I3(cnt_sclk_reg[4]),
        .I4(cnt_sclk_reg[3]),
        .I5(cnt_sclk_reg[5]),
        .O(\cnt_sclk[5]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \cnt_sclk[5]_i_3 
       (.I0(delay_spi_reg2[2]),
        .I1(delay_spi_reg2[3]),
        .I2(delay_spi_reg2[1]),
        .I3(\cnt_sclk[5]_i_4_n_0 ),
        .O(spi_done0__5));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \cnt_sclk[5]_i_4 
       (.I0(delay_spi_reg2[5]),
        .I1(delay_spi_reg2[4]),
        .I2(delay_spi_reg2[7]),
        .I3(delay_spi_reg2[6]),
        .O(\cnt_sclk[5]_i_4_n_0 ));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \cnt_sclk_reg[0] 
       (.C(SCLK),
        .CE(cnt_sclk),
        .D(\cnt_sclk[0]_i_1_n_0 ),
        .Q(\cnt_sclk_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \cnt_sclk_reg[1] 
       (.C(SCLK),
        .CE(cnt_sclk),
        .D(\cnt_sclk[1]_i_1_n_0 ),
        .Q(cnt_sclk_reg[1]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \cnt_sclk_reg[2] 
       (.C(SCLK),
        .CE(cnt_sclk),
        .D(\cnt_sclk[2]_i_1_n_0 ),
        .Q(cnt_sclk_reg[2]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \cnt_sclk_reg[3] 
       (.C(SCLK),
        .CE(cnt_sclk),
        .D(\cnt_sclk[3]_i_1_n_0 ),
        .Q(cnt_sclk_reg[3]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \cnt_sclk_reg[4] 
       (.C(SCLK),
        .CE(cnt_sclk),
        .D(\cnt_sclk[4]_i_1_n_0 ),
        .Q(cnt_sclk_reg[4]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \cnt_sclk_reg[5] 
       (.C(SCLK),
        .CE(cnt_sclk),
        .D(\cnt_sclk[5]_i_2_n_0 ),
        .Q(cnt_sclk_reg[5]),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    cnvst_reg_i_1
       (.I0(m01_axis_aresetn),
        .O(SR));
  LUT2 #(
    .INIT(4'hE)) 
    cnvst_reg_i_2
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .O(cnvst_reg_i_2_n_0));
  FDSE cnvst_reg_reg
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\FSM_onehot_state_reg_n_0_[2] ),
        .Q(JA2),
        .S(SR));
  LUT3 #(
    .INIT(8'hBA)) 
    cs_reg_i_1
       (.I0(cs_reg),
        .I1(\FSM_onehot_state_reg_n_0_[2] ),
        .I2(JA4),
        .O(cs_reg_i_1_n_0));
  FDSE #(
    .IS_C_INVERTED(1'b1)) 
    cs_reg_reg
       (.C(SCLK),
        .CE(1'b1),
        .D(cs_reg_i_1_n_0),
        .Q(JA4),
        .S(SR));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \delay_reg[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[0] ),
        .O(\delay_reg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \delay_reg[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[1] ),
        .I2(\delay_reg_reg_n_0_[0] ),
        .O(\delay_reg[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \delay_reg[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[2] ),
        .I2(\delay_reg_reg_n_0_[1] ),
        .I3(\delay_reg_reg_n_0_[0] ),
        .O(\delay_reg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \delay_reg[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[3] ),
        .I2(\delay_reg_reg_n_0_[2] ),
        .I3(\delay_reg_reg_n_0_[0] ),
        .I4(\delay_reg_reg_n_0_[1] ),
        .O(\delay_reg[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \delay_reg[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[4] ),
        .I2(\delay_reg_reg_n_0_[3] ),
        .I3(\delay_reg_reg_n_0_[1] ),
        .I4(\delay_reg_reg_n_0_[0] ),
        .I5(\delay_reg_reg_n_0_[2] ),
        .O(\delay_reg[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h28)) 
    \delay_reg[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[5] ),
        .I2(\delay_reg[5]_i_2_n_0 ),
        .O(\delay_reg[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \delay_reg[5]_i_2 
       (.I0(\delay_reg_reg_n_0_[4] ),
        .I1(\delay_reg_reg_n_0_[2] ),
        .I2(\delay_reg_reg_n_0_[0] ),
        .I3(\delay_reg_reg_n_0_[1] ),
        .I4(\delay_reg_reg_n_0_[3] ),
        .O(\delay_reg[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \delay_reg[6]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[6] ),
        .I2(\delay_reg[7]_i_2_n_0 ),
        .O(\delay_reg[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \delay_reg[7]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[1] ),
        .I1(\delay_reg_reg_n_0_[7] ),
        .I2(\delay_reg_reg_n_0_[6] ),
        .I3(\delay_reg[7]_i_2_n_0 ),
        .O(\delay_reg[7]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \delay_reg[7]_i_2 
       (.I0(\delay_reg_reg_n_0_[5] ),
        .I1(\delay_reg_reg_n_0_[3] ),
        .I2(\delay_reg_reg_n_0_[1] ),
        .I3(\delay_reg_reg_n_0_[0] ),
        .I4(\delay_reg_reg_n_0_[2] ),
        .I5(\delay_reg_reg_n_0_[4] ),
        .O(\delay_reg[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \delay_reg_extra[0]_i_1 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[0] ),
        .O(\delay_reg_extra[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \delay_reg_extra[1]_i_1 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[1] ),
        .I2(\delay_reg_extra_reg_n_0_[0] ),
        .O(\delay_reg_extra[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \delay_reg_extra[2]_i_1 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[2] ),
        .I2(\delay_reg_extra_reg_n_0_[1] ),
        .I3(\delay_reg_extra_reg_n_0_[0] ),
        .O(\delay_reg_extra[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \delay_reg_extra[3]_i_1 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[3] ),
        .I2(\delay_reg_extra_reg_n_0_[2] ),
        .I3(\delay_reg_extra_reg_n_0_[0] ),
        .I4(\delay_reg_extra_reg_n_0_[1] ),
        .O(\delay_reg_extra[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \delay_reg_extra[4]_i_1 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[4] ),
        .I2(\delay_reg_extra_reg_n_0_[3] ),
        .I3(\delay_reg_extra_reg_n_0_[1] ),
        .I4(\delay_reg_extra_reg_n_0_[0] ),
        .I5(\delay_reg_extra_reg_n_0_[2] ),
        .O(\delay_reg_extra[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \delay_reg_extra[5]_i_1 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[5] ),
        .I2(\delay_reg_extra_reg_n_0_[4] ),
        .I3(\delay_reg_extra_reg_n_0_[2] ),
        .I4(\delay_reg_extra[5]_i_2_n_0 ),
        .I5(\delay_reg_extra_reg_n_0_[3] ),
        .O(\delay_reg_extra[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \delay_reg_extra[5]_i_2 
       (.I0(\delay_reg_extra_reg_n_0_[1] ),
        .I1(\delay_reg_extra_reg_n_0_[0] ),
        .O(\delay_reg_extra[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \delay_reg_extra[6]_i_1 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[6] ),
        .I2(\delay_reg_extra[7]_i_3_n_0 ),
        .O(\delay_reg_extra[6]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \delay_reg_extra[7]_i_1 
       (.I0(cs_reg),
        .I1(\FSM_onehot_state_reg_n_0_[1] ),
        .O(\delay_reg_extra[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \delay_reg_extra[7]_i_2 
       (.I0(cs_reg),
        .I1(\delay_reg_extra_reg_n_0_[7] ),
        .I2(\delay_reg_extra_reg_n_0_[6] ),
        .I3(\delay_reg_extra[7]_i_3_n_0 ),
        .O(\delay_reg_extra[7]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \delay_reg_extra[7]_i_3 
       (.I0(\delay_reg_extra_reg_n_0_[5] ),
        .I1(\delay_reg_extra_reg_n_0_[3] ),
        .I2(\delay_reg_extra_reg_n_0_[1] ),
        .I3(\delay_reg_extra_reg_n_0_[0] ),
        .I4(\delay_reg_extra_reg_n_0_[2] ),
        .I5(\delay_reg_extra_reg_n_0_[4] ),
        .O(\delay_reg_extra[7]_i_3_n_0 ));
  FDRE \delay_reg_extra_reg[0] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[0]_i_1_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[0] ),
        .R(SR));
  FDRE \delay_reg_extra_reg[1] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[1]_i_1_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[1] ),
        .R(SR));
  FDRE \delay_reg_extra_reg[2] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[2]_i_1_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[2] ),
        .R(SR));
  FDRE \delay_reg_extra_reg[3] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[3]_i_1_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[3] ),
        .R(SR));
  FDRE \delay_reg_extra_reg[4] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[4]_i_1_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[4] ),
        .R(SR));
  FDRE \delay_reg_extra_reg[5] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[5]_i_1_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[5] ),
        .R(SR));
  FDRE \delay_reg_extra_reg[6] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[6]_i_1_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[6] ),
        .R(SR));
  FDRE \delay_reg_extra_reg[7] 
       (.C(m01_axis_aclk),
        .CE(\delay_reg_extra[7]_i_1_n_0 ),
        .D(\delay_reg_extra[7]_i_2_n_0 ),
        .Q(\delay_reg_extra_reg_n_0_[7] ),
        .R(SR));
  FDRE \delay_reg_reg[0] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[0]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[0] ),
        .R(SR));
  FDRE \delay_reg_reg[1] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[1]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[1] ),
        .R(SR));
  FDRE \delay_reg_reg[2] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[2]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[2] ),
        .R(SR));
  FDRE \delay_reg_reg[3] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[3]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[3] ),
        .R(SR));
  FDRE \delay_reg_reg[4] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[4]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[4] ),
        .R(SR));
  FDRE \delay_reg_reg[5] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[5]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[5] ),
        .R(SR));
  FDRE \delay_reg_reg[6] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[6]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[6] ),
        .R(SR));
  FDRE \delay_reg_reg[7] 
       (.C(m01_axis_aclk),
        .CE(cnvst_reg_i_2_n_0),
        .D(\delay_reg[7]_i_1_n_0 ),
        .Q(\delay_reg_reg_n_0_[7] ),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \delay_spi_reg2[0]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[0]),
        .O(\delay_spi_reg2[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \delay_spi_reg2[1]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[1]),
        .I2(delay_spi_reg2[0]),
        .O(\delay_spi_reg2[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \delay_spi_reg2[2]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[2]),
        .I2(delay_spi_reg2[1]),
        .I3(delay_spi_reg2[0]),
        .O(\delay_spi_reg2[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h28888888)) 
    \delay_spi_reg2[3]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[3]),
        .I2(delay_spi_reg2[2]),
        .I3(delay_spi_reg2[0]),
        .I4(delay_spi_reg2[1]),
        .O(\delay_spi_reg2[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2888888888888888)) 
    \delay_spi_reg2[4]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[4]),
        .I2(delay_spi_reg2[3]),
        .I3(delay_spi_reg2[1]),
        .I4(delay_spi_reg2[0]),
        .I5(delay_spi_reg2[2]),
        .O(\delay_spi_reg2[4]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h28)) 
    \delay_spi_reg2[5]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[5]),
        .I2(\delay_spi_reg2[5]_i_2_n_0 ),
        .O(\delay_spi_reg2[5]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h80000000)) 
    \delay_spi_reg2[5]_i_2 
       (.I0(delay_spi_reg2[4]),
        .I1(delay_spi_reg2[2]),
        .I2(delay_spi_reg2[0]),
        .I3(delay_spi_reg2[1]),
        .I4(delay_spi_reg2[3]),
        .O(\delay_spi_reg2[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \delay_spi_reg2[6]_i_1 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[6]),
        .I2(\delay_spi_reg2[7]_i_4_n_0 ),
        .O(\delay_spi_reg2[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hEAAA)) 
    \delay_spi_reg2[7]_i_1 
       (.I0(cs_reg),
        .I1(\delay_spi_reg_reg_n_0_[1] ),
        .I2(spi_done1__3),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\delay_spi_reg2[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'h2888)) 
    \delay_spi_reg2[7]_i_2 
       (.I0(\FSM_onehot_state_reg_n_0_[2] ),
        .I1(delay_spi_reg2[7]),
        .I2(delay_spi_reg2[6]),
        .I3(\delay_spi_reg2[7]_i_4_n_0 ),
        .O(\delay_spi_reg2[7]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAA8)) 
    \delay_spi_reg2[7]_i_3 
       (.I0(cnt_sclk_reg[5]),
        .I1(cnt_sclk_reg[3]),
        .I2(cnt_sclk_reg[4]),
        .I3(cnt_sclk_reg[1]),
        .I4(cnt_sclk_reg[2]),
        .O(spi_done1__3));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \delay_spi_reg2[7]_i_4 
       (.I0(delay_spi_reg2[5]),
        .I1(delay_spi_reg2[3]),
        .I2(delay_spi_reg2[1]),
        .I3(delay_spi_reg2[0]),
        .I4(delay_spi_reg2[2]),
        .I5(delay_spi_reg2[4]),
        .O(\delay_spi_reg2[7]_i_4_n_0 ));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[0] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[0]_i_1_n_0 ),
        .Q(delay_spi_reg2[0]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[1] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[1]_i_1_n_0 ),
        .Q(delay_spi_reg2[1]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[2] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[2]_i_1_n_0 ),
        .Q(delay_spi_reg2[2]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[3] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[3]_i_1_n_0 ),
        .Q(delay_spi_reg2[3]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[4] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[4]_i_1_n_0 ),
        .Q(delay_spi_reg2[4]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[5] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[5]_i_1_n_0 ),
        .Q(delay_spi_reg2[5]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[6] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[6]_i_1_n_0 ),
        .Q(delay_spi_reg2[6]),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg2_reg[7] 
       (.C(SCLK),
        .CE(\delay_spi_reg2[7]_i_1_n_0 ),
        .D(\delay_spi_reg2[7]_i_2_n_0 ),
        .Q(delay_spi_reg2[7]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h45B0)) 
    \delay_spi_reg[0]_i_1 
       (.I0(cs_reg),
        .I1(\delay_spi_reg_reg_n_0_[1] ),
        .I2(\FSM_onehot_state_reg_n_0_[2] ),
        .I3(\delay_spi_reg_reg_n_0_[0] ),
        .O(\delay_spi_reg[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h7A30)) 
    \delay_spi_reg[1]_i_1 
       (.I0(\delay_spi_reg_reg_n_0_[0] ),
        .I1(cs_reg),
        .I2(\delay_spi_reg_reg_n_0_[1] ),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .O(\delay_spi_reg[1]_i_1_n_0 ));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg_reg[0] 
       (.C(SCLK),
        .CE(1'b1),
        .D(\delay_spi_reg[0]_i_1_n_0 ),
        .Q(\delay_spi_reg_reg_n_0_[0] ),
        .R(SR));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    \delay_spi_reg_reg[1] 
       (.C(SCLK),
        .CE(1'b1),
        .D(\delay_spi_reg[1]_i_1_n_0 ),
        .Q(\delay_spi_reg_reg_n_0_[1] ),
        .R(SR));
  LUT6 #(
    .INIT(64'hF333F377F000F000)) 
    m_valid_reg_i_1
       (.I0(cs_reg),
        .I1(m_valid_reg0__0),
        .I2(spi_done_reg_n_0),
        .I3(\FSM_onehot_state_reg_n_0_[2] ),
        .I4(\FSM_onehot_state_reg_n_0_[1] ),
        .I5(spi_valid),
        .O(m_valid_reg_i_1_n_0));
  LUT3 #(
    .INIT(8'h80)) 
    m_valid_reg_i_2
       (.I0(spi_valid),
        .I1(mf_s_ready_B),
        .I2(mf_s_ready_A),
        .O(m_valid_reg0__0));
  FDRE m_valid_reg_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(m_valid_reg_i_1_n_0),
        .Q(spi_valid),
        .R(SR));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sck_gen sclk_gen
       (.JA3(JA3),
        .JA3_0(SCLK_flag_reg_n_0),
        .SCLK(SCLK),
        .m01_axis_aclk(m01_axis_aclk));
  LUT6 #(
    .INIT(64'hF5F55555E0A00000)) 
    spi_done_i_1
       (.I0(cs_reg),
        .I1(\delay_spi_reg_reg_n_0_[1] ),
        .I2(spi_done0__5),
        .I3(spi_done1__3),
        .I4(\FSM_onehot_state_reg_n_0_[2] ),
        .I5(spi_done_reg_n_0),
        .O(spi_done_i_1_n_0));
  FDRE #(
    .IS_C_INVERTED(1'b1)) 
    spi_done_reg
       (.C(SCLK),
        .CE(1'b1),
        .D(spi_done_i_1_n_0),
        .Q(spi_done_reg_n_0),
        .R(SR));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer
   (fifo_ready_A,
    m01_axis_tvalid,
    m01_axis_tdata,
    SR,
    m01_axis_aclk,
    m01_axis_aresetn,
    pop,
    m01_axis_tvalid_0,
    flag_reg_0,
    m01_axis_tready);
  output fifo_ready_A;
  output m01_axis_tvalid;
  output [0:0]m01_axis_tdata;
  input [0:0]SR;
  input m01_axis_aclk;
  input m01_axis_aresetn;
  input pop;
  input [0:0]m01_axis_tvalid_0;
  input flag_reg_0;
  input m01_axis_tready;

  wire [0:0]SR;
  wire cnt_reg;
  wire \cnt_reg[3]_i_1_n_0 ;
  wire [3:1]cnt_reg_reg;
  wire \cnt_reg_reg_n_0_[0] ;
  wire fifo_ready_A;
  wire flag;
  wire flag_i_1_n_0;
  wire flag_reg_0;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire [0:0]m01_axis_tdata;
  wire m01_axis_tready;
  wire m01_axis_tvalid;
  wire [0:0]m01_axis_tvalid_0;
  wire [3:0]p_0_in;
  wire pop;
  wire ready_o_i_1_n_0;
  wire valid_o_i_1_n_0;

  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \cnt_reg[0]_i_1 
       (.I0(\cnt_reg_reg_n_0_[0] ),
        .O(p_0_in[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt_reg[1]_i_1 
       (.I0(\cnt_reg_reg_n_0_[0] ),
        .I1(cnt_reg_reg[1]),
        .O(p_0_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \cnt_reg[2]_i_1 
       (.I0(\cnt_reg_reg_n_0_[0] ),
        .I1(cnt_reg_reg[1]),
        .I2(cnt_reg_reg[2]),
        .O(p_0_in[2]));
  LUT5 #(
    .INIT(32'hA800FFFF)) 
    \cnt_reg[3]_i_1 
       (.I0(cnt_reg_reg[3]),
        .I1(cnt_reg_reg[2]),
        .I2(cnt_reg_reg[1]),
        .I3(flag),
        .I4(m01_axis_aresetn),
        .O(\cnt_reg[3]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \cnt_reg[3]_i_2 
       (.I0(flag),
        .I1(pop),
        .O(cnt_reg));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \cnt_reg[3]_i_3 
       (.I0(cnt_reg_reg[1]),
        .I1(\cnt_reg_reg_n_0_[0] ),
        .I2(cnt_reg_reg[2]),
        .I3(cnt_reg_reg[3]),
        .O(p_0_in[3]));
  FDRE \cnt_reg_reg[0] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in[0]),
        .Q(\cnt_reg_reg_n_0_[0] ),
        .R(\cnt_reg[3]_i_1_n_0 ));
  FDRE \cnt_reg_reg[1] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in[1]),
        .Q(cnt_reg_reg[1]),
        .R(\cnt_reg[3]_i_1_n_0 ));
  FDRE \cnt_reg_reg[2] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in[2]),
        .Q(cnt_reg_reg[2]),
        .R(\cnt_reg[3]_i_1_n_0 ));
  FDRE \cnt_reg_reg[3] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in[3]),
        .Q(cnt_reg_reg[3]),
        .R(\cnt_reg[3]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h1F001FFF)) 
    flag_i_1
       (.I0(cnt_reg_reg[1]),
        .I1(cnt_reg_reg[2]),
        .I2(cnt_reg_reg[3]),
        .I3(flag),
        .I4(flag_reg_0),
        .O(flag_i_1_n_0));
  FDRE flag_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_i_1_n_0),
        .Q(flag),
        .R(SR));
  LUT2 #(
    .INIT(4'h8)) 
    m01_axis_tvalid_INST_0
       (.I0(m01_axis_tdata),
        .I1(m01_axis_tvalid_0),
        .O(m01_axis_tvalid));
  LUT5 #(
    .INIT(32'h00088888)) 
    ready_o_i_1
       (.I0(m01_axis_aresetn),
        .I1(flag),
        .I2(cnt_reg_reg[1]),
        .I3(cnt_reg_reg[2]),
        .I4(cnt_reg_reg[3]),
        .O(ready_o_i_1_n_0));
  FDRE ready_o_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(ready_o_i_1_n_0),
        .Q(fifo_ready_A),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hF4F4F44444444444)) 
    valid_o_i_1
       (.I0(m01_axis_tready),
        .I1(m01_axis_tdata),
        .I2(cnt_reg_reg[3]),
        .I3(cnt_reg_reg[2]),
        .I4(cnt_reg_reg[1]),
        .I5(flag),
        .O(valid_o_i_1_n_0));
  FDRE valid_o_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(valid_o_i_1_n_0),
        .Q(m01_axis_tdata),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "data_analyzer" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer_0
   (fifo_ready_B,
    m01_axis_tdata,
    SR,
    m01_axis_aclk,
    m01_axis_aresetn,
    pop,
    flag_reg_0,
    m01_axis_tready);
  output fifo_ready_B;
  output [0:0]m01_axis_tdata;
  input [0:0]SR;
  input m01_axis_aclk;
  input m01_axis_aresetn;
  input pop;
  input flag_reg_0;
  input m01_axis_tready;

  wire [0:0]SR;
  wire cnt_reg;
  wire \cnt_reg[3]_i_1__0_n_0 ;
  wire [3:1]cnt_reg_reg;
  wire \cnt_reg_reg_n_0_[0] ;
  wire fifo_ready_B;
  wire flag;
  wire flag_i_1__0_n_0;
  wire flag_reg_0;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire [0:0]m01_axis_tdata;
  wire m01_axis_tready;
  wire [3:0]p_0_in__0;
  wire pop;
  wire ready_o_i_1__0_n_0;
  wire valid_o_i_1__0_n_0;

  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \cnt_reg[0]_i_1__0 
       (.I0(\cnt_reg_reg_n_0_[0] ),
        .O(p_0_in__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \cnt_reg[1]_i_1__0 
       (.I0(\cnt_reg_reg_n_0_[0] ),
        .I1(cnt_reg_reg[1]),
        .O(p_0_in__0[1]));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \cnt_reg[2]_i_1__0 
       (.I0(\cnt_reg_reg_n_0_[0] ),
        .I1(cnt_reg_reg[1]),
        .I2(cnt_reg_reg[2]),
        .O(p_0_in__0[2]));
  LUT5 #(
    .INIT(32'hA800FFFF)) 
    \cnt_reg[3]_i_1__0 
       (.I0(cnt_reg_reg[3]),
        .I1(cnt_reg_reg[2]),
        .I2(cnt_reg_reg[1]),
        .I3(flag),
        .I4(m01_axis_aresetn),
        .O(\cnt_reg[3]_i_1__0_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \cnt_reg[3]_i_2__0 
       (.I0(flag),
        .I1(pop),
        .O(cnt_reg));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \cnt_reg[3]_i_3__0 
       (.I0(cnt_reg_reg[1]),
        .I1(\cnt_reg_reg_n_0_[0] ),
        .I2(cnt_reg_reg[2]),
        .I3(cnt_reg_reg[3]),
        .O(p_0_in__0[3]));
  FDRE \cnt_reg_reg[0] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in__0[0]),
        .Q(\cnt_reg_reg_n_0_[0] ),
        .R(\cnt_reg[3]_i_1__0_n_0 ));
  FDRE \cnt_reg_reg[1] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in__0[1]),
        .Q(cnt_reg_reg[1]),
        .R(\cnt_reg[3]_i_1__0_n_0 ));
  FDRE \cnt_reg_reg[2] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in__0[2]),
        .Q(cnt_reg_reg[2]),
        .R(\cnt_reg[3]_i_1__0_n_0 ));
  FDRE \cnt_reg_reg[3] 
       (.C(m01_axis_aclk),
        .CE(cnt_reg),
        .D(p_0_in__0[3]),
        .Q(cnt_reg_reg[3]),
        .R(\cnt_reg[3]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'h1F001FFF)) 
    flag_i_1__0
       (.I0(cnt_reg_reg[1]),
        .I1(cnt_reg_reg[2]),
        .I2(cnt_reg_reg[3]),
        .I3(flag),
        .I4(flag_reg_0),
        .O(flag_i_1__0_n_0));
  FDRE flag_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_i_1__0_n_0),
        .Q(flag),
        .R(SR));
  LUT5 #(
    .INIT(32'h00088888)) 
    ready_o_i_1__0
       (.I0(m01_axis_aresetn),
        .I1(flag),
        .I2(cnt_reg_reg[1]),
        .I3(cnt_reg_reg[2]),
        .I4(cnt_reg_reg[3]),
        .O(ready_o_i_1__0_n_0));
  FDRE ready_o_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(ready_o_i_1__0_n_0),
        .Q(fifo_ready_B),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hF4F4F44444444444)) 
    valid_o_i_1__0
       (.I0(m01_axis_tready),
        .I1(m01_axis_tdata),
        .I2(cnt_reg_reg[3]),
        .I3(cnt_reg_reg[2]),
        .I4(cnt_reg_reg[1]),
        .I5(flag),
        .O(valid_o_i_1__0_n_0));
  FDRE valid_o_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(valid_o_i_1__0_n_0),
        .Q(m01_axis_tdata),
        .R(SR));
endmodule

(* CHECK_LICENSE_TYPE = "design_1_adc_0_3,adc_v1_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* X_CORE_INFO = "adc_v1_0,Vivado 2023.2.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (JA1,
    JA2,
    JA3,
    JA4,
    JA7,
    m01_axis_aclk,
    m01_axis_aresetn,
    m01_axis_tvalid,
    m01_axis_tdata,
    m01_axis_tstrb,
    m01_axis_tlast,
    m01_axis_tready);
  input JA1;
  output JA2;
  output JA3;
  output JA4;
  input JA7;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 M01_AXIS_CLK CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M01_AXIS_CLK, ASSOCIATED_BUSIF M01_AXIS, ASSOCIATED_RESET m01_axis_aresetn, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0" *) input m01_axis_aclk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 M01_AXIS_RST RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M01_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input m01_axis_aresetn;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TVALID" *) output m01_axis_tvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TDATA" *) output [31:0]m01_axis_tdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TSTRB" *) output [3:0]m01_axis_tstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TLAST" *) output m01_axis_tlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M01_AXIS TREADY" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M01_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 1e+08, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0" *) input m01_axis_tready;

  wire \<const0> ;
  wire \<const1> ;
  wire JA2;
  wire JA3;
  wire JA4;
  wire JA7;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire [1:0]\^m01_axis_tdata ;
  wire m01_axis_tready;
  wire m01_axis_tvalid;

  assign m01_axis_tdata[31] = \<const0> ;
  assign m01_axis_tdata[30] = \<const0> ;
  assign m01_axis_tdata[29] = \<const0> ;
  assign m01_axis_tdata[28] = \<const0> ;
  assign m01_axis_tdata[27] = \<const0> ;
  assign m01_axis_tdata[26] = \<const0> ;
  assign m01_axis_tdata[25] = \<const0> ;
  assign m01_axis_tdata[24] = \<const0> ;
  assign m01_axis_tdata[23] = \<const0> ;
  assign m01_axis_tdata[22] = \<const0> ;
  assign m01_axis_tdata[21] = \<const0> ;
  assign m01_axis_tdata[20] = \<const0> ;
  assign m01_axis_tdata[19] = \<const0> ;
  assign m01_axis_tdata[18] = \<const0> ;
  assign m01_axis_tdata[17] = \<const0> ;
  assign m01_axis_tdata[16] = \<const0> ;
  assign m01_axis_tdata[15] = \<const0> ;
  assign m01_axis_tdata[14] = \<const0> ;
  assign m01_axis_tdata[13] = \<const0> ;
  assign m01_axis_tdata[12] = \<const0> ;
  assign m01_axis_tdata[11] = \<const0> ;
  assign m01_axis_tdata[10] = \<const0> ;
  assign m01_axis_tdata[9] = \<const0> ;
  assign m01_axis_tdata[8] = \<const0> ;
  assign m01_axis_tdata[7] = \<const0> ;
  assign m01_axis_tdata[6] = \<const0> ;
  assign m01_axis_tdata[5] = \<const0> ;
  assign m01_axis_tdata[4] = \<const0> ;
  assign m01_axis_tdata[3] = \<const0> ;
  assign m01_axis_tdata[2] = \<const0> ;
  assign m01_axis_tdata[1:0] = \^m01_axis_tdata [1:0];
  assign m01_axis_tlast = \<const0> ;
  assign m01_axis_tstrb[3] = \<const1> ;
  assign m01_axis_tstrb[2] = \<const1> ;
  assign m01_axis_tstrb[1] = \<const1> ;
  assign m01_axis_tstrb[0] = \<const1> ;
  GND GND
       (.G(\<const0> ));
  VCC VCC
       (.P(\<const1> ));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_adc_v1_0 inst
       (.JA2(JA2),
        .JA3(JA3),
        .JA4(JA4),
        .JA7(JA7),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .m01_axis_tdata(\^m01_axis_tdata ),
        .m01_axis_tready(m01_axis_tready),
        .m01_axis_tvalid(m01_axis_tvalid));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx
   (pop,
    wr_odd_circle_reg_0,
    SR,
    m01_axis_aclk,
    mf_m_valid_A,
    fifo_ready_A);
  output pop;
  output wr_odd_circle_reg_0;
  input [0:0]SR;
  input m01_axis_aclk;
  input mf_m_valid_A;
  input fifo_ready_A;

  wire [0:0]SR;
  wire fifo_ready_A;
  wire m01_axis_aclk;
  wire mf_m_valid_A;
  wire pop;
  wire push;
  wire rd_odd_circle_i_1_n_0;
  wire rd_odd_circle_reg_n_0;
  wire \rd_pointer[0]_i_1_n_0 ;
  wire \rd_pointer[1]_i_1__0_n_0 ;
  wire \rd_pointer[2]_i_1_n_0 ;
  wire \rd_pointer[3]_i_2__0_n_0 ;
  wire \rd_pointer[3]_i_3_n_0 ;
  wire [3:0]rd_pointer__0;
  wire wr_odd_circle;
  wire wr_odd_circle_i_1_n_0;
  wire wr_odd_circle_reg_0;
  wire wr_odd_circle_reg_n_0;
  wire [3:0]wr_pointer;
  wire \wr_pointer[0]_i_1_n_0 ;
  wire \wr_pointer[1]_i_1__0_n_0 ;
  wire \wr_pointer[2]_i_1_n_0 ;
  wire \wr_pointer[3]_i_2__0_n_0 ;

  LUT6 #(
    .INIT(64'hEFFFFFFF10000000)) 
    rd_odd_circle_i_1
       (.I0(rd_pointer__0[2]),
        .I1(rd_pointer__0[1]),
        .I2(rd_pointer__0[3]),
        .I3(rd_pointer__0[0]),
        .I4(pop),
        .I5(rd_odd_circle_reg_n_0),
        .O(rd_odd_circle_i_1_n_0));
  FDRE rd_odd_circle_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(rd_odd_circle_i_1_n_0),
        .Q(rd_odd_circle_reg_n_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_pointer[0]_i_1 
       (.I0(rd_pointer__0[0]),
        .O(\rd_pointer[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h5A52)) 
    \rd_pointer[1]_i_1__0 
       (.I0(rd_pointer__0[0]),
        .I1(rd_pointer__0[3]),
        .I2(rd_pointer__0[1]),
        .I3(rd_pointer__0[2]),
        .O(\rd_pointer[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rd_pointer[2]_i_1 
       (.I0(rd_pointer__0[0]),
        .I1(rd_pointer__0[1]),
        .I2(rd_pointer__0[2]),
        .O(\rd_pointer[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFF00000000)) 
    \rd_pointer[3]_i_1 
       (.I0(rd_odd_circle_reg_n_0),
        .I1(wr_odd_circle_reg_n_0),
        .I2(wr_pointer[3]),
        .I3(rd_pointer__0[3]),
        .I4(\rd_pointer[3]_i_3_n_0 ),
        .I5(fifo_ready_A),
        .O(pop));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'h6CC4)) 
    \rd_pointer[3]_i_2__0 
       (.I0(rd_pointer__0[0]),
        .I1(rd_pointer__0[3]),
        .I2(rd_pointer__0[1]),
        .I3(rd_pointer__0[2]),
        .O(\rd_pointer[3]_i_2__0_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \rd_pointer[3]_i_3 
       (.I0(wr_pointer[0]),
        .I1(rd_pointer__0[0]),
        .I2(rd_pointer__0[2]),
        .I3(wr_pointer[2]),
        .I4(rd_pointer__0[1]),
        .I5(wr_pointer[1]),
        .O(\rd_pointer[3]_i_3_n_0 ));
  FDRE \rd_pointer_reg[0] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[0]_i_1_n_0 ),
        .Q(rd_pointer__0[0]),
        .R(SR));
  FDRE \rd_pointer_reg[1] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[1]_i_1__0_n_0 ),
        .Q(rd_pointer__0[1]),
        .R(SR));
  FDRE \rd_pointer_reg[2] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[2]_i_1_n_0 ),
        .Q(rd_pointer__0[2]),
        .R(SR));
  FDRE \rd_pointer_reg[3] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[3]_i_2__0_n_0 ),
        .Q(rd_pointer__0[3]),
        .R(SR));
  LUT4 #(
    .INIT(16'h7F80)) 
    wr_odd_circle_i_1
       (.I0(wr_odd_circle),
        .I1(wr_odd_circle_reg_0),
        .I2(mf_m_valid_A),
        .I3(wr_odd_circle_reg_n_0),
        .O(wr_odd_circle_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h1000)) 
    wr_odd_circle_i_2__0
       (.I0(wr_pointer[2]),
        .I1(wr_pointer[1]),
        .I2(wr_pointer[3]),
        .I3(wr_pointer[0]),
        .O(wr_odd_circle));
  FDRE wr_odd_circle_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(wr_odd_circle_i_1_n_0),
        .Q(wr_odd_circle_reg_n_0),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_pointer[0]_i_1 
       (.I0(wr_pointer[0]),
        .O(\wr_pointer[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h5A52)) 
    \wr_pointer[1]_i_1__0 
       (.I0(wr_pointer[0]),
        .I1(wr_pointer[3]),
        .I2(wr_pointer[1]),
        .I3(wr_pointer[2]),
        .O(\wr_pointer[1]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \wr_pointer[2]_i_1 
       (.I0(wr_pointer[0]),
        .I1(wr_pointer[1]),
        .I2(wr_pointer[2]),
        .O(\wr_pointer[2]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_pointer[3]_i_1 
       (.I0(wr_odd_circle_reg_0),
        .I1(mf_m_valid_A),
        .O(push));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h6CC4)) 
    \wr_pointer[3]_i_2__0 
       (.I0(wr_pointer[0]),
        .I1(wr_pointer[3]),
        .I2(wr_pointer[1]),
        .I3(wr_pointer[2]),
        .O(\wr_pointer[3]_i_2__0_n_0 ));
  LUT5 #(
    .INIT(32'h9FFFFF9F)) 
    \wr_pointer[3]_i_3 
       (.I0(wr_odd_circle_reg_n_0),
        .I1(rd_odd_circle_reg_n_0),
        .I2(\rd_pointer[3]_i_3_n_0 ),
        .I3(rd_pointer__0[3]),
        .I4(wr_pointer[3]),
        .O(wr_odd_circle_reg_0));
  FDRE \wr_pointer_reg[0] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[0]_i_1_n_0 ),
        .Q(wr_pointer[0]),
        .R(SR));
  FDRE \wr_pointer_reg[1] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[1]_i_1__0_n_0 ),
        .Q(wr_pointer[1]),
        .R(SR));
  FDRE \wr_pointer_reg[2] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[2]_i_1_n_0 ),
        .Q(wr_pointer[2]),
        .R(SR));
  FDRE \wr_pointer_reg[3] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[3]_i_2__0_n_0 ),
        .Q(wr_pointer[3]),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "fifo_rx" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx_1
   (pop,
    wr_odd_circle_reg_0,
    SR,
    m01_axis_aclk,
    mf_m_valid_B,
    fifo_ready_B);
  output pop;
  output wr_odd_circle_reg_0;
  input [0:0]SR;
  input m01_axis_aclk;
  input mf_m_valid_B;
  input fifo_ready_B;

  wire [0:0]SR;
  wire fifo_ready_B;
  wire m01_axis_aclk;
  wire mf_m_valid_B;
  wire pop;
  wire push;
  wire rd_odd_circle_i_1__0_n_0;
  wire rd_odd_circle_reg_n_0;
  wire \rd_pointer[0]_i_1__0_n_0 ;
  wire \rd_pointer[1]_i_1_n_0 ;
  wire \rd_pointer[2]_i_1__0_n_0 ;
  wire \rd_pointer[3]_i_2_n_0 ;
  wire \rd_pointer[3]_i_3__0_n_0 ;
  wire [3:0]rd_pointer__0;
  wire wr_odd_circle;
  wire wr_odd_circle_i_1__0_n_0;
  wire wr_odd_circle_reg_0;
  wire wr_odd_circle_reg_n_0;
  wire [3:0]wr_pointer;
  wire \wr_pointer[0]_i_1__0_n_0 ;
  wire \wr_pointer[1]_i_1_n_0 ;
  wire \wr_pointer[2]_i_1__0_n_0 ;
  wire \wr_pointer[3]_i_2_n_0 ;

  LUT6 #(
    .INIT(64'hEFFFFFFF10000000)) 
    rd_odd_circle_i_1__0
       (.I0(rd_pointer__0[2]),
        .I1(rd_pointer__0[1]),
        .I2(rd_pointer__0[3]),
        .I3(rd_pointer__0[0]),
        .I4(pop),
        .I5(rd_odd_circle_reg_n_0),
        .O(rd_odd_circle_i_1__0_n_0));
  FDRE rd_odd_circle_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(rd_odd_circle_i_1__0_n_0),
        .Q(rd_odd_circle_reg_n_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rd_pointer[0]_i_1__0 
       (.I0(rd_pointer__0[0]),
        .O(\rd_pointer[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h5A52)) 
    \rd_pointer[1]_i_1 
       (.I0(rd_pointer__0[0]),
        .I1(rd_pointer__0[3]),
        .I2(rd_pointer__0[1]),
        .I3(rd_pointer__0[2]),
        .O(\rd_pointer[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \rd_pointer[2]_i_1__0 
       (.I0(rd_pointer__0[0]),
        .I1(rd_pointer__0[1]),
        .I2(rd_pointer__0[2]),
        .O(\rd_pointer[2]_i_1__0_n_0 ));
  LUT6 #(
    .INIT(64'h6FF6FFFF00000000)) 
    \rd_pointer[3]_i_1__0 
       (.I0(rd_odd_circle_reg_n_0),
        .I1(wr_odd_circle_reg_n_0),
        .I2(wr_pointer[3]),
        .I3(rd_pointer__0[3]),
        .I4(\rd_pointer[3]_i_3__0_n_0 ),
        .I5(fifo_ready_B),
        .O(pop));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT4 #(
    .INIT(16'h6CC4)) 
    \rd_pointer[3]_i_2 
       (.I0(rd_pointer__0[0]),
        .I1(rd_pointer__0[3]),
        .I2(rd_pointer__0[1]),
        .I3(rd_pointer__0[2]),
        .O(\rd_pointer[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h9009000000009009)) 
    \rd_pointer[3]_i_3__0 
       (.I0(wr_pointer[0]),
        .I1(rd_pointer__0[0]),
        .I2(rd_pointer__0[2]),
        .I3(wr_pointer[2]),
        .I4(rd_pointer__0[1]),
        .I5(wr_pointer[1]),
        .O(\rd_pointer[3]_i_3__0_n_0 ));
  FDRE \rd_pointer_reg[0] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[0]_i_1__0_n_0 ),
        .Q(rd_pointer__0[0]),
        .R(SR));
  FDRE \rd_pointer_reg[1] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[1]_i_1_n_0 ),
        .Q(rd_pointer__0[1]),
        .R(SR));
  FDRE \rd_pointer_reg[2] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[2]_i_1__0_n_0 ),
        .Q(rd_pointer__0[2]),
        .R(SR));
  FDRE \rd_pointer_reg[3] 
       (.C(m01_axis_aclk),
        .CE(pop),
        .D(\rd_pointer[3]_i_2_n_0 ),
        .Q(rd_pointer__0[3]),
        .R(SR));
  LUT4 #(
    .INIT(16'h7F80)) 
    wr_odd_circle_i_1__0
       (.I0(wr_odd_circle),
        .I1(wr_odd_circle_reg_0),
        .I2(mf_m_valid_B),
        .I3(wr_odd_circle_reg_n_0),
        .O(wr_odd_circle_i_1__0_n_0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT4 #(
    .INIT(16'h1000)) 
    wr_odd_circle_i_2
       (.I0(wr_pointer[2]),
        .I1(wr_pointer[1]),
        .I2(wr_pointer[3]),
        .I3(wr_pointer[0]),
        .O(wr_odd_circle));
  FDRE wr_odd_circle_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(wr_odd_circle_i_1__0_n_0),
        .Q(wr_odd_circle_reg_n_0),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    \wr_pointer[0]_i_1__0 
       (.I0(wr_pointer[0]),
        .O(\wr_pointer[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h5A52)) 
    \wr_pointer[1]_i_1 
       (.I0(wr_pointer[0]),
        .I1(wr_pointer[3]),
        .I2(wr_pointer[1]),
        .I3(wr_pointer[2]),
        .O(\wr_pointer[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \wr_pointer[2]_i_1__0 
       (.I0(wr_pointer[0]),
        .I1(wr_pointer[1]),
        .I2(wr_pointer[2]),
        .O(\wr_pointer[2]_i_1__0_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \wr_pointer[3]_i_1__0 
       (.I0(wr_odd_circle_reg_0),
        .I1(mf_m_valid_B),
        .O(push));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT4 #(
    .INIT(16'h6CC4)) 
    \wr_pointer[3]_i_2 
       (.I0(wr_pointer[0]),
        .I1(wr_pointer[3]),
        .I2(wr_pointer[1]),
        .I3(wr_pointer[2]),
        .O(\wr_pointer[3]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h9FFFFF9F)) 
    \wr_pointer[3]_i_3__0 
       (.I0(wr_odd_circle_reg_n_0),
        .I1(rd_odd_circle_reg_n_0),
        .I2(\rd_pointer[3]_i_3__0_n_0 ),
        .I3(rd_pointer__0[3]),
        .I4(wr_pointer[3]),
        .O(wr_odd_circle_reg_0));
  FDRE \wr_pointer_reg[0] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[0]_i_1__0_n_0 ),
        .Q(wr_pointer[0]),
        .R(SR));
  FDRE \wr_pointer_reg[1] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[1]_i_1_n_0 ),
        .Q(wr_pointer[1]),
        .R(SR));
  FDRE \wr_pointer_reg[2] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[2]_i_1__0_n_0 ),
        .Q(wr_pointer[2]),
        .R(SR));
  FDRE \wr_pointer_reg[3] 
       (.C(m01_axis_aclk),
        .CE(push),
        .D(\wr_pointer[3]_i_2_n_0 ),
        .Q(wr_pointer[3]),
        .R(SR));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter
   (mf_s_ready_A,
    mf_m_valid_A,
    SR,
    m01_axis_aclk,
    spi_valid,
    m01_axis_aresetn,
    m_valid_reg_0);
  output mf_s_ready_A;
  output mf_m_valid_A;
  input [0:0]SR;
  input m01_axis_aclk;
  input spi_valid;
  input m01_axis_aresetn;
  input m_valid_reg_0;

  wire [0:0]SR;
  wire flag_0;
  wire flag_0_i_1__0_n_0;
  wire flag_1_i_1_n_0;
  wire flag_1_reg_n_0;
  wire flag_2;
  wire flag_2_i_1_n_0;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire m_valid_i_1_n_0;
  wire m_valid_reg_0;
  wire mf_m_valid_A;
  wire mf_s_ready_A;
  wire s_ready_i_1__0_n_0;
  wire spi_valid;
  wire state;
  wire \state[0]_i_1_n_0 ;

  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    flag_0_i_1__0
       (.I0(state),
        .I1(spi_valid),
        .I2(flag_0),
        .O(flag_0_i_1__0_n_0));
  FDRE flag_0_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_0_i_1__0_n_0),
        .Q(flag_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    flag_1_i_1
       (.I0(flag_0),
        .I1(spi_valid),
        .I2(state),
        .I3(flag_1_reg_n_0),
        .O(flag_1_i_1_n_0));
  FDRE flag_1_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_1_i_1_n_0),
        .Q(flag_1_reg_n_0),
        .R(SR));
  LUT5 #(
    .INIT(32'h0000E200)) 
    flag_2_i_1
       (.I0(flag_2),
        .I1(spi_valid),
        .I2(flag_1_reg_n_0),
        .I3(m01_axis_aresetn),
        .I4(state),
        .O(flag_2_i_1_n_0));
  FDRE flag_2_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_2_i_1_n_0),
        .Q(flag_2),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hAA08)) 
    m_valid_i_1
       (.I0(m01_axis_aresetn),
        .I1(mf_m_valid_A),
        .I2(m_valid_reg_0),
        .I3(state),
        .O(m_valid_i_1_n_0));
  FDRE m_valid_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(m_valid_i_1_n_0),
        .Q(mf_m_valid_A),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT1 #(
    .INIT(2'h1)) 
    s_ready_i_1__0
       (.I0(state),
        .O(s_ready_i_1__0_n_0));
  FDRE s_ready_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(s_ready_i_1__0_n_0),
        .Q(mf_s_ready_A),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    \state[0]_i_1 
       (.I0(state),
        .I1(flag_2),
        .I2(flag_1_reg_n_0),
        .I3(flag_0),
        .O(\state[0]_i_1_n_0 ));
  FDRE \state_reg[0] 
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(\state[0]_i_1_n_0 ),
        .Q(state),
        .R(SR));
endmodule

(* ORIG_REF_NAME = "median_filter" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter_2
   (mf_s_ready_B,
    mf_m_valid_B,
    SR,
    m01_axis_aclk,
    spi_valid,
    m01_axis_aresetn,
    m_valid_reg_0);
  output mf_s_ready_B;
  output mf_m_valid_B;
  input [0:0]SR;
  input m01_axis_aclk;
  input spi_valid;
  input m01_axis_aresetn;
  input m_valid_reg_0;

  wire [0:0]SR;
  wire flag_0;
  wire flag_0_i_1_n_0;
  wire flag_1_i_1__0_n_0;
  wire flag_1_reg_n_0;
  wire flag_2;
  wire flag_2_i_1__0_n_0;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire m_valid_i_1__0_n_0;
  wire m_valid_reg_0;
  wire mf_m_valid_B;
  wire mf_s_ready_B;
  wire s_ready_i_1_n_0;
  wire spi_valid;
  wire state;
  wire \state[0]_i_1__0_n_0 ;

  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'hF4)) 
    flag_0_i_1
       (.I0(state),
        .I1(spi_valid),
        .I2(flag_0),
        .O(flag_0_i_1_n_0));
  FDRE flag_0_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_0_i_1_n_0),
        .Q(flag_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'hFB08)) 
    flag_1_i_1__0
       (.I0(flag_0),
        .I1(spi_valid),
        .I2(state),
        .I3(flag_1_reg_n_0),
        .O(flag_1_i_1__0_n_0));
  FDRE flag_1_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_1_i_1__0_n_0),
        .Q(flag_1_reg_n_0),
        .R(SR));
  LUT5 #(
    .INIT(32'h0000E200)) 
    flag_2_i_1__0
       (.I0(flag_2),
        .I1(spi_valid),
        .I2(flag_1_reg_n_0),
        .I3(m01_axis_aresetn),
        .I4(state),
        .O(flag_2_i_1__0_n_0));
  FDRE flag_2_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(flag_2_i_1__0_n_0),
        .Q(flag_2),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hAA08)) 
    m_valid_i_1__0
       (.I0(m01_axis_aresetn),
        .I1(mf_m_valid_B),
        .I2(m_valid_reg_0),
        .I3(state),
        .O(m_valid_i_1__0_n_0));
  FDRE m_valid_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(m_valid_i_1__0_n_0),
        .Q(mf_m_valid_B),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT1 #(
    .INIT(2'h1)) 
    s_ready_i_1
       (.I0(state),
        .O(s_ready_i_1_n_0));
  FDRE s_ready_reg
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(s_ready_i_1_n_0),
        .Q(mf_s_ready_B),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h4000)) 
    \state[0]_i_1__0 
       (.I0(state),
        .I1(flag_2),
        .I2(flag_1_reg_n_0),
        .I3(flag_0),
        .O(\state[0]_i_1__0_n_0 ));
  FDRE \state_reg[0] 
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(\state[0]_i_1__0_n_0 ),
        .Q(state),
        .R(SR));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sck_gen
   (SCLK,
    JA3,
    m01_axis_aclk,
    JA3_0);
  output SCLK;
  output JA3;
  input m01_axis_aclk;
  input JA3_0;

  wire JA3;
  wire JA3_0;
  wire SCLK;
  wire m01_axis_aclk;
  wire \sck_cnt_reg[0]_i_1_n_0 ;

  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h8)) 
    JA3_INST_0
       (.I0(JA3_0),
        .I1(SCLK),
        .O(JA3));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \sck_cnt_reg[0]_i_1 
       (.I0(SCLK),
        .O(\sck_cnt_reg[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sck_cnt_reg_reg[0] 
       (.C(m01_axis_aclk),
        .CE(1'b1),
        .D(\sck_cnt_reg[0]_i_1_n_0 ),
        .Q(SCLK),
        .R(1'b0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_temp_wrapper
   (JA2,
    m01_axis_tdata,
    JA3,
    m01_axis_tvalid,
    JA4,
    m01_axis_aresetn,
    m01_axis_aclk,
    JA7,
    m01_axis_tready);
  output JA2;
  output [1:0]m01_axis_tdata;
  output JA3;
  output m01_axis_tvalid;
  output JA4;
  input m01_axis_aresetn;
  input m01_axis_aclk;
  input JA7;
  input m01_axis_tready;

  wire JA2;
  wire JA3;
  wire JA4;
  wire JA7;
  wire m01_axis_aclk;
  wire m01_axis_aresetn;
  wire [1:0]m01_axis_tdata;
  wire m01_axis_tready;
  wire m01_axis_tvalid;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_comm_sys inst
       (.JA2(JA2),
        .JA3(JA3),
        .JA4(JA4),
        .JA7(JA7),
        .m01_axis_aclk(m01_axis_aclk),
        .m01_axis_aresetn(m01_axis_aresetn),
        .m01_axis_tdata(m01_axis_tdata),
        .m01_axis_tready(m01_axis_tready),
        .m01_axis_tvalid(m01_axis_tvalid));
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
