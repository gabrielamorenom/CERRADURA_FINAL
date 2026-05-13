-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "05/06/2026 20:47:24"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	display_shift IS
    PORT (
	data_in : IN std_logic_vector(15 DOWNTO 0);
	HEX0 : OUT std_logic_vector(6 DOWNTO 0);
	HEX1 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0)
	);
END display_shift;

-- Design Ports Information
-- HEX0[0]	=>  Location: PIN_T11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_V10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_T10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_U10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_AB9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_V9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_AB8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_AB10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_AA13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_AA17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_U12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_AB13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_W13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_AB14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_B5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_G9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_E9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_C8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_G10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_H9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[0]	=>  Location: PIN_V11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[1]	=>  Location: PIN_AA8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[2]	=>  Location: PIN_AA9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[3]	=>  Location: PIN_Y10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[4]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[5]	=>  Location: PIN_V12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[6]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[7]	=>  Location: PIN_Y13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[8]	=>  Location: PIN_A6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[9]	=>  Location: PIN_C7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[10]	=>  Location: PIN_F9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[11]	=>  Location: PIN_U9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[12]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[13]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[14]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- data_in[15]	=>  Location: PIN_H14,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF display_shift IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_data_in : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL \HEX0[0]~output_o\ : std_logic;
SIGNAL \HEX0[1]~output_o\ : std_logic;
SIGNAL \HEX0[2]~output_o\ : std_logic;
SIGNAL \HEX0[3]~output_o\ : std_logic;
SIGNAL \HEX0[4]~output_o\ : std_logic;
SIGNAL \HEX0[5]~output_o\ : std_logic;
SIGNAL \HEX0[6]~output_o\ : std_logic;
SIGNAL \HEX1[0]~output_o\ : std_logic;
SIGNAL \HEX1[1]~output_o\ : std_logic;
SIGNAL \HEX1[2]~output_o\ : std_logic;
SIGNAL \HEX1[3]~output_o\ : std_logic;
SIGNAL \HEX1[4]~output_o\ : std_logic;
SIGNAL \HEX1[5]~output_o\ : std_logic;
SIGNAL \HEX1[6]~output_o\ : std_logic;
SIGNAL \HEX2[0]~output_o\ : std_logic;
SIGNAL \HEX2[1]~output_o\ : std_logic;
SIGNAL \HEX2[2]~output_o\ : std_logic;
SIGNAL \HEX2[3]~output_o\ : std_logic;
SIGNAL \HEX2[4]~output_o\ : std_logic;
SIGNAL \HEX2[5]~output_o\ : std_logic;
SIGNAL \HEX2[6]~output_o\ : std_logic;
SIGNAL \HEX3[0]~output_o\ : std_logic;
SIGNAL \HEX3[1]~output_o\ : std_logic;
SIGNAL \HEX3[2]~output_o\ : std_logic;
SIGNAL \HEX3[3]~output_o\ : std_logic;
SIGNAL \HEX3[4]~output_o\ : std_logic;
SIGNAL \HEX3[5]~output_o\ : std_logic;
SIGNAL \HEX3[6]~output_o\ : std_logic;
SIGNAL \data_in[1]~input_o\ : std_logic;
SIGNAL \data_in[3]~input_o\ : std_logic;
SIGNAL \data_in[2]~input_o\ : std_logic;
SIGNAL \data_in[0]~input_o\ : std_logic;
SIGNAL \U0|Mux6~0_combout\ : std_logic;
SIGNAL \U0|Mux5~0_combout\ : std_logic;
SIGNAL \U0|Mux4~0_combout\ : std_logic;
SIGNAL \U0|Mux3~0_combout\ : std_logic;
SIGNAL \U0|Mux2~0_combout\ : std_logic;
SIGNAL \U0|Mux1~0_combout\ : std_logic;
SIGNAL \U0|Mux0~0_combout\ : std_logic;
SIGNAL \data_in[4]~input_o\ : std_logic;
SIGNAL \data_in[6]~input_o\ : std_logic;
SIGNAL \data_in[5]~input_o\ : std_logic;
SIGNAL \data_in[7]~input_o\ : std_logic;
SIGNAL \U1|Mux6~0_combout\ : std_logic;
SIGNAL \U1|Mux5~0_combout\ : std_logic;
SIGNAL \U1|Mux4~0_combout\ : std_logic;
SIGNAL \U1|Mux3~0_combout\ : std_logic;
SIGNAL \U1|Mux2~0_combout\ : std_logic;
SIGNAL \U1|Mux1~0_combout\ : std_logic;
SIGNAL \U1|Mux0~0_combout\ : std_logic;
SIGNAL \data_in[11]~input_o\ : std_logic;
SIGNAL \data_in[10]~input_o\ : std_logic;
SIGNAL \data_in[8]~input_o\ : std_logic;
SIGNAL \data_in[9]~input_o\ : std_logic;
SIGNAL \U2|Mux6~0_combout\ : std_logic;
SIGNAL \U2|Mux5~0_combout\ : std_logic;
SIGNAL \U2|Mux4~0_combout\ : std_logic;
SIGNAL \U2|Mux3~0_combout\ : std_logic;
SIGNAL \U2|Mux2~0_combout\ : std_logic;
SIGNAL \U2|Mux1~0_combout\ : std_logic;
SIGNAL \U2|Mux0~0_combout\ : std_logic;
SIGNAL \data_in[12]~input_o\ : std_logic;
SIGNAL \data_in[14]~input_o\ : std_logic;
SIGNAL \data_in[13]~input_o\ : std_logic;
SIGNAL \data_in[15]~input_o\ : std_logic;
SIGNAL \U3|Mux6~0_combout\ : std_logic;
SIGNAL \U3|Mux5~0_combout\ : std_logic;
SIGNAL \U3|Mux4~0_combout\ : std_logic;
SIGNAL \U3|Mux3~0_combout\ : std_logic;
SIGNAL \U3|Mux2~0_combout\ : std_logic;
SIGNAL \U3|Mux1~0_combout\ : std_logic;
SIGNAL \U3|Mux0~0_combout\ : std_logic;
SIGNAL \U3|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \U2|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \U1|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \U0|ALT_INV_Mux0~0_combout\ : std_logic;

