-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
-- Date        : Fri Aug 22 12:49:15 2025
-- Host        : DESKTOP-JUTT43E running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_adc_0_3_sim_netlist.vhdl
-- Design      : design_1_adc_0_3
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer is
  port (
    flag : out STD_LOGIC;
    fifo_ready_A : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m01_axis_tdata : out STD_LOGIC_VECTOR ( 0 to 0 );
    m01_axis_aresetn : in STD_LOGIC;
    flag_reg_0 : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    ready_o_reg_0 : in STD_LOGIC;
    pop : in STD_LOGIC;
    m01_axis_tready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer is
  signal \^q\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal cnt_reg : STD_LOGIC;
  signal \cnt_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \^flag\ : STD_LOGIC;
  signal \^m01_axis_tdata\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_0_in : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal sum : STD_LOGIC;
  signal valid_o_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt_reg[0]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \cnt_reg[1]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \cnt_reg[2]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \cnt_reg[3]_i_3\ : label is "soft_lutpair13";
begin
  Q(2 downto 0) <= \^q\(2 downto 0);
  flag <= \^flag\;
  m01_axis_tdata(0) <= \^m01_axis_tdata\(0);
\cnt_reg[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \cnt_reg_reg_n_0_[0]\,
      O => p_0_in(0)
    );
\cnt_reg[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \cnt_reg_reg_n_0_[0]\,
      I1 => \^q\(0),
      O => p_0_in(1)
    );
\cnt_reg[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \cnt_reg_reg_n_0_[0]\,
      I1 => \^q\(0),
      I2 => \^q\(1),
      O => p_0_in(2)
    );
\cnt_reg[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEAAAAA"
    )
        port map (
      I0 => m01_axis_aresetn,
      I1 => \^q\(2),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => \^flag\,
      O => sum
    );
\cnt_reg[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^flag\,
      I1 => pop,
      O => cnt_reg
    );
\cnt_reg[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^q\(0),
      I1 => \cnt_reg_reg_n_0_[0]\,
      I2 => \^q\(1),
      I3 => \^q\(2),
      O => p_0_in(3)
    );
\cnt_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => p_0_in(0),
      Q => \cnt_reg_reg_n_0_[0]\,
      R => sum
    );
\cnt_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => p_0_in(1),
      Q => \^q\(0),
      R => sum
    );
\cnt_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => p_0_in(2),
      Q => \^q\(1),
      R => sum
    );
\cnt_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => p_0_in(3),
      Q => \^q\(2),
      R => sum
    );
flag_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => flag_reg_0,
      Q => \^flag\,
      R => m01_axis_aresetn
    );
ready_o_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => ready_o_reg_0,
      Q => fifo_ready_A,
      R => '0'
    );
valid_o_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F4F4F44444444444"
    )
        port map (
      I0 => m01_axis_tready,
      I1 => \^m01_axis_tdata\(0),
      I2 => \^q\(2),
      I3 => \^q\(1),
      I4 => \^q\(0),
      I5 => \^flag\,
      O => valid_o_i_1_n_0
    );
valid_o_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => valid_o_i_1_n_0,
      Q => \^m01_axis_tdata\(0),
      R => m01_axis_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer_0 is
  port (
    flag : out STD_LOGIC;
    fifo_ready_B : out STD_LOGIC;
    Q : out STD_LOGIC_VECTOR ( 2 downto 0 );
    m01_axis_tdata : out STD_LOGIC_VECTOR ( 0 to 0 );
    m01_axis_aresetn : in STD_LOGIC;
    flag_reg_0 : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    ready_o_reg_0 : in STD_LOGIC;
    pop : in STD_LOGIC;
    m01_axis_tready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer_0 : entity is "data_analyzer";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer_0 is
  signal \^q\ : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal cnt_reg : STD_LOGIC;
  signal \cnt_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \^flag\ : STD_LOGIC;
  signal \^m01_axis_tdata\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \p_0_in__0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal sum : STD_LOGIC;
  signal \valid_o_i_1__0_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \cnt_reg[0]_i_1__0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \cnt_reg[1]_i_1__0\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \cnt_reg[2]_i_1__0\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \cnt_reg[3]_i_3__0\ : label is "soft_lutpair15";
begin
  Q(2 downto 0) <= \^q\(2 downto 0);
  flag <= \^flag\;
  m01_axis_tdata(0) <= \^m01_axis_tdata\(0);
\cnt_reg[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \cnt_reg_reg_n_0_[0]\,
      O => \p_0_in__0\(0)
    );
\cnt_reg[1]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \cnt_reg_reg_n_0_[0]\,
      I1 => \^q\(0),
      O => \p_0_in__0\(1)
    );
\cnt_reg[2]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \cnt_reg_reg_n_0_[0]\,
      I1 => \^q\(0),
      I2 => \^q\(1),
      O => \p_0_in__0\(2)
    );
\cnt_reg[3]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEEAAAAA"
    )
        port map (
      I0 => m01_axis_aresetn,
      I1 => \^q\(2),
      I2 => \^q\(1),
      I3 => \^q\(0),
      I4 => \^flag\,
      O => sum
    );
\cnt_reg[3]_i_2__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^flag\,
      I1 => pop,
      O => cnt_reg
    );
\cnt_reg[3]_i_3__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => \^q\(0),
      I1 => \cnt_reg_reg_n_0_[0]\,
      I2 => \^q\(1),
      I3 => \^q\(2),
      O => \p_0_in__0\(3)
    );
\cnt_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => \p_0_in__0\(0),
      Q => \cnt_reg_reg_n_0_[0]\,
      R => sum
    );
\cnt_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => \p_0_in__0\(1),
      Q => \^q\(0),
      R => sum
    );
\cnt_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => \p_0_in__0\(2),
      Q => \^q\(1),
      R => sum
    );
\cnt_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnt_reg,
      D => \p_0_in__0\(3),
      Q => \^q\(2),
      R => sum
    );
flag_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => flag_reg_0,
      Q => \^flag\,
      R => m01_axis_aresetn
    );
ready_o_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => ready_o_reg_0,
      Q => fifo_ready_B,
      R => '0'
    );
\valid_o_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F4F4F44444444444"
    )
        port map (
      I0 => m01_axis_tready,
      I1 => \^m01_axis_tdata\(0),
      I2 => \^q\(2),
      I3 => \^q\(1),
      I4 => \^q\(0),
      I5 => \^flag\,
      O => \valid_o_i_1__0_n_0\
    );
valid_o_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \valid_o_i_1__0_n_0\,
      Q => \^m01_axis_tdata\(0),
      R => m01_axis_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx is
  port (
    \rd_pointer__0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    pop : out STD_LOGIC;
    rd_odd_circle_reg_0 : out STD_LOGIC;
    wr_odd_circle_reg_0 : out STD_LOGIC;
    wr_odd_circle_reg_1 : out STD_LOGIC;
    wr_odd_circle : out STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    rd_odd_circle_reg_1 : in STD_LOGIC;
    wr_odd_circle_reg_2 : in STD_LOGIC;
    mf_m_valid_A : in STD_LOGIC;
    fifo_ready_A : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx is
  signal \^pop\ : STD_LOGIC;
  signal push : STD_LOGIC;
  signal \^rd_odd_circle_reg_0\ : STD_LOGIC;
  signal \rd_pointer[0]_i_1_n_0\ : STD_LOGIC;
  signal \rd_pointer[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[2]_i_1_n_0\ : STD_LOGIC;
  signal \rd_pointer[3]_i_2__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[3]_i_3_n_0\ : STD_LOGIC;
  signal \^rd_pointer__0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^wr_odd_circle_reg_0\ : STD_LOGIC;
  signal \^wr_odd_circle_reg_1\ : STD_LOGIC;
  signal wr_pointer : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \wr_pointer[0]_i_1_n_0\ : STD_LOGIC;
  signal \wr_pointer[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[2]_i_1_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_2__0_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \rd_pointer[0]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rd_pointer[1]_i_1__0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \rd_pointer[2]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rd_pointer[3]_i_2__0\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \wr_odd_circle_i_2__0\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \wr_pointer[1]_i_1__0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \wr_pointer[2]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \wr_pointer[3]_i_2__0\ : label is "soft_lutpair17";
begin
  pop <= \^pop\;
  rd_odd_circle_reg_0 <= \^rd_odd_circle_reg_0\;
  \rd_pointer__0\(3 downto 0) <= \^rd_pointer__0\(3 downto 0);
  wr_odd_circle_reg_0 <= \^wr_odd_circle_reg_0\;
  wr_odd_circle_reg_1 <= \^wr_odd_circle_reg_1\;
rd_odd_circle_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => rd_odd_circle_reg_1,
      Q => \^rd_odd_circle_reg_0\,
      R => m01_axis_aresetn
    );
\rd_pointer[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      O => \rd_pointer[0]_i_1_n_0\
    );
\rd_pointer[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5A52"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      I1 => \^rd_pointer__0\(3),
      I2 => \^rd_pointer__0\(1),
      I3 => \^rd_pointer__0\(2),
      O => \rd_pointer[1]_i_1__0_n_0\
    );
\rd_pointer[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      I1 => \^rd_pointer__0\(1),
      I2 => \^rd_pointer__0\(2),
      O => \rd_pointer[2]_i_1_n_0\
    );
\rd_pointer[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFF00000000"
    )
        port map (
      I0 => \^rd_odd_circle_reg_0\,
      I1 => \^wr_odd_circle_reg_0\,
      I2 => wr_pointer(3),
      I3 => \^rd_pointer__0\(3),
      I4 => \rd_pointer[3]_i_3_n_0\,
      I5 => fifo_ready_A,
      O => \^pop\
    );
\rd_pointer[3]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6CC4"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      I1 => \^rd_pointer__0\(3),
      I2 => \^rd_pointer__0\(1),
      I3 => \^rd_pointer__0\(2),
      O => \rd_pointer[3]_i_2__0_n_0\
    );
\rd_pointer[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => \^rd_pointer__0\(0),
      I2 => \^rd_pointer__0\(2),
      I3 => wr_pointer(2),
      I4 => \^rd_pointer__0\(1),
      I5 => wr_pointer(1),
      O => \rd_pointer[3]_i_3_n_0\
    );
\rd_pointer_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[0]_i_1_n_0\,
      Q => \^rd_pointer__0\(0),
      R => m01_axis_aresetn
    );
