// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
// Date        : Fri Aug 22 15:16:33 2025
// Host        : DESKTOP-JUTT43E running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_adc_0_3_stub.v
// Design      : design_1_adc_0_3
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "adc_v1_0,Vivado 2023.2.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(JA1, JA2, JA3, JA4, JA7, m01_axis_aclk, 
  m01_axis_aresetn, m01_axis_tvalid, m01_axis_tdata, m01_axis_tstrb, m01_axis_tlast, 
  m01_axis_tready)
/* synthesis syn_black_box black_box_pad_pin="JA1,JA2,JA3,JA4,JA7,m01_axis_aresetn,m01_axis_tvalid,m01_axis_tdata[31:0],m01_axis_tstrb[3:0],m01_axis_tlast,m01_axis_tready" */
/* synthesis syn_force_seq_prim="m01_axis_aclk" */;
  input JA1;
  output JA2;
  output JA3;
  output JA4;
  input JA7;
  input m01_axis_aclk /* synthesis syn_isclock = 1 */;
  input m01_axis_aresetn;
  output m01_axis_tvalid;
  output [31:0]m01_axis_tdata;
  output [3:0]m01_axis_tstrb;
  output m01_axis_tlast;
  input m01_axis_tready;
endmodule
