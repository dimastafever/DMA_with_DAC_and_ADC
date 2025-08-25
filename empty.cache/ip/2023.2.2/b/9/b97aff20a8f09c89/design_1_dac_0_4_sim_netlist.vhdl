-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2023.2.2 (win64) Build 4126759 Thu Feb  8 23:53:51 MST 2024
-- Date        : Tue Aug 19 15:04:48 2025
-- Host        : DESKTOP-JUTT43E running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_dac_0_4_sim_netlist.vhdl
-- Design      : design_1_dac_0_4
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo is
  port (
    \count_reg[4]_0\ : out STD_LOGIC;
    s00_axis_tready : out STD_LOGIC;
    s00_axis_aclk : in STD_LOGIC;
    \count_reg[4]_1\ : in STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    tready : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo is
  signal count : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \count[4]_i_1_n_0\ : STD_LOGIC;
  signal \count[4]_i_2_n_0\ : STD_LOGIC;
  signal \count[4]_i_3_n_0\ : STD_LOGIC;
  signal count_reg : STD_LOGIC_VECTOR ( 4 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \count[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \count[4]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of s00_axis_tready_INST_0 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of start_transmission_i_2 : label is "soft_lutpair0";
begin
\count[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => count_reg(0),
      O => count(0)
    );
\count[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5555AAAAAAAA555D"
    )
        port map (
      I0 => s00_axis_tvalid,
      I1 => count_reg(4),
      I2 => count_reg(2),
      I3 => count_reg(3),
      I4 => count_reg(0),
      I5 => count_reg(1),
      O => count(1)
    );
\count[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3CCD3CCCCCC3CCC3"
    )
        port map (
      I0 => count_reg(3),
      I1 => count_reg(2),
      I2 => count_reg(0),
      I3 => count_reg(1),
      I4 => count_reg(4),
      I5 => s00_axis_tvalid,
      O => count(2)
    );
\count[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"77FF8800FFEE1011"
    )
        port map (
      I0 => count_reg(0),
      I1 => count_reg(1),
      I2 => count_reg(4),
      I3 => s00_axis_tvalid,
      I4 => count_reg(3),
      I5 => count_reg(2),
      O => count(3)
    );
\count[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"66CA"
    )
        port map (
      I0 => s00_axis_tvalid,
      I1 => tready,
      I2 => count_reg(4),
      I3 => \count[4]_i_3_n_0\,
      O => \count[4]_i_1_n_0\
    );
\count[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F80FF00FE00FE01"
    )
        port map (
      I0 => count_reg(3),
      I1 => count_reg(0),
      I2 => count_reg(1),
      I3 => count_reg(4),
      I4 => s00_axis_tvalid,
      I5 => count_reg(2),
      O => \count[4]_i_2_n_0\
    );
\count[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => count_reg(3),
      I1 => count_reg(2),
      I2 => count_reg(0),
      I3 => count_reg(1),
      O => \count[4]_i_3_n_0\
    );
\count_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \count[4]_i_1_n_0\,
      CLR => \count_reg[4]_1\,
      D => count(0),
      Q => count_reg(0)
    );
\count_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \count[4]_i_1_n_0\,
      CLR => \count_reg[4]_1\,
      D => count(1),
      Q => count_reg(1)
    );
\count_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \count[4]_i_1_n_0\,
      CLR => \count_reg[4]_1\,
      D => count(2),
      Q => count_reg(2)
    );
\count_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \count[4]_i_1_n_0\,
      CLR => \count_reg[4]_1\,
      D => count(3),
      Q => count_reg(3)
    );
\count_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \count[4]_i_1_n_0\,
      CLR => \count_reg[4]_1\,
      D => \count[4]_i_2_n_0\,
      Q => count_reg(4)
    );
s00_axis_tready_INST_0: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFEFFFF"
    )
        port map (
      I0 => count_reg(3),
      I1 => count_reg(2),
      I2 => count_reg(0),
      I3 => count_reg(1),
      I4 => count_reg(4),
      O => s00_axis_tready
    );
