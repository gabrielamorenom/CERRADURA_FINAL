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

-- DATE "04/08/2026 09:40:54"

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

ENTITY 	estado_sistema IS
    PORT (
	S1 : IN std_logic;
	S0 : IN std_logic;
	enable : IN std_logic;
	Display_0 : OUT std_logic_vector(6 DOWNTO 0);
	Display_1 : OUT std_logic_vector(6 DOWNTO 0);
	Display_2 : OUT std_logic_vector(6 DOWNTO 0);
	Display_3 : OUT std_logic_vector(6 DOWNTO 0)
	);
END estado_sistema;

-- Design Ports Information
-- Display_0[0]	=>  Location: PIN_AB10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[1]	=>  Location: PIN_Y10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[2]	=>  Location: PIN_U9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[3]	=>  Location: PIN_R6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[4]	=>  Location: PIN_AA5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[5]	=>  Location: PIN_U11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[6]	=>  Location: PIN_R7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_1[0]	=>  Location: PIN_U7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_1[1]	=>  Location: PIN_E7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_1[2]	=>  Location: PIN_M1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_1[3]	=>  Location: PIN_AA3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_1[4]	=>  Location: PIN_AB7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_1[5]	=>  Location: PIN_T3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_1[6]	=>  Location: PIN_Y6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_2[0]	=>  Location: PIN_P8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_2[1]	=>  Location: PIN_T9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_2[2]	=>  Location: PIN_N8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_2[3]	=>  Location: PIN_R9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_2[4]	=>  Location: PIN_Y1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_2[5]	=>  Location: PIN_R11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_2[6]	=>  Location: PIN_P7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_3[0]	=>  Location: PIN_V9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_3[1]	=>  Location: PIN_AB4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_3[2]	=>  Location: PIN_AA10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_3[3]	=>  Location: PIN_AB9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_3[4]	=>  Location: PIN_V5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_3[5]	=>  Location: PIN_Y4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_3[6]	=>  Location: PIN_J7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- enable	=>  Location: PIN_AA12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- S0	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- S1	=>  Location: PIN_V6,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF estado_sistema IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_S1 : std_logic;
SIGNAL ww_S0 : std_logic;
SIGNAL ww_enable : std_logic;
SIGNAL ww_Display_0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_Display_1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_Display_2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_Display_3 : std_logic_vector(6 DOWNTO 0);
SIGNAL \Display_0[0]~output_o\ : std_logic;
SIGNAL \Display_0[1]~output_o\ : std_logic;
SIGNAL \Display_0[2]~output_o\ : std_logic;
SIGNAL \Display_0[3]~output_o\ : std_logic;
SIGNAL \Display_0[4]~output_o\ : std_logic;
SIGNAL \Display_0[5]~output_o\ : std_logic;
SIGNAL \Display_0[6]~output_o\ : std_logic;
SIGNAL \Display_1[0]~output_o\ : std_logic;
SIGNAL \Display_1[1]~output_o\ : std_logic;
SIGNAL \Display_1[2]~output_o\ : std_logic;
SIGNAL \Display_1[3]~output_o\ : std_logic;
SIGNAL \Display_1[4]~output_o\ : std_logic;
SIGNAL \Display_1[5]~output_o\ : std_logic;
SIGNAL \Display_1[6]~output_o\ : std_logic;
SIGNAL \Display_2[0]~output_o\ : std_logic;
SIGNAL \Display_2[1]~output_o\ : std_logic;
SIGNAL \Display_2[2]~output_o\ : std_logic;
SIGNAL \Display_2[3]~output_o\ : std_logic;
SIGNAL \Display_2[4]~output_o\ : std_logic;
SIGNAL \Display_2[5]~output_o\ : std_logic;
SIGNAL \Display_2[6]~output_o\ : std_logic;
SIGNAL \Display_3[0]~output_o\ : std_logic;
SIGNAL \Display_3[1]~output_o\ : std_logic;
SIGNAL \Display_3[2]~output_o\ : std_logic;
SIGNAL \Display_3[3]~output_o\ : std_logic;
SIGNAL \Display_3[4]~output_o\ : std_logic;
SIGNAL \Display_3[5]~output_o\ : std_logic;
SIGNAL \Display_3[6]~output_o\ : std_logic;
SIGNAL \enable~input_o\ : std_logic;
SIGNAL \S1~input_o\ : std_logic;
SIGNAL \S0~input_o\ : std_logic;
SIGNAL \Display_0~0_combout\ : std_logic;
SIGNAL \Display_0~1_combout\ : std_logic;
SIGNAL \Display_1~0_combout\ : std_logic;
SIGNAL \Display_1~1_combout\ : std_logic;
SIGNAL \Display_2~0_combout\ : std_logic;
SIGNAL \Display_2~1_combout\ : std_logic;
SIGNAL \Display_2~2_combout\ : std_logic;
SIGNAL \Display_3~0_combout\ : std_logic;
SIGNAL \ALT_INV_enable~input_o\ : std_logic;
SIGNAL \ALT_INV_Display_3~0_combout\ : std_logic;