BEGIN

ww_data_in <= data_in;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\U3|ALT_INV_Mux0~0_combout\ <= NOT \U3|Mux0~0_combout\;
\U2|ALT_INV_Mux0~0_combout\ <= NOT \U2|Mux0~0_combout\;
\U1|ALT_INV_Mux0~0_combout\ <= NOT \U1|Mux0~0_combout\;
\U0|ALT_INV_Mux0~0_combout\ <= NOT \U0|Mux0~0_combout\;

-- Location: IOOBUF_X16_Y0_N16
\HEX0[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U0|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[0]~output_o\);

-- Location: IOOBUF_X14_Y0_N16
\HEX0[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U0|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[1]~output_o\);

-- Location: IOOBUF_X14_Y0_N9
\HEX0[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U0|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[2]~output_o\);

-- Location: IOOBUF_X14_Y0_N2
\HEX0[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U0|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[3]~output_o\);

-- Location: IOOBUF_X16_Y0_N2
\HEX0[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U0|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[4]~output_o\);

-- Location: IOOBUF_X14_Y0_N23
\HEX0[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U0|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[5]~output_o\);

-- Location: IOOBUF_X16_Y0_N23
\HEX0[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U0|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX0[6]~output_o\);

-- Location: IOOBUF_X21_Y0_N30
\HEX1[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[0]~output_o\);

-- Location: IOOBUF_X23_Y0_N30
\HEX1[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[1]~output_o\);

-- Location: IOOBUF_X28_Y0_N9
\HEX1[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[2]~output_o\);