start_transmission_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => count_reg(4),
      I1 => count_reg(1),
      I2 => count_reg(0),
      I3 => count_reg(2),
      I4 => count_reg(3),
      O => \count_reg[4]_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_spi is
  port (
    s00_axis_aresetn_0 : out STD_LOGIC;
    tready : out STD_LOGIC;
    s00_axis_aclk : in STD_LOGIC;
    start_transmission_reg_0 : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_spi;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_spi is
  signal bit_counter : STD_LOGIC;
  signal \bit_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \bit_counter[1]_i_1_n_0\ : STD_LOGIC;
  signal \bit_counter[2]_i_1_n_0\ : STD_LOGIC;
  signal \bit_counter[3]_i_1_n_0\ : STD_LOGIC;
  signal \bit_counter[4]_i_2_n_0\ : STD_LOGIC;
  signal \bit_counter[4]_i_3_n_0\ : STD_LOGIC;
  signal \bit_counter[4]_i_4_n_0\ : STD_LOGIC;
  signal \bit_counter[4]_i_5_n_0\ : STD_LOGIC;
  signal \bit_counter_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_counter_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_counter_reg_n_0_[2]\ : STD_LOGIC;
  signal \bit_counter_reg_n_0_[3]\ : STD_LOGIC;
  signal \bit_counter_reg_n_0_[4]\ : STD_LOGIC;
  signal clk_counter : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \clk_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \clk_counter[1]_i_1_n_0\ : STD_LOGIC;
  signal \clk_counter[2]_i_1_n_0\ : STD_LOGIC;
  signal \clk_counter[3]_i_1_n_0\ : STD_LOGIC;
  signal \cs_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \cs_counter[1]_i_1_n_0\ : STD_LOGIC;
  signal \cs_counter[2]_i_1_n_0\ : STD_LOGIC;
  signal \cs_counter[3]_i_1_n_0\ : STD_LOGIC;
  signal \cs_counter[4]_i_1_n_0\ : STD_LOGIC;
  signal \cs_counter[4]_i_2_n_0\ : STD_LOGIC;
  signal \cs_counter[4]_i_3_n_0\ : STD_LOGIC;
  signal \cs_counter_reg_n_0_[0]\ : STD_LOGIC;
  signal \cs_counter_reg_n_0_[1]\ : STD_LOGIC;
  signal \cs_counter_reg_n_0_[2]\ : STD_LOGIC;
  signal \cs_counter_reg_n_0_[3]\ : STD_LOGIC;
  signal \cs_counter_reg_n_0_[4]\ : STD_LOGIC;
  signal fifo_rd_en_i_1_n_0 : STD_LOGIC;
  signal flag_sck_i_1_n_0 : STD_LOGIC;
  signal flag_sck_reg_n_0 : STD_LOGIC;
  signal \^s00_axis_aresetn_0\ : STD_LOGIC;
  signal sck_counter1 : STD_LOGIC;
  signal \sck_counter[0]_i_1_n_0\ : STD_LOGIC;
  signal \sck_counter[1]_i_1_n_0\ : STD_LOGIC;
  signal \sck_counter[2]_i_1_n_0\ : STD_LOGIC;
  signal \sck_counter[2]_i_2_n_0\ : STD_LOGIC;
  signal \sck_counter_reg_n_0_[0]\ : STD_LOGIC;
  signal \sck_counter_reg_n_0_[1]\ : STD_LOGIC;
  signal \sck_counter_reg_n_0_[2]\ : STD_LOGIC;
  signal sck_int_i_1_n_0 : STD_LOGIC;
  signal sck_int_i_2_n_0 : STD_LOGIC;
  signal sck_int_reg_n_0 : STD_LOGIC;
  signal start_transmission : STD_LOGIC;
  signal start_transmission_i_1_n_0 : STD_LOGIC;
  signal start_transmission_i_3_n_0 : STD_LOGIC;
  signal transmission_active_i_1_n_0 : STD_LOGIC;
  signal transmission_active_reg_n_0 : STD_LOGIC;
  signal \^tready\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_counter[0]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \bit_counter[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \bit_counter[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \bit_counter[4]_i_5\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \clk_counter[0]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \clk_counter[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \cs_counter[3]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \cs_counter[4]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \sck_counter[1]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sck_counter[2]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \sck_counter[2]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of sck_int_i_2 : label is "soft_lutpair7";
begin
  s00_axis_aresetn_0 <= \^s00_axis_aresetn_0\;
  tready <= \^tready\;
\bit_counter[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BF"
    )
        port map (
      I0 => \bit_counter[4]_i_3_n_0\,
      I1 => \bit_counter[4]_i_4_n_0\,
      I2 => \bit_counter_reg_n_0_[0]\,
      O => \bit_counter[0]_i_1_n_0\
    );
\bit_counter[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FBBF"
    )
        port map (
      I0 => \bit_counter[4]_i_3_n_0\,
      I1 => \bit_counter[4]_i_4_n_0\,
      I2 => \bit_counter_reg_n_0_[1]\,
      I3 => \bit_counter_reg_n_0_[0]\,
      O => \bit_counter[1]_i_1_n_0\
    );
\bit_counter[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFBBBBF"
    )
        port map (
      I0 => \bit_counter[4]_i_3_n_0\,
      I1 => \bit_counter[4]_i_4_n_0\,
      I2 => \bit_counter_reg_n_0_[0]\,
      I3 => \bit_counter_reg_n_0_[1]\,
      I4 => \bit_counter_reg_n_0_[2]\,
      O => \bit_counter[2]_i_1_n_0\
    );
\bit_counter[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFDDDDDDDDF"
    )
        port map (
      I0 => \bit_counter[4]_i_4_n_0\,
      I1 => flag_sck_reg_n_0,
      I2 => \bit_counter_reg_n_0_[2]\,
      I3 => \bit_counter_reg_n_0_[1]\,
      I4 => \bit_counter_reg_n_0_[0]\,
      I5 => \bit_counter_reg_n_0_[3]\,
      O => \bit_counter[3]_i_1_n_0\
    );
\bit_counter[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F444"
    )
        port map (
      I0 => \bit_counter[4]_i_3_n_0\,
      I1 => \bit_counter[4]_i_4_n_0\,
      I2 => transmission_active_reg_n_0,
      I3 => start_transmission,
      O => bit_counter
    );
\bit_counter[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEAAAAAAAB"
    )
        port map (
      I0 => \bit_counter[4]_i_5_n_0\,
      I1 => \bit_counter_reg_n_0_[3]\,
      I2 => \bit_counter_reg_n_0_[0]\,
      I3 => \bit_counter_reg_n_0_[1]\,
      I4 => \bit_counter_reg_n_0_[2]\,
      I5 => \bit_counter_reg_n_0_[4]\,
      O => \bit_counter[4]_i_2_n_0\
    );
\bit_counter[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAAB"
    )
        port map (
      I0 => flag_sck_reg_n_0,
      I1 => \bit_counter_reg_n_0_[1]\,
      I2 => \bit_counter_reg_n_0_[2]\,
      I3 => \bit_counter_reg_n_0_[4]\,
      I4 => \bit_counter_reg_n_0_[0]\,
      I5 => \bit_counter_reg_n_0_[3]\,
      O => \bit_counter[4]_i_3_n_0\
    );
\bit_counter[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000001000"
    )
        port map (
      I0 => clk_counter(1),
      I1 => clk_counter(0),
      I2 => transmission_active_reg_n_0,
      I3 => sck_int_reg_n_0,
      I4 => clk_counter(2),
      I5 => clk_counter(3),
      O => \bit_counter[4]_i_4_n_0\
    );
\bit_counter[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => flag_sck_reg_n_0,
      I1 => \bit_counter[4]_i_4_n_0\,
      O => \bit_counter[4]_i_5_n_0\
    );
\bit_counter_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => bit_counter,
      CLR => \^s00_axis_aresetn_0\,
      D => \bit_counter[0]_i_1_n_0\,
      Q => \bit_counter_reg_n_0_[0]\
    );
\bit_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => bit_counter,
      CLR => \^s00_axis_aresetn_0\,
      D => \bit_counter[1]_i_1_n_0\,
      Q => \bit_counter_reg_n_0_[1]\
    );
\bit_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => bit_counter,
      CLR => \^s00_axis_aresetn_0\,
      D => \bit_counter[2]_i_1_n_0\,
      Q => \bit_counter_reg_n_0_[2]\
    );
\bit_counter_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => bit_counter,
      CLR => \^s00_axis_aresetn_0\,
      D => \bit_counter[3]_i_1_n_0\,
      Q => \bit_counter_reg_n_0_[3]\
    );