\rd_pointer_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[1]_i_1__0_n_0\,
      Q => \^rd_pointer__0\(1),
      R => m01_axis_aresetn
    );
\rd_pointer_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[2]_i_1_n_0\,
      Q => \^rd_pointer__0\(2),
      R => m01_axis_aresetn
    );
\rd_pointer_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[3]_i_2__0_n_0\,
      Q => \^rd_pointer__0\(3),
      R => m01_axis_aresetn
    );
\wr_odd_circle_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1000"
    )
        port map (
      I0 => wr_pointer(2),
      I1 => wr_pointer(1),
      I2 => wr_pointer(3),
      I3 => wr_pointer(0),
      O => wr_odd_circle
    );
wr_odd_circle_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => wr_odd_circle_reg_2,
      Q => \^wr_odd_circle_reg_0\,
      R => m01_axis_aresetn
    );
\wr_pointer[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wr_pointer(0),
      O => \wr_pointer[0]_i_1_n_0\
    );
\wr_pointer[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5A52"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => wr_pointer(3),
      I2 => wr_pointer(1),
      I3 => wr_pointer(2),
      O => \wr_pointer[1]_i_1__0_n_0\
    );
\wr_pointer[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => wr_pointer(1),
      I2 => wr_pointer(2),
      O => \wr_pointer[2]_i_1_n_0\
    );
\wr_pointer[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^wr_odd_circle_reg_1\,
      I1 => mf_m_valid_A,
      O => push
    );
\wr_pointer[3]_i_2__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6CC4"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => wr_pointer(3),
      I2 => wr_pointer(1),
      I3 => wr_pointer(2),
      O => \wr_pointer[3]_i_2__0_n_0\
    );
\wr_pointer[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9FFFFF9F"
    )
        port map (
      I0 => \^wr_odd_circle_reg_0\,
      I1 => \^rd_odd_circle_reg_0\,
      I2 => \rd_pointer[3]_i_3_n_0\,
      I3 => \^rd_pointer__0\(3),
      I4 => wr_pointer(3),
      O => \^wr_odd_circle_reg_1\
    );
\wr_pointer_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[0]_i_1_n_0\,
      Q => wr_pointer(0),
      R => m01_axis_aresetn
    );
\wr_pointer_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[1]_i_1__0_n_0\,
      Q => wr_pointer(1),
      R => m01_axis_aresetn
    );
\wr_pointer_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[2]_i_1_n_0\,
      Q => wr_pointer(2),
      R => m01_axis_aresetn
    );
\wr_pointer_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[3]_i_2__0_n_0\,
      Q => wr_pointer(3),
      R => m01_axis_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx_1 is
  port (
    \rd_pointer__0\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    pop : out STD_LOGIC;
    rd_odd_circle_reg_0 : out STD_LOGIC;
    wr_odd_circle_reg_0 : out STD_LOGIC;
    wr_odd_circle_reg_1 : out STD_LOGIC;
    wr_odd_circle : out STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    rd_odd_circle_reg_1 : in STD_LOGIC;
    wr_odd_circle_reg_2 : in STD_LOGIC;
    mf_m_valid_B : in STD_LOGIC;
    fifo_ready_B : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx_1 : entity is "fifo_rx";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx_1;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx_1 is
  signal \^pop\ : STD_LOGIC;
  signal push : STD_LOGIC;
  signal \^rd_odd_circle_reg_0\ : STD_LOGIC;
  signal \rd_pointer[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[1]_i_1_n_0\ : STD_LOGIC;
  signal \rd_pointer[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \rd_pointer[3]_i_2_n_0\ : STD_LOGIC;
  signal \rd_pointer[3]_i_3__0_n_0\ : STD_LOGIC;
  signal \^rd_pointer__0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^wr_odd_circle_reg_0\ : STD_LOGIC;
  signal \^wr_odd_circle_reg_1\ : STD_LOGIC;
  signal wr_pointer : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \wr_pointer[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[1]_i_1_n_0\ : STD_LOGIC;
  signal \wr_pointer[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \wr_pointer[3]_i_2_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \rd_pointer[0]_i_1__0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \rd_pointer[1]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \rd_pointer[2]_i_1__0\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \rd_pointer[3]_i_2\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of wr_odd_circle_i_2 : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \wr_pointer[1]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \wr_pointer[2]_i_1__0\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \wr_pointer[3]_i_2\ : label is "soft_lutpair21";
begin
  pop <= \^pop\;
  rd_odd_circle_reg_0 <= \^rd_odd_circle_reg_0\;
  \rd_pointer__0\(3 downto 0) <= \^rd_pointer__0\(3 downto 0);
  wr_odd_circle_reg_0 <= \^wr_odd_circle_reg_0\;
  wr_odd_circle_reg_1 <= \^wr_odd_circle_reg_1\;
rd_odd_circle_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => rd_odd_circle_reg_1,
      Q => \^rd_odd_circle_reg_0\,
      R => m01_axis_aresetn
    );
\rd_pointer[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      O => \rd_pointer[0]_i_1__0_n_0\
    );
\rd_pointer[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5A52"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      I1 => \^rd_pointer__0\(3),
      I2 => \^rd_pointer__0\(1),
      I3 => \^rd_pointer__0\(2),
      O => \rd_pointer[1]_i_1_n_0\
    );
\rd_pointer[2]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      I1 => \^rd_pointer__0\(1),
      I2 => \^rd_pointer__0\(2),
      O => \rd_pointer[2]_i_1__0_n_0\
    );
\rd_pointer[3]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6FF6FFFF00000000"
    )
        port map (
      I0 => \^rd_odd_circle_reg_0\,
      I1 => \^wr_odd_circle_reg_0\,
      I2 => wr_pointer(3),
      I3 => \^rd_pointer__0\(3),
      I4 => \rd_pointer[3]_i_3__0_n_0\,
      I5 => fifo_ready_B,
      O => \^pop\
    );
\rd_pointer[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6CC4"
    )
        port map (
      I0 => \^rd_pointer__0\(0),
      I1 => \^rd_pointer__0\(3),
      I2 => \^rd_pointer__0\(1),
      I3 => \^rd_pointer__0\(2),
      O => \rd_pointer[3]_i_2_n_0\
    );
\rd_pointer[3]_i_3__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009000000009009"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => \^rd_pointer__0\(0),
      I2 => \^rd_pointer__0\(2),
      I3 => wr_pointer(2),
      I4 => \^rd_pointer__0\(1),
      I5 => wr_pointer(1),
      O => \rd_pointer[3]_i_3__0_n_0\
    );
\rd_pointer_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[0]_i_1__0_n_0\,
      Q => \^rd_pointer__0\(0),
      R => m01_axis_aresetn
    );
\rd_pointer_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[1]_i_1_n_0\,
      Q => \^rd_pointer__0\(1),
      R => m01_axis_aresetn
    );
\rd_pointer_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[2]_i_1__0_n_0\,
      Q => \^rd_pointer__0\(2),
      R => m01_axis_aresetn
    );
\rd_pointer_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \^pop\,
      D => \rd_pointer[3]_i_2_n_0\,
      Q => \^rd_pointer__0\(3),
      R => m01_axis_aresetn
    );
wr_odd_circle_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1000"
    )
        port map (
      I0 => wr_pointer(2),
      I1 => wr_pointer(1),
      I2 => wr_pointer(3),
      I3 => wr_pointer(0),
      O => wr_odd_circle
    );
wr_odd_circle_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => wr_odd_circle_reg_2,
      Q => \^wr_odd_circle_reg_0\,
      R => m01_axis_aresetn
    );
\wr_pointer[0]_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => wr_pointer(0),
      O => \wr_pointer[0]_i_1__0_n_0\
    );
\wr_pointer[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5A52"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => wr_pointer(3),
      I2 => wr_pointer(1),
      I3 => wr_pointer(2),
      O => \wr_pointer[1]_i_1_n_0\
    );
\wr_pointer[2]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => wr_pointer(1),
      I2 => wr_pointer(2),
      O => \wr_pointer[2]_i_1__0_n_0\
    );
