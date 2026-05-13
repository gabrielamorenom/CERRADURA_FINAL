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

-- DATE "05/06/2026 20:56:20"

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

ENTITY 	rom_horarios IS
    PORT (
	segundos : IN std_logic_vector(7 DOWNTO 0);
	horario : OUT std_logic_vector(1 DOWNTO 0)
	);
END rom_horarios;

-- Design Ports Information
-- horario[0]	=>  Location: PIN_N1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- horario[1]	=>  Location: PIN_H6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[1]	=>  Location: PIN_V5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[2]	=>  Location: PIN_J2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[0]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[3]	=>  Location: PIN_M2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[4]	=>  Location: PIN_U1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[5]	=>  Location: PIN_U2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[6]	=>  Location: PIN_M1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segundos[7]	=>  Location: PIN_V12,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF rom_horarios IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_segundos : std_logic_vector(7 DOWNTO 0);
SIGNAL ww_horario : std_logic_vector(1 DOWNTO 0);
SIGNAL \horario[0]~output_o\ : std_logic;
SIGNAL \horario[1]~output_o\ : std_logic;
SIGNAL \segundos[3]~input_o\ : std_logic;
SIGNAL \segundos[2]~input_o\ : std_logic;
SIGNAL \segundos[4]~input_o\ : std_logic;
SIGNAL \segundos[1]~input_o\ : std_logic;
SIGNAL \horario~2_combout\ : std_logic;
SIGNAL \segundos[5]~input_o\ : std_logic;
SIGNAL \segundos[0]~input_o\ : std_logic;
SIGNAL \horario~0_combout\ : std_logic;
SIGNAL \horario~1_combout\ : std_logic;
SIGNAL \segundos[6]~input_o\ : std_logic;
SIGNAL \segundos[7]~input_o\ : std_logic;
SIGNAL \horario~3_combout\ : std_logic;
SIGNAL \horario~4_combout\ : std_logic;
SIGNAL \horario~5_combout\ : std_logic;
SIGNAL \ALT_INV_horario~5_combout\ : std_logic;

BEGIN

ww_segundos <= segundos;
horario <= ww_horario;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
\ALT_INV_horario~5_combout\ <= NOT \horario~5_combout\;

-- Location: IOOBUF_X0_Y12_N23
\horario[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \horario~4_combout\,
	devoe => ww_devoe,
	o => \horario[0]~output_o\);

-- Location: IOOBUF_X0_Y25_N23
\horario[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_horario~5_combout\,
	devoe => ww_devoe,
	o => \horario[1]~output_o\);

-- Location: IOIBUF_X0_Y13_N15
\segundos[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(3),
	o => \segundos[3]~input_o\);

-- Location: IOIBUF_X0_Y20_N1
\segundos[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(2),
	o => \segundos[2]~input_o\);

-- Location: IOIBUF_X0_Y9_N15
\segundos[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(4),
	o => \segundos[4]~input_o\);

-- Location: IOIBUF_X3_Y0_N29
\segundos[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(1),
	o => \segundos[1]~input_o\);

-- Location: LCCOMB_X4_Y20_N12
\horario~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario~2_combout\ = (\segundos[3]~input_o\) # ((\segundos[2]~input_o\) # ((\segundos[4]~input_o\) # (\segundos[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \segundos[3]~input_o\,
	datab => \segundos[2]~input_o\,
	datac => \segundos[4]~input_o\,
	datad => \segundos[1]~input_o\,
	combout => \horario~2_combout\);

-- Location: IOIBUF_X0_Y9_N8
\segundos[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(5),
	o => \segundos[5]~input_o\);

-- Location: IOIBUF_X21_Y29_N8
\segundos[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(0),
	o => \segundos[0]~input_o\);

-- Location: LCCOMB_X4_Y20_N0
\horario~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario~0_combout\ = (!\segundos[3]~input_o\ & (((!\segundos[1]~input_o\) # (!\segundos[0]~input_o\)) # (!\segundos[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \segundos[3]~input_o\,
	datab => \segundos[2]~input_o\,
	datac => \segundos[0]~input_o\,
	datad => \segundos[1]~input_o\,
	combout => \horario~0_combout\);

-- Location: LCCOMB_X4_Y20_N26
\horario~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario~1_combout\ = (\segundos[4]~input_o\ & (((\horario~0_combout\)))) # (!\segundos[4]~input_o\ & (\segundos[3]~input_o\ & (\segundos[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \segundos[3]~input_o\,
	datab => \segundos[2]~input_o\,
	datac => \segundos[4]~input_o\,
	datad => \horario~0_combout\,
	combout => \horario~1_combout\);

-- Location: IOIBUF_X0_Y13_N22
\segundos[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(6),
	o => \segundos[6]~input_o\);

-- Location: IOIBUF_X23_Y0_N1
\segundos[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_segundos(7),
	o => \segundos[7]~input_o\);

-- Location: LCCOMB_X4_Y20_N6
\horario~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario~3_combout\ = (!\segundos[6]~input_o\ & !\segundos[7]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \segundos[6]~input_o\,
	datac => \segundos[7]~input_o\,
	combout => \horario~3_combout\);

-- Location: LCCOMB_X4_Y20_N24
\horario~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario~4_combout\ = (\horario~1_combout\) # (((\horario~2_combout\ & \segundos[5]~input_o\)) # (!\horario~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario~2_combout\,
	datab => \segundos[5]~input_o\,
	datac => \horario~1_combout\,
	datad => \horario~3_combout\,
	combout => \horario~4_combout\);

-- Location: LCCOMB_X4_Y20_N2
\horario~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario~5_combout\ = (\horario~3_combout\ & (!\segundos[5]~input_o\ & ((\horario~0_combout\) # (!\segundos[4]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario~3_combout\,
	datab => \segundos[5]~input_o\,
	datac => \segundos[4]~input_o\,
	datad => \horario~0_combout\,
	combout => \horario~5_combout\);

ww_horario(0) <= \horario[0]~output_o\;

ww_horario(1) <= \horario[1]~output_o\;
END structure;