\bit_counter_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => bit_counter,
      CLR => \^s00_axis_aresetn_0\,
      D => \bit_counter[4]_i_2_n_0\,
      Q => \bit_counter_reg_n_0_[4]\
    );
\clk_counter[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => flag_sck_reg_n_0,
      I1 => transmission_active_reg_n_0,
      I2 => clk_counter(0),
      O => \clk_counter[0]_i_1_n_0\
    );
\clk_counter[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000F000E00000"
    )
        port map (
      I0 => clk_counter(3),
      I1 => clk_counter(2),
      I2 => transmission_active_reg_n_0,
      I3 => flag_sck_reg_n_0,
      I4 => clk_counter(0),
      I5 => clk_counter(1),
      O => \clk_counter[1]_i_1_n_0\
    );
\clk_counter[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"04444000"
    )
        port map (
      I0 => flag_sck_reg_n_0,
      I1 => transmission_active_reg_n_0,
      I2 => clk_counter(0),
      I3 => clk_counter(1),
      I4 => clk_counter(2),
      O => \clk_counter[2]_i_1_n_0\
    );
\clk_counter[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0444444440000000"
    )
        port map (
      I0 => flag_sck_reg_n_0,
      I1 => transmission_active_reg_n_0,
      I2 => clk_counter(2),
      I3 => clk_counter(1),
      I4 => clk_counter(0),
      I5 => clk_counter(3),
      O => \clk_counter[3]_i_1_n_0\
    );