\wr_pointer[3]_i_1__0\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^wr_odd_circle_reg_1\,
      I1 => mf_m_valid_B,
      O => push
    );
\wr_pointer[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6CC4"
    )
        port map (
      I0 => wr_pointer(0),
      I1 => wr_pointer(3),
      I2 => wr_pointer(1),
      I3 => wr_pointer(2),
      O => \wr_pointer[3]_i_2_n_0\
    );
\wr_pointer[3]_i_3__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9FFFFF9F"
    )
        port map (
      I0 => \^wr_odd_circle_reg_0\,
      I1 => \^rd_odd_circle_reg_0\,
      I2 => \rd_pointer[3]_i_3__0_n_0\,
      I3 => \^rd_pointer__0\(3),
      I4 => wr_pointer(3),
      O => \^wr_odd_circle_reg_1\
    );
\wr_pointer_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[0]_i_1__0_n_0\,
      Q => wr_pointer(0),
      R => m01_axis_aresetn
    );
\wr_pointer_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[1]_i_1_n_0\,
      Q => wr_pointer(1),
      R => m01_axis_aresetn
    );
\wr_pointer_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[2]_i_1__0_n_0\,
      Q => wr_pointer(2),
      R => m01_axis_aresetn
    );
\wr_pointer_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => push,
      D => \wr_pointer[3]_i_2_n_0\,
      Q => wr_pointer(3),
      R => m01_axis_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter is
  port (
    mf_s_ready_A : out STD_LOGIC;
    flag_0 : out STD_LOGIC;
    flag_1_reg_0 : out STD_LOGIC;
    flag_2 : out STD_LOGIC;
    state : out STD_LOGIC;
    mf_m_valid_A : out STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    flag_0_reg_0 : in STD_LOGIC;
    flag_1_reg_1 : in STD_LOGIC;
    \state_reg[0]_0\ : in STD_LOGIC;
    spi_valid : in STD_LOGIC;
    m_valid_reg_0 : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter is
  signal \^flag_1_reg_0\ : STD_LOGIC;
  signal \^flag_2\ : STD_LOGIC;
  signal flag_2_i_1_n_0 : STD_LOGIC;
  signal m_valid_i_1_n_0 : STD_LOGIC;
  signal \^mf_m_valid_a\ : STD_LOGIC;
  signal \s_ready_i_1__0_n_0\ : STD_LOGIC;
  signal \^state\ : STD_LOGIC;
begin
  flag_1_reg_0 <= \^flag_1_reg_0\;
  flag_2 <= \^flag_2\;
  mf_m_valid_A <= \^mf_m_valid_a\;
  state <= \^state\;
flag_0_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => flag_0_reg_0,
      Q => flag_0,
      R => m01_axis_aresetn
    );
flag_1_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => flag_1_reg_1,
      Q => \^flag_1_reg_0\,
      R => m01_axis_aresetn
    );
flag_2_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \^flag_2\,
      I1 => spi_valid,
      I2 => \^flag_1_reg_0\,
      I3 => \^state\,
      I4 => m01_axis_aresetn,
      O => flag_2_i_1_n_0
    );
flag_2_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => flag_2_i_1_n_0,
      Q => \^flag_2\,
      R => '0'
    );
m_valid_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00F2"
    )
        port map (
      I0 => \^mf_m_valid_a\,
      I1 => m_valid_reg_0,
      I2 => \^state\,
      I3 => m01_axis_aresetn,
      O => m_valid_i_1_n_0
    );
m_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => m_valid_i_1_n_0,
      Q => \^mf_m_valid_a\,
      R => '0'
    );
\s_ready_i_1__0\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^state\,
      O => \s_ready_i_1__0_n_0\
    );
s_ready_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \s_ready_i_1__0_n_0\,
      Q => mf_s_ready_A,
      R => m01_axis_aresetn
    );
\state_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \state_reg[0]_0\,
      Q => \^state\,
      R => m01_axis_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter_2 is
  port (
    mf_s_ready_B : out STD_LOGIC;
    flag_0 : out STD_LOGIC;
    flag_1_reg_0 : out STD_LOGIC;
    flag_2 : out STD_LOGIC;
    state : out STD_LOGIC;
    mf_m_valid_B : out STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    flag_0_reg_0 : in STD_LOGIC;
    flag_1_reg_1 : in STD_LOGIC;
    \state_reg[0]_0\ : in STD_LOGIC;
    spi_valid : in STD_LOGIC;
    m_valid_reg_0 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter_2 : entity is "median_filter";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter_2;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter_2 is
  signal \^flag_1_reg_0\ : STD_LOGIC;
  signal \^flag_2\ : STD_LOGIC;
  signal \flag_2_i_1__0_n_0\ : STD_LOGIC;
  signal \m_valid_i_1__0_n_0\ : STD_LOGIC;
  signal \^mf_m_valid_b\ : STD_LOGIC;
  signal s_ready_i_1_n_0 : STD_LOGIC;
  signal \^state\ : STD_LOGIC;
begin
  flag_1_reg_0 <= \^flag_1_reg_0\;
  flag_2 <= \^flag_2\;
  mf_m_valid_B <= \^mf_m_valid_b\;
  state <= \^state\;
flag_0_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => flag_0_reg_0,
      Q => flag_0,
      R => m01_axis_aresetn
    );
flag_1_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => flag_1_reg_1,
      Q => \^flag_1_reg_0\,
      R => m01_axis_aresetn
    );
\flag_2_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000000E2"
    )
        port map (
      I0 => \^flag_2\,
      I1 => spi_valid,
      I2 => \^flag_1_reg_0\,
      I3 => \^state\,
      I4 => m01_axis_aresetn,
      O => \flag_2_i_1__0_n_0\
    );
flag_2_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \flag_2_i_1__0_n_0\,
      Q => \^flag_2\,
      R => '0'
    );
\m_valid_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00F2"
    )
        port map (
      I0 => \^mf_m_valid_b\,
      I1 => m_valid_reg_0,
      I2 => \^state\,
      I3 => m01_axis_aresetn,
      O => \m_valid_i_1__0_n_0\
    );
m_valid_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \m_valid_i_1__0_n_0\,
      Q => \^mf_m_valid_b\,
      R => '0'
    );
s_ready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^state\,
      O => s_ready_i_1_n_0
    );
s_ready_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => s_ready_i_1_n_0,
      Q => mf_s_ready_B,
      R => m01_axis_aresetn
    );
\state_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \state_reg[0]_0\,
      Q => \^state\,
      R => m01_axis_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sck_gen is
  port (
    SCLK : out STD_LOGIC;
    JA3 : out STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    JA3_0 : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sck_gen;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sck_gen is
  signal \^sclk\ : STD_LOGIC;
  signal \sck_cnt_reg[0]_i_1_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of JA3_INST_0 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \sck_cnt_reg[0]_i_1\ : label is "soft_lutpair0";
begin
  SCLK <= \^sclk\;
JA3_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => JA3_0,
      I1 => \^sclk\,
      O => JA3
    );
\sck_cnt_reg[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^sclk\,
      O => \sck_cnt_reg[0]_i_1_n_0\
    );