-- Location: IOOBUF_X26_Y0_N2
\HEX1[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[3]~output_o\);

-- Location: IOOBUF_X23_Y0_N23
\HEX1[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[4]~output_o\);

-- Location: IOOBUF_X26_Y0_N30
\HEX1[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[5]~output_o\);

-- Location: IOOBUF_X23_Y0_N9
\HEX1[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX1[6]~output_o\);

-- Location: IOOBUF_X7_Y29_N16
\HEX2[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[0]~output_o\);

-- Location: IOOBUF_X9_Y29_N23
\HEX2[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[1]~output_o\);

-- Location: IOOBUF_X11_Y29_N30
\HEX2[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[2]~output_o\);

-- Location: IOOBUF_X9_Y29_N30
\HEX2[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[3]~output_o\);

-- Location: IOOBUF_X9_Y29_N2
\HEX2[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[4]~output_o\);

-- Location: IOOBUF_X9_Y29_N16
\HEX2[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[5]~output_o\);

-- Location: IOOBUF_X7_Y29_N2
\HEX2[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U2|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX2[6]~output_o\);

-- Location: IOOBUF_X37_Y29_N16
\HEX3[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[0]~output_o\);

-- Location: IOOBUF_X35_Y29_N23
\HEX3[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[1]~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\HEX3[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[2]~output_o\);

-- Location: IOOBUF_X35_Y29_N2
\HEX3[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[3]~output_o\);

-- Location: IOOBUF_X35_Y29_N9
\HEX3[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[4]~output_o\);

-- Location: IOOBUF_X32_Y29_N9
\HEX3[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[5]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\HEX3[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U3|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \HEX3[6]~output_o\);

-- Location: IOIBUF_X16_Y0_N29
\data_in[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(1),
	o => \data_in[1]~input_o\);

-- Location: IOIBUF_X19_Y0_N8
\data_in[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(3),
	o => \data_in[3]~input_o\);

-- Location: IOIBUF_X16_Y0_N8
\data_in[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(2),
	o => \data_in[2]~input_o\);

-- Location: IOIBUF_X19_Y0_N22
\data_in[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(0),
	o => \data_in[0]~input_o\);

-- Location: LCCOMB_X16_Y1_N24
\U0|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U0|Mux6~0_combout\ = (\data_in[3]~input_o\ & (\data_in[0]~input_o\ & (\data_in[1]~input_o\ $ (\data_in[2]~input_o\)))) # (!\data_in[3]~input_o\ & (!\data_in[1]~input_o\ & (\data_in[2]~input_o\ $ (\data_in[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[1]~input_o\,
	datab => \data_in[3]~input_o\,
	datac => \data_in[2]~input_o\,
	datad => \data_in[0]~input_o\,
	combout => \U0|Mux6~0_combout\);

-- Location: LCCOMB_X16_Y1_N26
\U0|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U0|Mux5~0_combout\ = (\data_in[1]~input_o\ & ((\data_in[0]~input_o\ & (\data_in[3]~input_o\)) # (!\data_in[0]~input_o\ & ((\data_in[2]~input_o\))))) # (!\data_in[1]~input_o\ & (\data_in[2]~input_o\ & (\data_in[3]~input_o\ $ (\data_in[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[1]~input_o\,
	datab => \data_in[3]~input_o\,
	datac => \data_in[2]~input_o\,
	datad => \data_in[0]~input_o\,
	combout => \U0|Mux5~0_combout\);

-- Location: LCCOMB_X16_Y1_N12
\U0|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U0|Mux4~0_combout\ = (\data_in[3]~input_o\ & (\data_in[2]~input_o\ & ((\data_in[1]~input_o\) # (!\data_in[0]~input_o\)))) # (!\data_in[3]~input_o\ & (\data_in[1]~input_o\ & (!\data_in[2]~input_o\ & !\data_in[0]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[1]~input_o\,
	datab => \data_in[3]~input_o\,
	datac => \data_in[2]~input_o\,
	datad => \data_in[0]~input_o\,
	combout => \U0|Mux4~0_combout\);

-- Location: LCCOMB_X16_Y1_N30
\U0|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U0|Mux3~0_combout\ = (\data_in[1]~input_o\ & ((\data_in[2]~input_o\ & ((\data_in[0]~input_o\))) # (!\data_in[2]~input_o\ & (\data_in[3]~input_o\ & !\data_in[0]~input_o\)))) # (!\data_in[1]~input_o\ & (!\data_in[3]~input_o\ & (\data_in[2]~input_o\ $ 
-- (\data_in[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[1]~input_o\,
	datab => \data_in[3]~input_o\,
	datac => \data_in[2]~input_o\,
	datad => \data_in[0]~input_o\,
	combout => \U0|Mux3~0_combout\);

-- Location: LCCOMB_X16_Y1_N16
\U0|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U0|Mux2~0_combout\ = (\data_in[1]~input_o\ & (!\data_in[3]~input_o\ & ((\data_in[0]~input_o\)))) # (!\data_in[1]~input_o\ & ((\data_in[2]~input_o\ & (!\data_in[3]~input_o\)) # (!\data_in[2]~input_o\ & ((\data_in[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[1]~input_o\,
	datab => \data_in[3]~input_o\,
	datac => \data_in[2]~input_o\,
	datad => \data_in[0]~input_o\,
	combout => \U0|Mux2~0_combout\);

-- Location: LCCOMB_X16_Y1_N10
\U0|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U0|Mux1~0_combout\ = (\data_in[1]~input_o\ & (!\data_in[3]~input_o\ & ((\data_in[0]~input_o\) # (!\data_in[2]~input_o\)))) # (!\data_in[1]~input_o\ & (\data_in[0]~input_o\ & (\data_in[3]~input_o\ $ (!\data_in[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[1]~input_o\,
	datab => \data_in[3]~input_o\,
	datac => \data_in[2]~input_o\,
	datad => \data_in[0]~input_o\,
	combout => \U0|Mux1~0_combout\);

-- Location: LCCOMB_X16_Y1_N28
\U0|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U0|Mux0~0_combout\ = (\data_in[0]~input_o\ & ((\data_in[3]~input_o\) # (\data_in[1]~input_o\ $ (\data_in[2]~input_o\)))) # (!\data_in[0]~input_o\ & ((\data_in[1]~input_o\) # (\data_in[3]~input_o\ $ (\data_in[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111010111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[1]~input_o\,
	datab => \data_in[3]~input_o\,
	datac => \data_in[2]~input_o\,
	datad => \data_in[0]~input_o\,
	combout => \U0|Mux0~0_combout\);

-- Location: IOIBUF_X23_Y0_N15
\data_in[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(4),
	o => \data_in[4]~input_o\);

-- Location: IOIBUF_X26_Y0_N15
\data_in[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(6),
	o => \data_in[6]~input_o\);

-- Location: IOIBUF_X23_Y0_N1
\data_in[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(5),
	o => \data_in[5]~input_o\);

-- Location: IOIBUF_X26_Y0_N22
\data_in[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(7),
	o => \data_in[7]~input_o\);

-- Location: LCCOMB_X23_Y1_N24
\U1|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux6~0_combout\ = (\data_in[6]~input_o\ & (!\data_in[5]~input_o\ & (\data_in[4]~input_o\ $ (!\data_in[7]~input_o\)))) # (!\data_in[6]~input_o\ & (\data_in[4]~input_o\ & (\data_in[5]~input_o\ $ (!\data_in[7]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[4]~input_o\,
	datab => \data_in[6]~input_o\,
	datac => \data_in[5]~input_o\,
	datad => \data_in[7]~input_o\,
	combout => \U1|Mux6~0_combout\);

-- Location: LCCOMB_X23_Y1_N26
\U1|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux5~0_combout\ = (\data_in[5]~input_o\ & ((\data_in[4]~input_o\ & ((\data_in[7]~input_o\))) # (!\data_in[4]~input_o\ & (\data_in[6]~input_o\)))) # (!\data_in[5]~input_o\ & (\data_in[6]~input_o\ & (\data_in[4]~input_o\ $ (\data_in[7]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[4]~input_o\,
	datab => \data_in[6]~input_o\,
	datac => \data_in[5]~input_o\,
	datad => \data_in[7]~input_o\,
	combout => \U1|Mux5~0_combout\);

-- Location: LCCOMB_X23_Y1_N28
\U1|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux4~0_combout\ = (\data_in[6]~input_o\ & (\data_in[7]~input_o\ & ((\data_in[5]~input_o\) # (!\data_in[4]~input_o\)))) # (!\data_in[6]~input_o\ & (!\data_in[4]~input_o\ & (\data_in[5]~input_o\ & !\data_in[7]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[4]~input_o\,
	datab => \data_in[6]~input_o\,
	datac => \data_in[5]~input_o\,
	datad => \data_in[7]~input_o\,
	combout => \U1|Mux4~0_combout\);

-- Location: LCCOMB_X23_Y1_N6
\U1|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux3~0_combout\ = (\data_in[5]~input_o\ & ((\data_in[4]~input_o\ & (\data_in[6]~input_o\)) # (!\data_in[4]~input_o\ & (!\data_in[6]~input_o\ & \data_in[7]~input_o\)))) # (!\data_in[5]~input_o\ & (!\data_in[7]~input_o\ & (\data_in[4]~input_o\ $ 
-- (\data_in[6]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[4]~input_o\,
	datab => \data_in[6]~input_o\,
	datac => \data_in[5]~input_o\,
	datad => \data_in[7]~input_o\,
	combout => \U1|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y1_N16
\U1|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux2~0_combout\ = (\data_in[5]~input_o\ & (\data_in[4]~input_o\ & ((!\data_in[7]~input_o\)))) # (!\data_in[5]~input_o\ & ((\data_in[6]~input_o\ & ((!\data_in[7]~input_o\))) # (!\data_in[6]~input_o\ & (\data_in[4]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[4]~input_o\,
	datab => \data_in[6]~input_o\,
	datac => \data_in[5]~input_o\,
	datad => \data_in[7]~input_o\,
	combout => \U1|Mux2~0_combout\);

-- Location: LCCOMB_X23_Y1_N10
\U1|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux1~0_combout\ = (\data_in[4]~input_o\ & (\data_in[7]~input_o\ $ (((\data_in[5]~input_o\) # (!\data_in[6]~input_o\))))) # (!\data_in[4]~input_o\ & (!\data_in[6]~input_o\ & (\data_in[5]~input_o\ & !\data_in[7]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[4]~input_o\,
	datab => \data_in[6]~input_o\,
	datac => \data_in[5]~input_o\,
	datad => \data_in[7]~input_o\,
	combout => \U1|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y1_N12
\U1|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux0~0_combout\ = (\data_in[4]~input_o\ & ((\data_in[7]~input_o\) # (\data_in[6]~input_o\ $ (\data_in[5]~input_o\)))) # (!\data_in[4]~input_o\ & ((\data_in[5]~input_o\) # (\data_in[6]~input_o\ $ (\data_in[7]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[4]~input_o\,
	datab => \data_in[6]~input_o\,
	datac => \data_in[5]~input_o\,
	datad => \data_in[7]~input_o\,
	combout => \U1|Mux0~0_combout\);

-- Location: IOIBUF_X9_Y0_N1
\data_in[11]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(11),
	o => \data_in[11]~input_o\);

-- Location: IOIBUF_X7_Y29_N22
\data_in[10]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(10),
	o => \data_in[10]~input_o\);

-- Location: IOIBUF_X11_Y29_N15
\data_in[8]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(8),
	o => \data_in[8]~input_o\);

-- Location: IOIBUF_X9_Y29_N8
\data_in[9]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(9),
	o => \data_in[9]~input_o\);

-- Location: LCCOMB_X9_Y28_N0
\U2|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U2|Mux6~0_combout\ = (\data_in[11]~input_o\ & (\data_in[8]~input_o\ & (\data_in[10]~input_o\ $ (\data_in[9]~input_o\)))) # (!\data_in[11]~input_o\ & (!\data_in[9]~input_o\ & (\data_in[10]~input_o\ $ (\data_in[8]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[11]~input_o\,
	datab => \data_in[10]~input_o\,
	datac => \data_in[8]~input_o\,
	datad => \data_in[9]~input_o\,
	combout => \U2|Mux6~0_combout\);

-- Location: LCCOMB_X9_Y28_N2
\U2|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U2|Mux5~0_combout\ = (\data_in[11]~input_o\ & ((\data_in[8]~input_o\ & ((\data_in[9]~input_o\))) # (!\data_in[8]~input_o\ & (\data_in[10]~input_o\)))) # (!\data_in[11]~input_o\ & (\data_in[10]~input_o\ & (\data_in[8]~input_o\ $ (\data_in[9]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[11]~input_o\,
	datab => \data_in[10]~input_o\,
	datac => \data_in[8]~input_o\,
	datad => \data_in[9]~input_o\,
	combout => \U2|Mux5~0_combout\);

-- Location: LCCOMB_X9_Y28_N12
\U2|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U2|Mux4~0_combout\ = (\data_in[11]~input_o\ & (\data_in[10]~input_o\ & ((\data_in[9]~input_o\) # (!\data_in[8]~input_o\)))) # (!\data_in[11]~input_o\ & (!\data_in[10]~input_o\ & (!\data_in[8]~input_o\ & \data_in[9]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[11]~input_o\,
	datab => \data_in[10]~input_o\,
	datac => \data_in[8]~input_o\,
	datad => \data_in[9]~input_o\,
	combout => \U2|Mux4~0_combout\);

-- Location: LCCOMB_X9_Y28_N6
\U2|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U2|Mux3~0_combout\ = (\data_in[9]~input_o\ & ((\data_in[10]~input_o\ & ((\data_in[8]~input_o\))) # (!\data_in[10]~input_o\ & (\data_in[11]~input_o\ & !\data_in[8]~input_o\)))) # (!\data_in[9]~input_o\ & (!\data_in[11]~input_o\ & (\data_in[10]~input_o\ $ 
-- (\data_in[8]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[11]~input_o\,
	datab => \data_in[10]~input_o\,
	datac => \data_in[8]~input_o\,
	datad => \data_in[9]~input_o\,
	combout => \U2|Mux3~0_combout\);

-- Location: LCCOMB_X9_Y28_N16
\U2|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U2|Mux2~0_combout\ = (\data_in[9]~input_o\ & (!\data_in[11]~input_o\ & ((\data_in[8]~input_o\)))) # (!\data_in[9]~input_o\ & ((\data_in[10]~input_o\ & (!\data_in[11]~input_o\)) # (!\data_in[10]~input_o\ & ((\data_in[8]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[11]~input_o\,
	datab => \data_in[10]~input_o\,
	datac => \data_in[8]~input_o\,
	datad => \data_in[9]~input_o\,
	combout => \U2|Mux2~0_combout\);

-- Location: LCCOMB_X9_Y28_N10
\U2|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U2|Mux1~0_combout\ = (\data_in[10]~input_o\ & (\data_in[8]~input_o\ & (\data_in[11]~input_o\ $ (\data_in[9]~input_o\)))) # (!\data_in[10]~input_o\ & (!\data_in[11]~input_o\ & ((\data_in[8]~input_o\) # (\data_in[9]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[11]~input_o\,
	datab => \data_in[10]~input_o\,
	datac => \data_in[8]~input_o\,
	datad => \data_in[9]~input_o\,
	combout => \U2|Mux1~0_combout\);

-- Location: LCCOMB_X9_Y28_N4
\U2|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U2|Mux0~0_combout\ = (\data_in[8]~input_o\ & ((\data_in[11]~input_o\) # (\data_in[10]~input_o\ $ (\data_in[9]~input_o\)))) # (!\data_in[8]~input_o\ & ((\data_in[9]~input_o\) # (\data_in[11]~input_o\ $ (\data_in[10]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111111100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[11]~input_o\,
	datab => \data_in[10]~input_o\,
	datac => \data_in[8]~input_o\,
	datad => \data_in[9]~input_o\,
	combout => \U2|Mux0~0_combout\);

-- Location: IOIBUF_X37_Y29_N1
\data_in[12]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(12),
	o => \data_in[12]~input_o\);

-- Location: IOIBUF_X32_Y29_N15
\data_in[14]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(14),
	o => \data_in[14]~input_o\);

-- Location: IOIBUF_X37_Y29_N22
\data_in[13]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(13),
	o => \data_in[13]~input_o\);

-- Location: IOIBUF_X35_Y29_N29
\data_in[15]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_data_in(15),
	o => \data_in[15]~input_o\);

-- Location: LCCOMB_X35_Y28_N0
\U3|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U3|Mux6~0_combout\ = (\data_in[14]~input_o\ & (!\data_in[13]~input_o\ & (\data_in[12]~input_o\ $ (!\data_in[15]~input_o\)))) # (!\data_in[14]~input_o\ & (\data_in[12]~input_o\ & (\data_in[13]~input_o\ $ (!\data_in[15]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[12]~input_o\,
	datab => \data_in[14]~input_o\,
	datac => \data_in[13]~input_o\,
	datad => \data_in[15]~input_o\,
	combout => \U3|Mux6~0_combout\);

-- Location: LCCOMB_X35_Y28_N2
\U3|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U3|Mux5~0_combout\ = (\data_in[13]~input_o\ & ((\data_in[12]~input_o\ & ((\data_in[15]~input_o\))) # (!\data_in[12]~input_o\ & (\data_in[14]~input_o\)))) # (!\data_in[13]~input_o\ & (\data_in[14]~input_o\ & (\data_in[12]~input_o\ $ 
-- (\data_in[15]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[12]~input_o\,
	datab => \data_in[14]~input_o\,
	datac => \data_in[13]~input_o\,
	datad => \data_in[15]~input_o\,
	combout => \U3|Mux5~0_combout\);

-- Location: LCCOMB_X35_Y28_N28
\U3|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U3|Mux4~0_combout\ = (\data_in[14]~input_o\ & (\data_in[15]~input_o\ & ((\data_in[13]~input_o\) # (!\data_in[12]~input_o\)))) # (!\data_in[14]~input_o\ & (!\data_in[12]~input_o\ & (\data_in[13]~input_o\ & !\data_in[15]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[12]~input_o\,
	datab => \data_in[14]~input_o\,
	datac => \data_in[13]~input_o\,
	datad => \data_in[15]~input_o\,
	combout => \U3|Mux4~0_combout\);

-- Location: LCCOMB_X35_Y28_N22
\U3|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U3|Mux3~0_combout\ = (\data_in[13]~input_o\ & ((\data_in[12]~input_o\ & (\data_in[14]~input_o\)) # (!\data_in[12]~input_o\ & (!\data_in[14]~input_o\ & \data_in[15]~input_o\)))) # (!\data_in[13]~input_o\ & (!\data_in[15]~input_o\ & (\data_in[12]~input_o\ 
-- $ (\data_in[14]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[12]~input_o\,
	datab => \data_in[14]~input_o\,
	datac => \data_in[13]~input_o\,
	datad => \data_in[15]~input_o\,
	combout => \U3|Mux3~0_combout\);

-- Location: LCCOMB_X35_Y28_N16
\U3|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U3|Mux2~0_combout\ = (\data_in[13]~input_o\ & (\data_in[12]~input_o\ & ((!\data_in[15]~input_o\)))) # (!\data_in[13]~input_o\ & ((\data_in[14]~input_o\ & ((!\data_in[15]~input_o\))) # (!\data_in[14]~input_o\ & (\data_in[12]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[12]~input_o\,
	datab => \data_in[14]~input_o\,
	datac => \data_in[13]~input_o\,
	datad => \data_in[15]~input_o\,
	combout => \U3|Mux2~0_combout\);

-- Location: LCCOMB_X35_Y28_N10
\U3|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U3|Mux1~0_combout\ = (\data_in[12]~input_o\ & (\data_in[15]~input_o\ $ (((\data_in[13]~input_o\) # (!\data_in[14]~input_o\))))) # (!\data_in[12]~input_o\ & (!\data_in[14]~input_o\ & (\data_in[13]~input_o\ & !\data_in[15]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[12]~input_o\,
	datab => \data_in[14]~input_o\,
	datac => \data_in[13]~input_o\,
	datad => \data_in[15]~input_o\,
	combout => \U3|Mux1~0_combout\);

-- Location: LCCOMB_X35_Y28_N12
\U3|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U3|Mux0~0_combout\ = (\data_in[12]~input_o\ & ((\data_in[15]~input_o\) # (\data_in[14]~input_o\ $ (\data_in[13]~input_o\)))) # (!\data_in[12]~input_o\ & ((\data_in[13]~input_o\) # (\data_in[14]~input_o\ $ (\data_in[15]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_in[12]~input_o\,
	datab => \data_in[14]~input_o\,
	datac => \data_in[13]~input_o\,
	datad => \data_in[15]~input_o\,
	combout => \U3|Mux0~0_combout\);

ww_HEX0(0) <= \HEX0[0]~output_o\;

ww_HEX0(1) <= \HEX0[1]~output_o\;

ww_HEX0(2) <= \HEX0[2]~output_o\;

ww_HEX0(3) <= \HEX0[3]~output_o\;

ww_HEX0(4) <= \HEX0[4]~output_o\;

ww_HEX0(5) <= \HEX0[5]~output_o\;

ww_HEX0(6) <= \HEX0[6]~output_o\;

ww_HEX1(0) <= \HEX1[0]~output_o\;

ww_HEX1(1) <= \HEX1[1]~output_o\;

ww_HEX1(2) <= \HEX1[2]~output_o\;

ww_HEX1(3) <= \HEX1[3]~output_o\;

ww_HEX1(4) <= \HEX1[4]~output_o\;

ww_HEX1(5) <= \HEX1[5]~output_o\;

ww_HEX1(6) <= \HEX1[6]~output_o\;

ww_HEX2(0) <= \HEX2[0]~output_o\;

ww_HEX2(1) <= \HEX2[1]~output_o\;

ww_HEX2(2) <= \HEX2[2]~output_o\;

ww_HEX2(3) <= \HEX2[3]~output_o\;

ww_HEX2(4) <= \HEX2[4]~output_o\;

ww_HEX2(5) <= \HEX2[5]~output_o\;

ww_HEX2(6) <= \HEX2[6]~output_o\;

ww_HEX3(0) <= \HEX3[0]~output_o\;

ww_HEX3(1) <= \HEX3[1]~output_o\;

ww_HEX3(2) <= \HEX3[2]~output_o\;

ww_HEX3(3) <= \HEX3[3]~output_o\;

ww_HEX3(4) <= \HEX3[4]~output_o\;

ww_HEX3(5) <= \HEX3[5]~output_o\;

ww_HEX3(6) <= \HEX3[6]~output_o\;
END structure;