\clk_counter[3]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axis_aresetn,
      O => \^s00_axis_aresetn_0\
    );
\clk_counter_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => \clk_counter[0]_i_1_n_0\,
      Q => clk_counter(0)
    );
\clk_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => \clk_counter[1]_i_1_n_0\,
      Q => clk_counter(1)
    );
\clk_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => \clk_counter[2]_i_1_n_0\,
      Q => clk_counter(2)
    );
\clk_counter_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => \clk_counter[3]_i_1_n_0\,
      Q => clk_counter(3)
    );
\cs_counter[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55551555"
    )
        port map (
      I0 => \cs_counter_reg_n_0_[0]\,
      I1 => \sck_counter_reg_n_0_[2]\,
      I2 => \sck_counter_reg_n_0_[1]\,
      I3 => \sck_counter_reg_n_0_[0]\,
      I4 => \sck_counter[2]_i_2_n_0\,
      O => \cs_counter[0]_i_1_n_0\
    );
\cs_counter[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6666666606666666"
    )
        port map (
      I0 => \cs_counter_reg_n_0_[1]\,
      I1 => \cs_counter_reg_n_0_[0]\,
      I2 => \sck_counter_reg_n_0_[2]\,
      I3 => \sck_counter_reg_n_0_[1]\,
      I4 => \sck_counter_reg_n_0_[0]\,
      I5 => \sck_counter[2]_i_2_n_0\,
      O => \cs_counter[1]_i_1_n_0\
    );