\sck_cnt_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \sck_cnt_reg[0]_i_1_n_0\,
      Q => \^sclk\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_core_spi is
  port (
    JA2 : out STD_LOGIC;
    \FSM_onehot_state_reg[2]_0\ : out STD_LOGIC;
    spi_done_reg_0 : out STD_LOGIC;
    spi_valid : out STD_LOGIC;
    SCLK_flag_reg_0 : out STD_LOGIC;
    JA4 : out STD_LOGIC;
    cs_reg : out STD_LOGIC;
    \FSM_onehot_state_reg[1]_0\ : out STD_LOGIC;
    \m_valid_reg0__0\ : out STD_LOGIC;
    \spi_done0__5\ : out STD_LOGIC;
    \spi_done1__3\ : out STD_LOGIC;
    \delay_spi_reg_reg[1]_0\ : out STD_LOGIC;
    JA3 : out STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    JA7 : in STD_LOGIC;
    spi_done_reg_1 : in STD_LOGIC;
    m_valid_reg_reg_0 : in STD_LOGIC;
    SCLK_flag_reg_1 : in STD_LOGIC;
    cs_reg_reg_0 : in STD_LOGIC;
    mf_s_ready_B : in STD_LOGIC;
    mf_s_ready_A : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_core_spi;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_core_spi is
  signal \FSM_onehot_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_2_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_3_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_4_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[2]_i_5_n_0\ : STD_LOGIC;
  signal \^fsm_onehot_state_reg[1]_0\ : STD_LOGIC;
  signal \^fsm_onehot_state_reg[2]_0\ : STD_LOGIC;
  signal SCLK : STD_LOGIC;
  signal \^sclk_flag_reg_0\ : STD_LOGIC;
  signal busy_reg : STD_LOGIC;
  signal cnt_sclk : STD_LOGIC;
  signal \cnt_sclk[0]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_sclk[1]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_sclk[2]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_sclk[3]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_sclk[4]_i_1_n_0\ : STD_LOGIC;
  signal \cnt_sclk[5]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_sclk[5]_i_4_n_0\ : STD_LOGIC;
  signal cnt_sclk_reg : STD_LOGIC_VECTOR ( 5 downto 1 );
  signal \cnt_sclk_reg_n_0_[0]\ : STD_LOGIC;
  signal cnvst_reg_i_1_n_0 : STD_LOGIC;
  signal \^cs_reg\ : STD_LOGIC;
  signal \delay_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[2]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[3]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[5]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[5]_i_2_n_0\ : STD_LOGIC;
  signal \delay_reg[6]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[0]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[1]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[2]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[3]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[4]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[5]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[5]_i_2_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[6]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[7]_i_1_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[7]_i_2_n_0\ : STD_LOGIC;
  signal \delay_reg_extra[7]_i_3_n_0\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[0]\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[1]\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[2]\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[3]\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[4]\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[5]\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[6]\ : STD_LOGIC;
  signal \delay_reg_extra_reg_n_0_[7]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[1]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[2]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[3]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[4]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[5]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[6]\ : STD_LOGIC;
  signal \delay_reg_reg_n_0_[7]\ : STD_LOGIC;
  signal delay_spi_reg2 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \delay_spi_reg2[0]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[1]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[2]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[3]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[4]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[5]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[5]_i_2_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[6]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[7]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[7]_i_2_n_0\ : STD_LOGIC;
  signal \delay_spi_reg2[7]_i_4_n_0\ : STD_LOGIC;
  signal \delay_spi_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \delay_spi_reg[1]_i_1_n_0\ : STD_LOGIC;
  signal \^delay_spi_reg_reg[1]_0\ : STD_LOGIC;
  signal \delay_spi_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \^spi_done0__5\ : STD_LOGIC;
  signal \^spi_done1__3\ : STD_LOGIC;
  signal \^spi_done_reg_0\ : STD_LOGIC;
  signal \^spi_valid\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_state[2]_i_4\ : label is "soft_lutpair3";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "IDLE:001,CNV_INIT:010,SPI_FRAME:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "IDLE:001,CNV_INIT:010,SPI_FRAME:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "IDLE:001,CNV_INIT:010,SPI_FRAME:100,";
  attribute SOFT_HLUTNM of \cnt_sclk[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \cnt_sclk[3]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \delay_reg[0]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \delay_reg[1]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \delay_reg[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \delay_reg[3]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \delay_reg[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \delay_reg[7]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \delay_reg_extra[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \delay_reg_extra[1]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \delay_reg_extra[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \delay_reg_extra[3]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \delay_reg_extra[5]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \delay_reg_extra[6]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \delay_reg_extra[7]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \delay_spi_reg2[0]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \delay_spi_reg2[1]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \delay_spi_reg2[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \delay_spi_reg2[3]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \delay_spi_reg2[6]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \delay_spi_reg2[7]_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \delay_spi_reg[0]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \delay_spi_reg[1]_i_1\ : label is "soft_lutpair9";
begin
  \FSM_onehot_state_reg[1]_0\ <= \^fsm_onehot_state_reg[1]_0\;
  \FSM_onehot_state_reg[2]_0\ <= \^fsm_onehot_state_reg[2]_0\;
  SCLK_flag_reg_0 <= \^sclk_flag_reg_0\;
  cs_reg <= \^cs_reg\;
  \delay_spi_reg_reg[1]_0\ <= \^delay_spi_reg_reg[1]_0\;
  \spi_done0__5\ <= \^spi_done0__5\;
  \spi_done1__3\ <= \^spi_done1__3\;
  spi_done_reg_0 <= \^spi_done_reg_0\;
  spi_valid <= \^spi_valid\;
\FSM_onehot_state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF00FA22"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \FSM_onehot_state[2]_i_2_n_0\,
      I2 => \^spi_done_reg_0\,
      I3 => \^fsm_onehot_state_reg[2]_0\,
      I4 => \FSM_onehot_state[2]_i_3_n_0\,
      O => \FSM_onehot_state[0]_i_1_n_0\
    );
\FSM_onehot_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAFFFAAAAA888"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \FSM_onehot_state[2]_i_2_n_0\,
      I2 => \^spi_done_reg_0\,
      I3 => \^fsm_onehot_state_reg[2]_0\,
      I4 => \FSM_onehot_state[2]_i_3_n_0\,
      I5 => \^fsm_onehot_state_reg[1]_0\,
      O => \FSM_onehot_state[1]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAABF8080"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \^cs_reg\,
      I2 => \FSM_onehot_state[2]_i_2_n_0\,
      I3 => \^spi_done_reg_0\,
      I4 => \^fsm_onehot_state_reg[2]_0\,
      I5 => \FSM_onehot_state[2]_i_3_n_0\,
      O => \FSM_onehot_state[2]_i_1_n_0\
    );
\FSM_onehot_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000055555554"
    )
        port map (
      I0 => \^spi_done_reg_0\,
      I1 => \delay_reg_extra_reg_n_0_[4]\,
      I2 => \FSM_onehot_state[2]_i_4_n_0\,
      I3 => \delay_reg_extra_reg_n_0_[5]\,
      I4 => \delay_reg_extra_reg_n_0_[6]\,
      I5 => busy_reg,
      O => \FSM_onehot_state[2]_i_2_n_0\
    );
\FSM_onehot_state[2]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55540000"
    )
        port map (
      I0 => busy_reg,
      I1 => \delay_reg_reg_n_0_[4]\,
      I2 => \delay_reg_reg_n_0_[3]\,
      I3 => \FSM_onehot_state[2]_i_5_n_0\,
      I4 => \^fsm_onehot_state_reg[1]_0\,
      O => \FSM_onehot_state[2]_i_3_n_0\
    );
\FSM_onehot_state[2]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FEEEAAAA"
    )
        port map (
      I0 => \delay_reg_extra_reg_n_0_[7]\,
      I1 => \delay_reg_extra_reg_n_0_[2]\,
      I2 => \delay_reg_extra_reg_n_0_[0]\,
      I3 => \delay_reg_extra_reg_n_0_[1]\,
      I4 => \delay_reg_extra_reg_n_0_[3]\,
      O => \FSM_onehot_state[2]_i_4_n_0\
    );
\FSM_onehot_state[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFEEEEEEE"
    )
        port map (
      I0 => \delay_reg_reg_n_0_[6]\,
      I1 => \delay_reg_reg_n_0_[5]\,
      I2 => \delay_reg_reg_n_0_[1]\,
      I3 => \delay_reg_reg_n_0_[0]\,
      I4 => \delay_reg_reg_n_0_[2]\,
      I5 => \delay_reg_reg_n_0_[7]\,
      O => \FSM_onehot_state[2]_i_5_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \FSM_onehot_state[0]_i_1_n_0\,
      Q => \^cs_reg\,
      S => m01_axis_aresetn
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \FSM_onehot_state[1]_i_1_n_0\,
      Q => \^fsm_onehot_state_reg[1]_0\,
      R => m01_axis_aresetn
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => m01_axis_aclk,
      CE => '1',
      D => \FSM_onehot_state[2]_i_1_n_0\,
      Q => \^fsm_onehot_state_reg[2]_0\,
      R => m01_axis_aresetn
    );
SCLK_flag_reg: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => '1',
      D => SCLK_flag_reg_1,
      Q => \^sclk_flag_reg_0\,
      R => m01_axis_aresetn
    );
busy_reg_reg: unisim.vcomponents.FDSE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => JA7,
      Q => busy_reg,
      S => m01_axis_aresetn
    );
\cnt_sclk[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000155555555"
    )
        port map (
      I0 => \cnt_sclk_reg_n_0_[0]\,
      I1 => cnt_sclk_reg(2),
      I2 => cnt_sclk_reg(1),
      I3 => cnt_sclk_reg(4),
      I4 => cnt_sclk_reg(3),
      I5 => cnt_sclk_reg(5),
      O => \cnt_sclk[0]_i_1_n_0\
    );
\cnt_sclk[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000025A5A5A5A"
    )
        port map (
      I0 => \cnt_sclk_reg_n_0_[0]\,
      I1 => cnt_sclk_reg(2),
      I2 => cnt_sclk_reg(1),
      I3 => cnt_sclk_reg(4),
      I4 => cnt_sclk_reg(3),
      I5 => cnt_sclk_reg(5),
      O => \cnt_sclk[1]_i_1_n_0\
    );
\cnt_sclk[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"006C"
    )
        port map (
      I0 => \cnt_sclk_reg_n_0_[0]\,
      I1 => cnt_sclk_reg(2),
      I2 => cnt_sclk_reg(1),
      I3 => cnt_sclk_reg(5),
      O => \cnt_sclk[2]_i_1_n_0\
    );
\cnt_sclk[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00007F80"
    )
        port map (
      I0 => \cnt_sclk_reg_n_0_[0]\,
      I1 => cnt_sclk_reg(2),
      I2 => cnt_sclk_reg(1),
      I3 => cnt_sclk_reg(3),
      I4 => cnt_sclk_reg(5),
      O => \cnt_sclk[3]_i_1_n_0\
    );
\cnt_sclk[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000007F80FF00"
    )
        port map (
      I0 => \cnt_sclk_reg_n_0_[0]\,
      I1 => cnt_sclk_reg(2),
      I2 => cnt_sclk_reg(1),
      I3 => cnt_sclk_reg(4),
      I4 => cnt_sclk_reg(3),
      I5 => cnt_sclk_reg(5),
      O => \cnt_sclk[4]_i_1_n_0\
    );