BEGIN

ww_S1 <= S1;
ww_S0 <= S0;
ww_enable <= enable;
Display_0 <= ww_Display_0;
Display_1 <= ww_Display_1;
Display_2 <= ww_Display_2;
Display_3 <= ww_Display_3;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_enable~input_o\ <= NOT \enable~input_o\;
\ALT_INV_Display_3~0_combout\ <= NOT \Display_3~0_combout\;

-- Location: IOOBUF_X21_Y0_N30
\Display_0[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_enable~input_o\,
	devoe => ww_devoe,
	o => \Display_0[0]~output_o\);

-- Location: IOOBUF_X19_Y0_N9
\Display_0[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[1]~output_o\);

-- Location: IOOBUF_X9_Y0_N2
\Display_0[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[2]~output_o\);

-- Location: IOOBUF_X0_Y3_N9
\Display_0[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~1_combout\,
	devoe => ww_devoe,
	o => \Display_0[3]~output_o\);

-- Location: IOOBUF_X9_Y0_N30
\Display_0[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_enable~input_o\,
	devoe => ww_devoe,
	o => \Display_0[4]~output_o\);

-- Location: IOOBUF_X19_Y0_N30
\Display_0[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_enable~input_o\,
	devoe => ww_devoe,
	o => \Display_0[5]~output_o\);

-- Location: IOOBUF_X0_Y2_N2
\Display_0[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~1_combout\,
	devoe => ww_devoe,
	o => \Display_0[6]~output_o\);

-- Location: IOOBUF_X3_Y0_N23
\Display_1[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_1~0_combout\,
	devoe => ww_devoe,
	o => \Display_1[0]~output_o\);

-- Location: IOOBUF_X3_Y29_N23
\Display_1[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \Display_1[1]~output_o\);

-- Location: IOOBUF_X0_Y13_N23
\Display_1[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \Display_1[2]~output_o\);

-- Location: IOOBUF_X5_Y0_N2
\Display_1[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_1~1_combout\,
	devoe => ww_devoe,
	o => \Display_1[3]~output_o\);

-- Location: IOOBUF_X11_Y0_N9
\Display_1[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_enable~input_o\,
	devoe => ww_devoe,
	o => \Display_1[4]~output_o\);

-- Location: IOOBUF_X0_Y6_N16
\Display_1[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_enable~input_o\,
	devoe => ww_devoe,
	o => \Display_1[5]~output_o\);

-- Location: IOOBUF_X5_Y0_N9
\Display_1[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~0_combout\,
	devoe => ww_devoe,
	o => \Display_1[6]~output_o\);

-- Location: IOOBUF_X0_Y2_N16
\Display_2[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_2~0_combout\,
	devoe => ww_devoe,
	o => \Display_2[0]~output_o\);

-- Location: IOOBUF_X1_Y0_N9
\Display_2[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_1~1_combout\,
	devoe => ww_devoe,
	o => \Display_2[1]~output_o\);

-- Location: IOOBUF_X0_Y7_N9
\Display_2[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_2~1_combout\,
	devoe => ww_devoe,
	o => \Display_2[2]~output_o\);

-- Location: IOOBUF_X1_Y0_N30
\Display_2[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_2~2_combout\,
	devoe => ww_devoe,
	o => \Display_2[3]~output_o\);

-- Location: IOOBUF_X0_Y6_N9
\Display_2[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_enable~input_o\,
	devoe => ww_devoe,
	o => \Display_2[4]~output_o\);

-- Location: IOOBUF_X3_Y0_N2
\Display_2[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_2~0_combout\,
	devoe => ww_devoe,
	o => \Display_2[5]~output_o\);

-- Location: IOOBUF_X0_Y5_N2
\Display_2[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_enable~input_o\,
	devoe => ww_devoe,
	o => \Display_2[6]~output_o\);

-- Location: IOOBUF_X14_Y0_N23
\Display_3[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~0_combout\,
	devoe => ww_devoe,
	o => \Display_3[0]~output_o\);

-- Location: IOOBUF_X7_Y0_N2
\Display_3[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~0_combout\,
	devoe => ww_devoe,
	o => \Display_3[1]~output_o\);

-- Location: IOOBUF_X19_Y0_N2
\Display_3[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~0_combout\,
	devoe => ww_devoe,
	o => \Display_3[2]~output_o\);

-- Location: IOOBUF_X16_Y0_N2
\Display_3[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Display_0~0_combout\,
	devoe => ww_devoe,
	o => \Display_3[3]~output_o\);

-- Location: IOOBUF_X3_Y0_N30
\Display_3[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Display_3~0_combout\,
	devoe => ww_devoe,
	o => \Display_3[4]~output_o\);