\cs_counter[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"78787800"
    )
        port map (
      I0 => \cs_counter_reg_n_0_[0]\,
      I1 => \cs_counter_reg_n_0_[1]\,
      I2 => \cs_counter_reg_n_0_[2]\,
      I3 => sck_counter1,
      I4 => \sck_counter[2]_i_2_n_0\,
      O => \cs_counter[2]_i_1_n_0\
    );
\cs_counter[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F807F807F800000"
    )
        port map (
      I0 => \cs_counter_reg_n_0_[1]\,
      I1 => \cs_counter_reg_n_0_[0]\,
      I2 => \cs_counter_reg_n_0_[2]\,
      I3 => \cs_counter_reg_n_0_[3]\,
      I4 => sck_counter1,
      I5 => \sck_counter[2]_i_2_n_0\,
      O => \cs_counter[3]_i_1_n_0\
    );
\cs_counter[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \sck_counter_reg_n_0_[2]\,
      I1 => \sck_counter_reg_n_0_[1]\,
      I2 => \sck_counter_reg_n_0_[0]\,
      O => sck_counter1
    );
\cs_counter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAAEAAA"
    )
        port map (
      I0 => s00_axis_aresetn,
      I1 => \sck_counter_reg_n_0_[2]\,
      I2 => \sck_counter_reg_n_0_[1]\,
      I3 => \sck_counter_reg_n_0_[0]\,
      I4 => \sck_counter[2]_i_2_n_0\,
      O => \cs_counter[4]_i_1_n_0\
    );
\cs_counter[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAA2AAA"
    )
        port map (
      I0 => \cs_counter[4]_i_3_n_0\,
      I1 => \sck_counter_reg_n_0_[2]\,
      I2 => \sck_counter_reg_n_0_[1]\,
      I3 => \sck_counter_reg_n_0_[0]\,
      I4 => \sck_counter[2]_i_2_n_0\,
      O => \cs_counter[4]_i_2_n_0\
    );
\cs_counter[4]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \cs_counter_reg_n_0_[4]\,
      I1 => \cs_counter_reg_n_0_[1]\,
      I2 => \cs_counter_reg_n_0_[0]\,
      I3 => \cs_counter_reg_n_0_[2]\,
      I4 => \cs_counter_reg_n_0_[3]\,
      O => \cs_counter[4]_i_3_n_0\
    );
\cs_counter_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \cs_counter[4]_i_1_n_0\,
      CLR => \^s00_axis_aresetn_0\,
      D => \cs_counter[0]_i_1_n_0\,
      Q => \cs_counter_reg_n_0_[0]\
    );
\cs_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \cs_counter[4]_i_1_n_0\,
      CLR => \^s00_axis_aresetn_0\,
      D => \cs_counter[1]_i_1_n_0\,
      Q => \cs_counter_reg_n_0_[1]\
    );
\cs_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \cs_counter[4]_i_1_n_0\,
      CLR => \^s00_axis_aresetn_0\,
      D => \cs_counter[2]_i_1_n_0\,
      Q => \cs_counter_reg_n_0_[2]\
    );
\cs_counter_reg[3]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \cs_counter[4]_i_1_n_0\,
      CLR => \^s00_axis_aresetn_0\,
      D => \cs_counter[3]_i_1_n_0\,
      Q => \cs_counter_reg_n_0_[3]\
    );
\cs_counter_reg[4]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => \cs_counter[4]_i_1_n_0\,
      CLR => \^s00_axis_aresetn_0\,
      D => \cs_counter[4]_i_2_n_0\,
      Q => \cs_counter_reg_n_0_[4]\
    );
fifo_rd_en_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF00FF00100010"
    )
        port map (
      I0 => start_transmission_reg_0,
      I1 => start_transmission_i_3_n_0,
      I2 => \cs_counter[4]_i_3_n_0\,
      I3 => start_transmission,
      I4 => transmission_active_reg_n_0,
      I5 => \^tready\,
      O => fifo_rd_en_i_1_n_0
    );
fifo_rd_en_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => fifo_rd_en_i_1_n_0,
      Q => \^tready\
    );