\cnt_sclk[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8A00"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => \^spi_done0__5\,
      I2 => \^spi_done1__3\,
      I3 => \^delay_spi_reg_reg[1]_0\,
      O => cnt_sclk
    );
\cnt_sclk[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000380000000"
    )
        port map (
      I0 => \cnt_sclk_reg_n_0_[0]\,
      I1 => cnt_sclk_reg(2),
      I2 => cnt_sclk_reg(1),
      I3 => cnt_sclk_reg(4),
      I4 => cnt_sclk_reg(3),
      I5 => cnt_sclk_reg(5),
      O => \cnt_sclk[5]_i_2_n_0\
    );
\cnt_sclk[5]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => delay_spi_reg2(2),
      I1 => delay_spi_reg2(3),
      I2 => delay_spi_reg2(1),
      I3 => \cnt_sclk[5]_i_4_n_0\,
      O => \^spi_done0__5\
    );
\cnt_sclk[5]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => delay_spi_reg2(5),
      I1 => delay_spi_reg2(4),
      I2 => delay_spi_reg2(7),
      I3 => delay_spi_reg2(6),
      O => \cnt_sclk[5]_i_4_n_0\
    );
\cnt_sclk_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => cnt_sclk,
      D => \cnt_sclk[0]_i_1_n_0\,
      Q => \cnt_sclk_reg_n_0_[0]\,
      R => m01_axis_aresetn
    );
\cnt_sclk_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => cnt_sclk,
      D => \cnt_sclk[1]_i_1_n_0\,
      Q => cnt_sclk_reg(1),
      R => m01_axis_aresetn
    );
\cnt_sclk_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => cnt_sclk,
      D => \cnt_sclk[2]_i_1_n_0\,
      Q => cnt_sclk_reg(2),
      R => m01_axis_aresetn
    );
\cnt_sclk_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => cnt_sclk,
      D => \cnt_sclk[3]_i_1_n_0\,
      Q => cnt_sclk_reg(3),
      R => m01_axis_aresetn
    );
\cnt_sclk_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => cnt_sclk,
      D => \cnt_sclk[4]_i_1_n_0\,
      Q => cnt_sclk_reg(4),
      R => m01_axis_aresetn
    );
\cnt_sclk_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => cnt_sclk,
      D => \cnt_sclk[5]_i_2_n_0\,
      Q => cnt_sclk_reg(5),
      R => m01_axis_aresetn
    );
cnvst_reg_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \^fsm_onehot_state_reg[2]_0\,
      O => cnvst_reg_i_1_n_0
    );
cnvst_reg_reg: unisim.vcomponents.FDSE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \^fsm_onehot_state_reg[2]_0\,
      Q => JA2,
      S => m01_axis_aresetn
    );
cs_reg_reg: unisim.vcomponents.FDSE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => '1',
      D => cs_reg_reg_0,
      Q => JA4,
      S => m01_axis_aresetn
    );
\delay_reg[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[0]\,
      O => \delay_reg[0]_i_1_n_0\
    );
\delay_reg[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[1]\,
      I2 => \delay_reg_reg_n_0_[0]\,
      O => \delay_reg[1]_i_1_n_0\
    );
\delay_reg[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[2]\,
      I2 => \delay_reg_reg_n_0_[1]\,
      I3 => \delay_reg_reg_n_0_[0]\,
      O => \delay_reg[2]_i_1_n_0\
    );
\delay_reg[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[3]\,
      I2 => \delay_reg_reg_n_0_[2]\,
      I3 => \delay_reg_reg_n_0_[0]\,
      I4 => \delay_reg_reg_n_0_[1]\,
      O => \delay_reg[3]_i_1_n_0\
    );
\delay_reg[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[4]\,
      I2 => \delay_reg_reg_n_0_[3]\,
      I3 => \delay_reg_reg_n_0_[1]\,
      I4 => \delay_reg_reg_n_0_[0]\,
      I5 => \delay_reg_reg_n_0_[2]\,
      O => \delay_reg[4]_i_1_n_0\
    );
\delay_reg[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[5]\,
      I2 => \delay_reg[5]_i_2_n_0\,
      O => \delay_reg[5]_i_1_n_0\
    );
\delay_reg[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \delay_reg_reg_n_0_[4]\,
      I1 => \delay_reg_reg_n_0_[2]\,
      I2 => \delay_reg_reg_n_0_[0]\,
      I3 => \delay_reg_reg_n_0_[1]\,
      I4 => \delay_reg_reg_n_0_[3]\,
      O => \delay_reg[5]_i_2_n_0\
    );
\delay_reg[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[6]\,
      I2 => \delay_reg[7]_i_2_n_0\,
      O => \delay_reg[6]_i_1_n_0\
    );
\delay_reg[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[1]_0\,
      I1 => \delay_reg_reg_n_0_[7]\,
      I2 => \delay_reg_reg_n_0_[6]\,
      I3 => \delay_reg[7]_i_2_n_0\,
      O => \delay_reg[7]_i_1_n_0\
    );
\delay_reg[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \delay_reg_reg_n_0_[5]\,
      I1 => \delay_reg_reg_n_0_[3]\,
      I2 => \delay_reg_reg_n_0_[1]\,
      I3 => \delay_reg_reg_n_0_[0]\,
      I4 => \delay_reg_reg_n_0_[2]\,
      I5 => \delay_reg_reg_n_0_[4]\,
      O => \delay_reg[7]_i_2_n_0\
    );
\delay_reg_extra[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[0]\,
      O => \delay_reg_extra[0]_i_1_n_0\
    );
\delay_reg_extra[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[1]\,
      I2 => \delay_reg_extra_reg_n_0_[0]\,
      O => \delay_reg_extra[1]_i_1_n_0\
    );
\delay_reg_extra[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[2]\,
      I2 => \delay_reg_extra_reg_n_0_[1]\,
      I3 => \delay_reg_extra_reg_n_0_[0]\,
      O => \delay_reg_extra[2]_i_1_n_0\
    );
\delay_reg_extra[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[3]\,
      I2 => \delay_reg_extra_reg_n_0_[2]\,
      I3 => \delay_reg_extra_reg_n_0_[0]\,
      I4 => \delay_reg_extra_reg_n_0_[1]\,
      O => \delay_reg_extra[3]_i_1_n_0\
    );
\delay_reg_extra[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[4]\,
      I2 => \delay_reg_extra_reg_n_0_[3]\,
      I3 => \delay_reg_extra_reg_n_0_[1]\,
      I4 => \delay_reg_extra_reg_n_0_[0]\,
      I5 => \delay_reg_extra_reg_n_0_[2]\,
      O => \delay_reg_extra[4]_i_1_n_0\
    );
\delay_reg_extra[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[5]\,
      I2 => \delay_reg_extra_reg_n_0_[4]\,
      I3 => \delay_reg_extra_reg_n_0_[2]\,
      I4 => \delay_reg_extra[5]_i_2_n_0\,
      I5 => \delay_reg_extra_reg_n_0_[3]\,
      O => \delay_reg_extra[5]_i_1_n_0\
    );
\delay_reg_extra[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \delay_reg_extra_reg_n_0_[1]\,
      I1 => \delay_reg_extra_reg_n_0_[0]\,
      O => \delay_reg_extra[5]_i_2_n_0\
    );
\delay_reg_extra[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[6]\,
      I2 => \delay_reg_extra[7]_i_3_n_0\,
      O => \delay_reg_extra[6]_i_1_n_0\
    );
\delay_reg_extra[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \^fsm_onehot_state_reg[1]_0\,
      O => \delay_reg_extra[7]_i_1_n_0\
    );
\delay_reg_extra[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \delay_reg_extra_reg_n_0_[7]\,
      I2 => \delay_reg_extra_reg_n_0_[6]\,
      I3 => \delay_reg_extra[7]_i_3_n_0\,
      O => \delay_reg_extra[7]_i_2_n_0\
    );
\delay_reg_extra[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \delay_reg_extra_reg_n_0_[5]\,
      I1 => \delay_reg_extra_reg_n_0_[3]\,
      I2 => \delay_reg_extra_reg_n_0_[1]\,
      I3 => \delay_reg_extra_reg_n_0_[0]\,
      I4 => \delay_reg_extra_reg_n_0_[2]\,
      I5 => \delay_reg_extra_reg_n_0_[4]\,
      O => \delay_reg_extra[7]_i_3_n_0\
    );
\delay_reg_extra_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[0]_i_1_n_0\,
      Q => \delay_reg_extra_reg_n_0_[0]\,
      R => m01_axis_aresetn
    );
\delay_reg_extra_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[1]_i_1_n_0\,
      Q => \delay_reg_extra_reg_n_0_[1]\,
      R => m01_axis_aresetn
    );
\delay_reg_extra_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[2]_i_1_n_0\,
      Q => \delay_reg_extra_reg_n_0_[2]\,
      R => m01_axis_aresetn
    );
\delay_reg_extra_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[3]_i_1_n_0\,
      Q => \delay_reg_extra_reg_n_0_[3]\,
      R => m01_axis_aresetn
    );