-- Location: IOOBUF_X3_Y0_N9
\Display_3[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Display_3~0_combout\,
	devoe => ww_devoe,
	o => \Display_3[5]~output_o\);

-- Location: IOOBUF_X0_Y22_N16
\Display_3[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \Display_3[6]~output_o\);

-- Location: IOIBUF_X21_Y0_N8
\enable~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_enable,
	o => \enable~input_o\);

-- Location: IOIBUF_X1_Y0_N1
\S1~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_S1,
	o => \S1~input_o\);

-- Location: IOIBUF_X21_Y0_N1
\S0~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_S0,
	o => \S0~input_o\);

-- Location: LCCOMB_X3_Y1_N0
\Display_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_0~0_combout\ = ((\S0~input_o\) # (!\enable~input_o\)) # (!\S1~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \S1~input_o\,
	datac => \S0~input_o\,
	datad => \enable~input_o\,
	combout => \Display_0~0_combout\);

-- Location: LCCOMB_X3_Y1_N26
\Display_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_0~1_combout\ = (\S1~input_o\) # ((\S0~input_o\) # (!\enable~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \S1~input_o\,
	datac => \S0~input_o\,
	datad => \enable~input_o\,
	combout => \Display_0~1_combout\);

-- Location: LCCOMB_X3_Y1_N28
\Display_1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_1~0_combout\ = (\S1~input_o\ $ (!\S0~input_o\)) # (!\enable~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \S1~input_o\,
	datac => \S0~input_o\,
	datad => \enable~input_o\,
	combout => \Display_1~0_combout\);

-- Location: LCCOMB_X3_Y1_N30
\Display_1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_1~1_combout\ = ((!\S1~input_o\ & \S0~input_o\)) # (!\enable~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \S1~input_o\,
	datac => \S0~input_o\,
	datad => \enable~input_o\,
	combout => \Display_1~1_combout\);

-- Location: LCCOMB_X3_Y1_N24
\Display_2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_2~0_combout\ = ((!\S1~input_o\ & !\S0~input_o\)) # (!\enable~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \S1~input_o\,
	datac => \S0~input_o\,
	datad => \enable~input_o\,
	combout => \Display_2~0_combout\);

-- Location: LCCOMB_X3_Y1_N10
\Display_2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_2~1_combout\ = (\S1~input_o\ $ (\S0~input_o\)) # (!\enable~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \S1~input_o\,
	datac => \S0~input_o\,
	datad => \enable~input_o\,
	combout => \Display_2~1_combout\);

-- Location: LCCOMB_X3_Y1_N4
\Display_2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_2~2_combout\ = (\S1~input_o\) # (!\enable~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \S1~input_o\,
	datad => \enable~input_o\,
	combout => \Display_2~2_combout\);

-- Location: LCCOMB_X3_Y1_N22
\Display_3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Display_3~0_combout\ = (!\S0~input_o\ & \enable~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \S0~input_o\,
	datad => \enable~input_o\,
	combout => \Display_3~0_combout\);

ww_Display_0(0) <= \Display_0[0]~output_o\;

ww_Display_0(1) <= \Display_0[1]~output_o\;

ww_Display_0(2) <= \Display_0[2]~output_o\;

ww_Display_0(3) <= \Display_0[3]~output_o\;

ww_Display_0(4) <= \Display_0[4]~output_o\;

ww_Display_0(5) <= \Display_0[5]~output_o\;

ww_Display_0(6) <= \Display_0[6]~output_o\;

ww_Display_1(0) <= \Display_1[0]~output_o\;

ww_Display_1(1) <= \Display_1[1]~output_o\;

ww_Display_1(2) <= \Display_1[2]~output_o\;

ww_Display_1(3) <= \Display_1[3]~output_o\;

ww_Display_1(4) <= \Display_1[4]~output_o\;

ww_Display_1(5) <= \Display_1[5]~output_o\;

ww_Display_1(6) <= \Display_1[6]~output_o\;

ww_Display_2(0) <= \Display_2[0]~output_o\;

ww_Display_2(1) <= \Display_2[1]~output_o\;

ww_Display_2(2) <= \Display_2[2]~output_o\;

ww_Display_2(3) <= \Display_2[3]~output_o\;

ww_Display_2(4) <= \Display_2[4]~output_o\;

ww_Display_2(5) <= \Display_2[5]~output_o\;

ww_Display_2(6) <= \Display_2[6]~output_o\;

ww_Display_3(0) <= \Display_3[0]~output_o\;

ww_Display_3(1) <= \Display_3[1]~output_o\;

ww_Display_3(2) <= \Display_3[2]~output_o\;

ww_Display_3(3) <= \Display_3[3]~output_o\;

ww_Display_3(4) <= \Display_3[4]~output_o\;

ww_Display_3(5) <= \Display_3[5]~output_o\;

ww_Display_3(6) <= \Display_3[6]~output_o\;
END structure;