flag_sck_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8BBBBBBB"
    )
        port map (
      I0 => flag_sck_reg_n_0,
      I1 => \sck_counter[2]_i_2_n_0\,
      I2 => \sck_counter_reg_n_0_[2]\,
      I3 => \sck_counter_reg_n_0_[1]\,
      I4 => \sck_counter_reg_n_0_[0]\,
      O => flag_sck_i_1_n_0
    );
flag_sck_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => flag_sck_i_1_n_0,
      Q => flag_sck_reg_n_0
    );
\sck_counter[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CDDD2222"
    )
        port map (
      I0 => s00_axis_aresetn,
      I1 => \sck_counter[2]_i_2_n_0\,
      I2 => \sck_counter_reg_n_0_[1]\,
      I3 => \sck_counter_reg_n_0_[2]\,
      I4 => \sck_counter_reg_n_0_[0]\,
      O => \sck_counter[0]_i_1_n_0\
    );
\sck_counter[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CC3CCC4C"
    )
        port map (
      I0 => \sck_counter_reg_n_0_[2]\,
      I1 => \sck_counter_reg_n_0_[1]\,
      I2 => \sck_counter_reg_n_0_[0]\,
      I3 => \sck_counter[2]_i_2_n_0\,
      I4 => s00_axis_aresetn,
      O => \sck_counter[1]_i_1_n_0\
    );
\sck_counter[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA6AAA2A"
    )
        port map (
      I0 => \sck_counter_reg_n_0_[2]\,
      I1 => \sck_counter_reg_n_0_[1]\,
      I2 => \sck_counter_reg_n_0_[0]\,
      I3 => \sck_counter[2]_i_2_n_0\,
      I4 => s00_axis_aresetn,
      O => \sck_counter[2]_i_1_n_0\
    );
\sck_counter[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => \bit_counter[4]_i_4_n_0\,
      I1 => flag_sck_reg_n_0,
      I2 => \bit_counter[4]_i_3_n_0\,
      O => \sck_counter[2]_i_2_n_0\
    );
\sck_counter_reg[0]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => \sck_counter[0]_i_1_n_0\,
      Q => \sck_counter_reg_n_0_[0]\
    );
\sck_counter_reg[1]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => \sck_counter[1]_i_1_n_0\,
      Q => \sck_counter_reg_n_0_[1]\
    );
\sck_counter_reg[2]\: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => \sck_counter[2]_i_1_n_0\,
      Q => \sck_counter_reg_n_0_[2]\
    );
sck_int_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAA8AA00000200"
    )
        port map (
      I0 => sck_int_i_2_n_0,
      I1 => clk_counter(2),
      I2 => clk_counter(3),
      I3 => clk_counter(0),
      I4 => clk_counter(1),
      I5 => sck_int_reg_n_0,
      O => sck_int_i_1_n_0
    );
sck_int_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => transmission_active_reg_n_0,
      I1 => flag_sck_reg_n_0,
      O => sck_int_i_2_n_0
    );
sck_int_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => sck_int_i_1_n_0,
      Q => sck_int_reg_n_0
    );
start_transmission_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10FF1010"
    )
        port map (
      I0 => start_transmission_reg_0,
      I1 => start_transmission_i_3_n_0,
      I2 => \cs_counter[4]_i_3_n_0\,
      I3 => transmission_active_reg_n_0,
      I4 => start_transmission,
      O => start_transmission_i_1_n_0
    );
start_transmission_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFDFFFFF"
    )
        port map (
      I0 => \cs_counter_reg_n_0_[1]\,
      I1 => transmission_active_reg_n_0,
      I2 => \cs_counter_reg_n_0_[2]\,
      I3 => \cs_counter_reg_n_0_[0]\,
      I4 => \cs_counter_reg_n_0_[3]\,
      O => start_transmission_i_3_n_0
    );
start_transmission_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => start_transmission_i_1_n_0,
      Q => start_transmission
    );