\delay_reg_extra_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[4]_i_1_n_0\,
      Q => \delay_reg_extra_reg_n_0_[4]\,
      R => m01_axis_aresetn
    );
\delay_reg_extra_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[5]_i_1_n_0\,
      Q => \delay_reg_extra_reg_n_0_[5]\,
      R => m01_axis_aresetn
    );
\delay_reg_extra_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[6]_i_1_n_0\,
      Q => \delay_reg_extra_reg_n_0_[6]\,
      R => m01_axis_aresetn
    );
\delay_reg_extra_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => \delay_reg_extra[7]_i_1_n_0\,
      D => \delay_reg_extra[7]_i_2_n_0\,
      Q => \delay_reg_extra_reg_n_0_[7]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[0]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[0]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[1]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[1]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[2]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[2]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[3]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[3]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[4]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[4]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[5]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[5]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[6]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[6]\,
      R => m01_axis_aresetn
    );
\delay_reg_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => cnvst_reg_i_1_n_0,
      D => \delay_reg[7]_i_1_n_0\,
      Q => \delay_reg_reg_n_0_[7]\,
      R => m01_axis_aresetn
    );
\delay_spi_reg2[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(0),
      O => \delay_spi_reg2[0]_i_1_n_0\
    );
\delay_spi_reg2[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(1),
      I2 => delay_spi_reg2(0),
      O => \delay_spi_reg2[1]_i_1_n_0\
    );
\delay_spi_reg2[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(2),
      I2 => delay_spi_reg2(1),
      I3 => delay_spi_reg2(0),
      O => \delay_spi_reg2[2]_i_1_n_0\
    );
\delay_spi_reg2[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"28888888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(3),
      I2 => delay_spi_reg2(2),
      I3 => delay_spi_reg2(0),
      I4 => delay_spi_reg2(1),
      O => \delay_spi_reg2[3]_i_1_n_0\
    );
\delay_spi_reg2[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2888888888888888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(4),
      I2 => delay_spi_reg2(3),
      I3 => delay_spi_reg2(1),
      I4 => delay_spi_reg2(0),
      I5 => delay_spi_reg2(2),
      O => \delay_spi_reg2[4]_i_1_n_0\
    );
\delay_spi_reg2[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(5),
      I2 => \delay_spi_reg2[5]_i_2_n_0\,
      O => \delay_spi_reg2[5]_i_1_n_0\
    );
\delay_spi_reg2[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => delay_spi_reg2(4),
      I1 => delay_spi_reg2(2),
      I2 => delay_spi_reg2(0),
      I3 => delay_spi_reg2(1),
      I4 => delay_spi_reg2(3),
      O => \delay_spi_reg2[5]_i_2_n_0\
    );
\delay_spi_reg2[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(6),
      I2 => \delay_spi_reg2[7]_i_4_n_0\,
      O => \delay_spi_reg2[6]_i_1_n_0\
    );
\delay_spi_reg2[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EAAA"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \^delay_spi_reg_reg[1]_0\,
      I2 => \^spi_done1__3\,
      I3 => \^fsm_onehot_state_reg[2]_0\,
      O => \delay_spi_reg2[7]_i_1_n_0\
    );
\delay_spi_reg2[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2888"
    )
        port map (
      I0 => \^fsm_onehot_state_reg[2]_0\,
      I1 => delay_spi_reg2(7),
      I2 => delay_spi_reg2(6),
      I3 => \delay_spi_reg2[7]_i_4_n_0\,
      O => \delay_spi_reg2[7]_i_2_n_0\
    );
\delay_spi_reg2[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAAAA8"
    )
        port map (
      I0 => cnt_sclk_reg(5),
      I1 => cnt_sclk_reg(3),
      I2 => cnt_sclk_reg(4),
      I3 => cnt_sclk_reg(1),
      I4 => cnt_sclk_reg(2),
      O => \^spi_done1__3\
    );
\delay_spi_reg2[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => delay_spi_reg2(5),
      I1 => delay_spi_reg2(3),
      I2 => delay_spi_reg2(1),
      I3 => delay_spi_reg2(0),
      I4 => delay_spi_reg2(2),
      I5 => delay_spi_reg2(4),
      O => \delay_spi_reg2[7]_i_4_n_0\
    );
\delay_spi_reg2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[0]_i_1_n_0\,
      Q => delay_spi_reg2(0),
      R => m01_axis_aresetn
    );
\delay_spi_reg2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[1]_i_1_n_0\,
      Q => delay_spi_reg2(1),
      R => m01_axis_aresetn
    );
\delay_spi_reg2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[2]_i_1_n_0\,
      Q => delay_spi_reg2(2),
      R => m01_axis_aresetn
    );
\delay_spi_reg2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[3]_i_1_n_0\,
      Q => delay_spi_reg2(3),
      R => m01_axis_aresetn
    );
\delay_spi_reg2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[4]_i_1_n_0\,
      Q => delay_spi_reg2(4),
      R => m01_axis_aresetn
    );
\delay_spi_reg2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[5]_i_1_n_0\,
      Q => delay_spi_reg2(5),
      R => m01_axis_aresetn
    );
\delay_spi_reg2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[6]_i_1_n_0\,
      Q => delay_spi_reg2(6),
      R => m01_axis_aresetn
    );
\delay_spi_reg2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => \delay_spi_reg2[7]_i_1_n_0\,
      D => \delay_spi_reg2[7]_i_2_n_0\,
      Q => delay_spi_reg2(7),
      R => m01_axis_aresetn
    );
\delay_spi_reg[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"45B0"
    )
        port map (
      I0 => \^cs_reg\,
      I1 => \^delay_spi_reg_reg[1]_0\,
      I2 => \^fsm_onehot_state_reg[2]_0\,
      I3 => \delay_spi_reg_reg_n_0_[0]\,
      O => \delay_spi_reg[0]_i_1_n_0\
    );
\delay_spi_reg[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7A30"
    )
        port map (
      I0 => \delay_spi_reg_reg_n_0_[0]\,
      I1 => \^cs_reg\,
      I2 => \^delay_spi_reg_reg[1]_0\,
      I3 => \^fsm_onehot_state_reg[2]_0\,
      O => \delay_spi_reg[1]_i_1_n_0\
    );
\delay_spi_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => '1',
      D => \delay_spi_reg[0]_i_1_n_0\,
      Q => \delay_spi_reg_reg_n_0_[0]\,
      R => m01_axis_aresetn
    );
\delay_spi_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => '1',
      D => \delay_spi_reg[1]_i_1_n_0\,
      Q => \^delay_spi_reg_reg[1]_0\,
      R => m01_axis_aresetn
    );
m_valid_reg_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^spi_valid\,
      I1 => mf_s_ready_B,
      I2 => mf_s_ready_A,
      O => \m_valid_reg0__0\
    );
m_valid_reg_reg: unisim.vcomponents.FDRE
     port map (
      C => m01_axis_aclk,
      CE => '1',
      D => m_valid_reg_reg_0,
      Q => \^spi_valid\,
      R => m01_axis_aresetn
    );
sclk_gen: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_sck_gen
     port map (
      JA3 => JA3,
      JA3_0 => \^sclk_flag_reg_0\,
      SCLK => SCLK,
      m01_axis_aclk => m01_axis_aclk
    );