transmission_active_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF7FFF7FFF7F0000"
    )
        port map (
      I0 => \sck_counter_reg_n_0_[2]\,
      I1 => \sck_counter_reg_n_0_[1]\,
      I2 => \sck_counter_reg_n_0_[0]\,
      I3 => \sck_counter[2]_i_2_n_0\,
      I4 => transmission_active_reg_n_0,
      I5 => start_transmission,
      O => transmission_active_i_1_n_0
    );
transmission_active_reg: unisim.vcomponents.FDCE
     port map (
      C => s00_axis_aclk,
      CE => '1',
      CLR => \^s00_axis_aresetn_0\,
      D => transmission_active_i_1_n_0,
      Q => transmission_active_reg_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_DAC_wrapper is
  port (
    s00_axis_tready : out STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    s00_axis_aclk : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_DAC_wrapper;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_DAC_wrapper is
  signal fifo_dac_n_0 : STD_LOGIC;
  signal spi_dac_n_0 : STD_LOGIC;
  signal tready : STD_LOGIC;
begin
fifo_dac: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo
     port map (
      \count_reg[4]_0\ => fifo_dac_n_0,
      \count_reg[4]_1\ => spi_dac_n_0,
      s00_axis_aclk => s00_axis_aclk,
      s00_axis_tready => s00_axis_tready,
      s00_axis_tvalid => s00_axis_tvalid,
      tready => tready
    );
spi_dac: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_spi
     port map (
      s00_axis_aclk => s00_axis_aclk,
      s00_axis_aresetn => s00_axis_aresetn,
      s00_axis_aresetn_0 => spi_dac_n_0,
      start_transmission_reg_0 => fifo_dac_n_0,
      tready => tready
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dac_v1_0 is
  port (
    s00_axis_tready : out STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC;
    s00_axis_aclk : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dac_v1_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dac_v1_0 is
begin
dac: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_DAC_wrapper
     port map (
      s00_axis_aclk => s00_axis_aclk,
      s00_axis_aresetn => s00_axis_aresetn,
      s00_axis_tready => s00_axis_tready,
      s00_axis_tvalid => s00_axis_tvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    s00_axis_aclk : in STD_LOGIC;
    s00_axis_aresetn : in STD_LOGIC;
    s00_axis_tready : out STD_LOGIC;
    s00_axis_tdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axis_tstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axis_tlast : in STD_LOGIC;
    s00_axis_tvalid : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_dac_0_4,dac_v1_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "dac_v1_0,Vivado 2023.2.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s00_axis_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXIS_CLK CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s00_axis_aclk : signal is "XIL_INTERFACENAME S00_AXIS_CLK, ASSOCIATED_BUSIF S00_AXIS, ASSOCIATED_RESET s00_axis_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXIS_RST RST";
  attribute X_INTERFACE_PARAMETER of s00_axis_aresetn : signal is "XIL_INTERFACENAME S00_AXIS_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_tlast : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TLAST";
  attribute X_INTERFACE_INFO of s00_axis_tready : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TREADY";
  attribute X_INTERFACE_INFO of s00_axis_tvalid : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TVALID";
  attribute X_INTERFACE_PARAMETER of s00_axis_tvalid : signal is "XIL_INTERFACENAME S00_AXIS, WIZ_DATA_WIDTH 32, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, TUSER_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 0, HAS_TLAST 1, FREQ_HZ 100000000, PHASE 0.0, CLK_DOMAIN design_1_processing_system7_0_0_FCLK_CLK0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s00_axis_tdata : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TDATA";
  attribute X_INTERFACE_INFO of s00_axis_tstrb : signal is "xilinx.com:interface:axis:1.0 S00_AXIS TSTRB";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_dac_v1_0
     port map (
      s00_axis_aclk => s00_axis_aclk,
      s00_axis_aresetn => s00_axis_aresetn,
      s00_axis_tready => s00_axis_tready,
      s00_axis_tvalid => s00_axis_tvalid
    );
end STRUCTURE;