spi_done_reg: unisim.vcomponents.FDRE
    generic map(
      IS_C_INVERTED => '1'
    )
        port map (
      C => SCLK,
      CE => '1',
      D => spi_done_reg_1,
      Q => \^spi_done_reg_0\,
      R => m01_axis_aresetn
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_comm_sys is
  port (
    JA2 : out STD_LOGIC;
    m01_axis_tdata : out STD_LOGIC_VECTOR ( 1 downto 0 );
    JA3 : out STD_LOGIC;
    m01_axis_tvalid : out STD_LOGIC;
    JA4 : out STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    JA7 : in STD_LOGIC;
    m01_axis_tready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_comm_sys;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_comm_sys is
  signal \^ja4\ : STD_LOGIC;
  signal SCLK_flag_i_1_n_0 : STD_LOGIC;
  signal cnt_reg_reg : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal cnt_reg_reg_0 : STD_LOGIC_VECTOR ( 3 downto 1 );
  signal core_spi_main_n_1 : STD_LOGIC;
  signal core_spi_main_n_11 : STD_LOGIC;
  signal core_spi_main_n_2 : STD_LOGIC;
  signal core_spi_main_n_4 : STD_LOGIC;
  signal core_spi_main_n_7 : STD_LOGIC;
  signal cs_reg : STD_LOGIC;
  signal cs_reg_i_1_n_0 : STD_LOGIC;
  signal fifo_A_n_5 : STD_LOGIC;
  signal fifo_A_n_6 : STD_LOGIC;
  signal fifo_A_n_7 : STD_LOGIC;
  signal fifo_B_n_5 : STD_LOGIC;
  signal fifo_B_n_6 : STD_LOGIC;
  signal fifo_B_n_7 : STD_LOGIC;
  signal fifo_ready_A : STD_LOGIC;
  signal fifo_ready_B : STD_LOGIC;
  signal flag : STD_LOGIC;
  signal flag_0 : STD_LOGIC;
  signal flag_0_7 : STD_LOGIC;
  signal \flag_0_i_1__0_n_0\ : STD_LOGIC;
  signal flag_0_i_1_n_0 : STD_LOGIC;
  signal flag_1 : STD_LOGIC;
  signal \flag_1_i_1__0_n_0\ : STD_LOGIC;
  signal flag_1_i_1_n_0 : STD_LOGIC;
  signal flag_2 : STD_LOGIC;
  signal flag_2_6 : STD_LOGIC;
  signal \flag_i_1__0_n_0\ : STD_LOGIC;
  signal flag_i_1_n_0 : STD_LOGIC;
  signal \^m01_axis_tdata\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \m_valid_reg0__0\ : STD_LOGIC;
  signal m_valid_reg_i_1_n_0 : STD_LOGIC;
  signal medF_A_n_2 : STD_LOGIC;
  signal medF_B_n_2 : STD_LOGIC;
  signal mf_m_valid_A : STD_LOGIC;
  signal mf_m_valid_B : STD_LOGIC;
  signal mf_s_ready_A : STD_LOGIC;
  signal mf_s_ready_B : STD_LOGIC;
  signal pop : STD_LOGIC;
  signal pop_3 : STD_LOGIC;
  signal \rd_odd_circle_i_1__0_n_0\ : STD_LOGIC;
  signal rd_odd_circle_i_1_n_0 : STD_LOGIC;
  signal \rd_pointer__0\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \rd_pointer__0_4\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \ready_o_i_1__0_n_0\ : STD_LOGIC;
  signal ready_o_i_1_n_0 : STD_LOGIC;
  signal \spi_done0__5\ : STD_LOGIC;
  signal \spi_done1__3\ : STD_LOGIC;
  signal spi_done_i_1_n_0 : STD_LOGIC;
  signal spi_valid : STD_LOGIC;
  signal state : STD_LOGIC;
  signal \state[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \state[0]_i_1_n_0\ : STD_LOGIC;
  signal state_5 : STD_LOGIC;
  signal wr_odd_circle : STD_LOGIC;
  signal wr_odd_circle_2 : STD_LOGIC;
  signal \wr_odd_circle_i_1__0_n_0\ : STD_LOGIC;
  signal wr_odd_circle_i_1_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of flag_0_i_1 : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \flag_0_i_1__0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of flag_1_i_1 : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \flag_1_i_1__0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \state[0]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \state[0]_i_1__0\ : label is "soft_lutpair26";
begin
  JA4 <= \^ja4\;
  m01_axis_tdata(1 downto 0) <= \^m01_axis_tdata\(1 downto 0);
SCLK_flag_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F40"
    )
        port map (
      I0 => \spi_done1__3\,
      I1 => core_spi_main_n_1,
      I2 => core_spi_main_n_11,
      I3 => core_spi_main_n_4,
      O => SCLK_flag_i_1_n_0
    );
core_spi_main: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_core_spi
     port map (
      \FSM_onehot_state_reg[1]_0\ => core_spi_main_n_7,
      \FSM_onehot_state_reg[2]_0\ => core_spi_main_n_1,
      JA2 => JA2,
      JA3 => JA3,
      JA4 => \^ja4\,
      JA7 => JA7,
      SCLK_flag_reg_0 => core_spi_main_n_4,
      SCLK_flag_reg_1 => SCLK_flag_i_1_n_0,
      cs_reg => cs_reg,
      cs_reg_reg_0 => cs_reg_i_1_n_0,
      \delay_spi_reg_reg[1]_0\ => core_spi_main_n_11,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      \m_valid_reg0__0\ => \m_valid_reg0__0\,
      m_valid_reg_reg_0 => m_valid_reg_i_1_n_0,
      mf_s_ready_A => mf_s_ready_A,
      mf_s_ready_B => mf_s_ready_B,
      \spi_done0__5\ => \spi_done0__5\,
      \spi_done1__3\ => \spi_done1__3\,
      spi_done_reg_0 => core_spi_main_n_2,
      spi_done_reg_1 => spi_done_i_1_n_0,
      spi_valid => spi_valid
    );
cs_reg_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => cs_reg,
      I1 => core_spi_main_n_1,
      I2 => \^ja4\,
      O => cs_reg_i_1_n_0
    );
data_ch_A: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer
     port map (
      Q(2 downto 0) => cnt_reg_reg(3 downto 1),
      fifo_ready_A => fifo_ready_A,
      flag => flag,
      flag_reg_0 => flag_i_1_n_0,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      m01_axis_tdata(0) => \^m01_axis_tdata\(1),
      m01_axis_tready => m01_axis_tready,
      pop => pop,
      ready_o_reg_0 => ready_o_i_1_n_0
    );
data_ch_B: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_data_analyzer_0
     port map (
      Q(2 downto 0) => cnt_reg_reg_0(3 downto 1),
      fifo_ready_B => fifo_ready_B,
      flag => flag_1,
      flag_reg_0 => \flag_i_1__0_n_0\,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      m01_axis_tdata(0) => \^m01_axis_tdata\(0),
      m01_axis_tready => m01_axis_tready,
      pop => pop_3,
      ready_o_reg_0 => \ready_o_i_1__0_n_0\
    );
fifo_A: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx
     port map (
      fifo_ready_A => fifo_ready_A,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      mf_m_valid_A => mf_m_valid_A,
      pop => pop,
      rd_odd_circle_reg_0 => fifo_A_n_5,
      rd_odd_circle_reg_1 => rd_odd_circle_i_1_n_0,
      \rd_pointer__0\(3 downto 0) => \rd_pointer__0\(3 downto 0),
      wr_odd_circle => wr_odd_circle,
      wr_odd_circle_reg_0 => fifo_A_n_6,
      wr_odd_circle_reg_1 => fifo_A_n_7,
      wr_odd_circle_reg_2 => wr_odd_circle_i_1_n_0
    );
fifo_B: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_rx_1
     port map (
      fifo_ready_B => fifo_ready_B,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      mf_m_valid_B => mf_m_valid_B,
      pop => pop_3,
      rd_odd_circle_reg_0 => fifo_B_n_5,
      rd_odd_circle_reg_1 => \rd_odd_circle_i_1__0_n_0\,
      \rd_pointer__0\(3 downto 0) => \rd_pointer__0_4\(3 downto 0),
      wr_odd_circle => wr_odd_circle_2,
      wr_odd_circle_reg_0 => fifo_B_n_6,
      wr_odd_circle_reg_1 => fifo_B_n_7,
      wr_odd_circle_reg_2 => \wr_odd_circle_i_1__0_n_0\
    );
flag_0_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => state_5,
      I1 => spi_valid,
      I2 => flag_0_7,
      O => flag_0_i_1_n_0
    );
\flag_0_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F4"
    )
        port map (
      I0 => state,
      I1 => spi_valid,
      I2 => flag_0,
      O => \flag_0_i_1__0_n_0\
    );
flag_1_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => flag_0,
      I1 => spi_valid,
      I2 => state,
      I3 => medF_A_n_2,
      O => flag_1_i_1_n_0
    );
\flag_1_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => flag_0_7,
      I1 => spi_valid,
      I2 => state_5,
      I3 => medF_B_n_2,
      O => \flag_1_i_1__0_n_0\
    );
flag_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1F001FFF"
    )
        port map (
      I0 => cnt_reg_reg(1),
      I1 => cnt_reg_reg(2),
      I2 => cnt_reg_reg(3),
      I3 => flag,
      I4 => fifo_A_n_7,
      O => flag_i_1_n_0
    );
\flag_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"1F001FFF"
    )
        port map (
      I0 => cnt_reg_reg_0(1),
      I1 => cnt_reg_reg_0(2),
      I2 => cnt_reg_reg_0(3),
      I3 => flag_1,
      I4 => fifo_B_n_7,
      O => \flag_i_1__0_n_0\
    );
m01_axis_tvalid_INST_0: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^m01_axis_tdata\(1),
      I1 => \^m01_axis_tdata\(0),
      O => m01_axis_tvalid
    );
m_valid_reg_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F333F377F000F000"
    )
        port map (
      I0 => cs_reg,
      I1 => \m_valid_reg0__0\,
      I2 => core_spi_main_n_2,
      I3 => core_spi_main_n_1,
      I4 => core_spi_main_n_7,
      I5 => spi_valid,
      O => m_valid_reg_i_1_n_0
    );
medF_A: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter
     port map (
      flag_0 => flag_0,
      flag_0_reg_0 => \flag_0_i_1__0_n_0\,
      flag_1_reg_0 => medF_A_n_2,
      flag_1_reg_1 => flag_1_i_1_n_0,
      flag_2 => flag_2,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      m_valid_reg_0 => fifo_A_n_7,
      mf_m_valid_A => mf_m_valid_A,
      mf_s_ready_A => mf_s_ready_A,
      spi_valid => spi_valid,
      state => state,
      \state_reg[0]_0\ => \state[0]_i_1_n_0\
    );
medF_B: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_median_filter_2
     port map (
      flag_0 => flag_0_7,
      flag_0_reg_0 => flag_0_i_1_n_0,
      flag_1_reg_0 => medF_B_n_2,
      flag_1_reg_1 => \flag_1_i_1__0_n_0\,
      flag_2 => flag_2_6,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      m_valid_reg_0 => fifo_B_n_7,
      mf_m_valid_B => mf_m_valid_B,
      mf_s_ready_B => mf_s_ready_B,
      spi_valid => spi_valid,
      state => state_5,
      \state_reg[0]_0\ => \state[0]_i_1__0_n_0\
    );
rd_odd_circle_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF10000000"
    )
        port map (
      I0 => \rd_pointer__0\(2),
      I1 => \rd_pointer__0\(1),
      I2 => \rd_pointer__0\(3),
      I3 => \rd_pointer__0\(0),
      I4 => pop,
      I5 => fifo_A_n_5,
      O => rd_odd_circle_i_1_n_0
    );
\rd_odd_circle_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFFFFFF10000000"
    )
        port map (
      I0 => \rd_pointer__0_4\(2),
      I1 => \rd_pointer__0_4\(1),
      I2 => \rd_pointer__0_4\(3),
      I3 => \rd_pointer__0_4\(0),
      I4 => pop_3,
      I5 => fifo_B_n_5,
      O => \rd_odd_circle_i_1__0_n_0\
    );
ready_o_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000002AA"
    )
        port map (
      I0 => flag,
      I1 => cnt_reg_reg(1),
      I2 => cnt_reg_reg(2),
      I3 => cnt_reg_reg(3),
      I4 => m01_axis_aresetn,
      O => ready_o_i_1_n_0
    );
\ready_o_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"000002AA"
    )
        port map (
      I0 => flag_1,
      I1 => cnt_reg_reg_0(1),
      I2 => cnt_reg_reg_0(2),
      I3 => cnt_reg_reg_0(3),
      I4 => m01_axis_aresetn,
      O => \ready_o_i_1__0_n_0\
    );
spi_done_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5F55555E0A00000"
    )
        port map (
      I0 => cs_reg,
      I1 => core_spi_main_n_11,
      I2 => \spi_done0__5\,
      I3 => \spi_done1__3\,
      I4 => core_spi_main_n_1,
      I5 => core_spi_main_n_2,
      O => spi_done_i_1_n_0
    );
\state[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => state,
      I1 => flag_2,
      I2 => medF_A_n_2,
      I3 => flag_0,
      O => \state[0]_i_1_n_0\
    );
\state[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => state_5,
      I1 => flag_2_6,
      I2 => medF_B_n_2,
      I3 => flag_0_7,
      O => \state[0]_i_1__0_n_0\
    );
wr_odd_circle_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => wr_odd_circle,
      I1 => fifo_A_n_7,
      I2 => mf_m_valid_A,
      I3 => fifo_A_n_6,
      O => wr_odd_circle_i_1_n_0
    );
\wr_odd_circle_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => wr_odd_circle_2,
      I1 => fifo_B_n_7,
      I2 => mf_m_valid_B,
      I3 => fifo_B_n_6,
      O => \wr_odd_circle_i_1__0_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_temp_wrapper is
  port (
    JA2 : out STD_LOGIC;
    m01_axis_tdata : out STD_LOGIC_VECTOR ( 1 downto 0 );
    JA3 : out STD_LOGIC;
    m01_axis_tvalid : out STD_LOGIC;
    JA4 : out STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    JA7 : in STD_LOGIC;
    m01_axis_tready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_temp_wrapper;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_temp_wrapper is
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_comm_sys
     port map (
      JA2 => JA2,
      JA3 => JA3,
      JA4 => JA4,
      JA7 => JA7,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      m01_axis_tdata(1 downto 0) => m01_axis_tdata(1 downto 0),
      m01_axis_tready => m01_axis_tready,
      m01_axis_tvalid => m01_axis_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_adc_v1_0 is
  port (
    JA2 : out STD_LOGIC;
    m01_axis_tdata : out STD_LOGIC_VECTOR ( 1 downto 0 );
    JA3 : out STD_LOGIC;
    m01_axis_tvalid : out STD_LOGIC;
    JA4 : out STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    JA7 : in STD_LOGIC;
    m01_axis_tready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_adc_v1_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_adc_v1_0 is
begin
adc: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_temp_wrapper
     port map (
      JA2 => JA2,
      JA3 => JA3,
      JA4 => JA4,
      JA7 => JA7,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      m01_axis_tdata(1 downto 0) => m01_axis_tdata(1 downto 0),
      m01_axis_tready => m01_axis_tready,
      m01_axis_tvalid => m01_axis_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    JA1 : in STD_LOGIC;
    JA2 : out STD_LOGIC;
    JA3 : out STD_LOGIC;
    JA4 : out STD_LOGIC;
    JA7 : in STD_LOGIC;
    m01_axis_aclk : in STD_LOGIC;
    m01_axis_aresetn : in STD_LOGIC;
    m01_axis_tvalid : out STD_LOGIC;
    m01_axis_tdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    m01_axis_tstrb : out STD_LOGIC_VECTOR ( 3 downto 0 );
    m01_axis_tlast : out STD_LOGIC;
    m01_axis_tready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_adc_0_3,adc_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "adc_v1_0,Vivado 2023.2.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  signal \<const0>\ : STD_LOGIC;
  signal \<const1>\ : STD_LOGIC;
  signal \^m01_axis_tdata\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of m01_axis_aclk : signal is "xilinx.com:signal:clock:1.0 M01_AXIS_CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of m01_axis_aclk : signal is "XIL_INTERFACENAME M01_AXIS_CLK, ASSOCIATED_BUSIF M01_AXIS, ASSOCIATED_RESET m01_axis_aresetn, FREQ_HZ 1e+08, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m01_axis_aresetn : signal is "xilinx.com:signal:reset:1.0 M01_AXIS_RST RST";
  attribute X_INTERFACE_PARAMETER of m01_axis_aresetn : signal is "XIL_INTERFACENAME M01_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m01_axis_tlast : signal is "xilinx.com:interface:axis:1.0 M01_AXIS TLAST";
  attribute X_INTERFACE_INFO of m01_axis_tready : signal is "xilinx.com:interface:axis:1.0 M01_AXIS TREADY";
  attribute X_INTERFACE_PARAMETER of m01_axis_tready : signal is "XIL_INTERFACENAME M01_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 1e+08, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of m01_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 M01_AXIS TVALID";
  attribute X_INTERFACE_INFO of m01_axis_tdata : signal is "xilinx.com:interface:axis:1.0 M01_AXIS TDATA";
  attribute X_INTERFACE_INFO of m01_axis_tstrb : signal is "xilinx.com:interface:axis:1.0 M01_AXIS TSTRB";
begin
  m01_axis_tdata(31) <= \<const0>\;
  m01_axis_tdata(30) <= \<const0>\;
  m01_axis_tdata(29) <= \<const0>\;
  m01_axis_tdata(28) <= \<const0>\;
  m01_axis_tdata(27) <= \<const0>\;
  m01_axis_tdata(26) <= \<const0>\;
  m01_axis_tdata(25) <= \<const0>\;
  m01_axis_tdata(24) <= \<const0>\;
  m01_axis_tdata(23) <= \<const0>\;
  m01_axis_tdata(22) <= \<const0>\;
  m01_axis_tdata(21) <= \<const0>\;
  m01_axis_tdata(20) <= \<const0>\;
  m01_axis_tdata(19) <= \<const0>\;
  m01_axis_tdata(18) <= \<const0>\;
  m01_axis_tdata(17) <= \<const0>\;
  m01_axis_tdata(16) <= \<const0>\;
  m01_axis_tdata(15) <= \<const0>\;
  m01_axis_tdata(14) <= \<const0>\;
  m01_axis_tdata(13) <= \<const0>\;
  m01_axis_tdata(12) <= \<const0>\;
  m01_axis_tdata(11) <= \<const0>\;
  m01_axis_tdata(10) <= \<const0>\;
  m01_axis_tdata(9) <= \<const0>\;
  m01_axis_tdata(8) <= \<const0>\;
  m01_axis_tdata(7) <= \<const0>\;
  m01_axis_tdata(6) <= \<const0>\;
  m01_axis_tdata(5) <= \<const0>\;
  m01_axis_tdata(4) <= \<const0>\;
  m01_axis_tdata(3) <= \<const0>\;
  m01_axis_tdata(2) <= \<const0>\;
  m01_axis_tdata(1 downto 0) <= \^m01_axis_tdata\(1 downto 0);
  m01_axis_tlast <= \<const0>\;
  m01_axis_tstrb(3) <= \<const1>\;
  m01_axis_tstrb(2) <= \<const1>\;
  m01_axis_tstrb(1) <= \<const1>\;
  m01_axis_tstrb(0) <= \<const1>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
VCC: unisim.vcomponents.VCC
     port map (
      P => \<const1>\
    );
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_adc_v1_0
     port map (
      JA2 => JA2,
      JA3 => JA3,
      JA4 => JA4,
      JA7 => JA7,
      m01_axis_aclk => m01_axis_aclk,
      m01_axis_aresetn => m01_axis_aresetn,
      m01_axis_tdata(1 downto 0) => \^m01_axis_tdata\(1 downto 0),
      m01_axis_tready => m01_axis_tready,
      m01_axis_tvalid => m01_axis_tvalid
    );
end STRUCTURE;
