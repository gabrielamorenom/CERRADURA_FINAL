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

-- DATE "04/30/2026 12:59:49"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	tecladomatricial_test IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	Fila : IN std_logic_vector(3 DOWNTO 0);
	Columna : BUFFER std_logic_vector(3 DOWNTO 0);
	Tecla : BUFFER std_logic_vector(3 DOWNTO 0);
	Display_0 : BUFFER std_logic_vector(6 DOWNTO 0)
	);
END tecladomatricial_test;

-- Design Ports Information
-- Columna[0]	=>  Location: PIN_AA2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Columna[1]	=>  Location: PIN_U7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Columna[2]	=>  Location: PIN_T8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Columna[3]	=>  Location: PIN_R9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Tecla[0]	=>  Location: PIN_P8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Tecla[1]	=>  Location: PIN_V6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Tecla[2]	=>  Location: PIN_T4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Tecla[3]	=>  Location: PIN_R8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[0]	=>  Location: PIN_R7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[1]	=>  Location: PIN_P6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[2]	=>  Location: PIN_R5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[3]	=>  Location: PIN_R6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[4]	=>  Location: PIN_V3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[5]	=>  Location: PIN_T7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Display_0[6]	=>  Location: PIN_T5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[0]	=>  Location: PIN_R11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[1]	=>  Location: PIN_U8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[2]	=>  Location: PIN_R10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[3]	=>  Location: PIN_T9,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF tecladomatricial_test IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_reset : std_logic;
SIGNAL ww_Fila : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_Columna : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_Tecla : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_Display_0 : std_logic_vector(6 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Columna[0]~output_o\ : std_logic;
SIGNAL \Columna[1]~output_o\ : std_logic;
SIGNAL \Columna[2]~output_o\ : std_logic;
SIGNAL \Columna[3]~output_o\ : std_logic;
SIGNAL \Tecla[0]~output_o\ : std_logic;
SIGNAL \Tecla[1]~output_o\ : std_logic;
SIGNAL \Tecla[2]~output_o\ : std_logic;
SIGNAL \Tecla[3]~output_o\ : std_logic;
SIGNAL \Display_0[0]~output_o\ : std_logic;
SIGNAL \Display_0[1]~output_o\ : std_logic;
SIGNAL \Display_0[2]~output_o\ : std_logic;
SIGNAL \Display_0[3]~output_o\ : std_logic;
SIGNAL \Display_0[4]~output_o\ : std_logic;
SIGNAL \Display_0[5]~output_o\ : std_logic;
SIGNAL \Display_0[6]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \col_sel[0]~1_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \col_sel[1]~0_combout\ : std_logic;
SIGNAL \Mux3~0_combout\ : std_logic;
SIGNAL \Columna[0]~reg0_q\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \Columna[1]~reg0_q\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \Columna[2]~reg0_q\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Columna[3]~reg0_q\ : std_logic;
SIGNAL \Fila[0]~input_o\ : std_logic;
SIGNAL \Fila[2]~input_o\ : std_logic;
SIGNAL \Fila[3]~input_o\ : std_logic;
SIGNAL \Fila[1]~input_o\ : std_logic;
SIGNAL \Mux7~0_combout\ : std_logic;
SIGNAL \Mux7~1_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \Mux23~0_combout\ : std_logic;
SIGNAL \Mux23~1_combout\ : std_logic;
SIGNAL \Equal0~1_combout\ : std_logic;
SIGNAL \Mux22~2_combout\ : std_logic;
SIGNAL \Mux22~6_combout\ : std_logic;
SIGNAL \Mux22~4_combout\ : std_logic;
SIGNAL \Mux22~3_combout\ : std_logic;
SIGNAL \Mux22~5_combout\ : std_logic;
SIGNAL \Mux21~0_combout\ : std_logic;
SIGNAL \Mux21~2_combout\ : std_logic;
SIGNAL \Mux21~1_combout\ : std_logic;
SIGNAL \Mux21~3_combout\ : std_logic;
SIGNAL \Mux20~3_combout\ : std_logic;
SIGNAL \Mux20~2_combout\ : std_logic;
SIGNAL \U1|Mux6~0_combout\ : std_logic;
SIGNAL \U1|Mux5~0_combout\ : std_logic;
SIGNAL \U1|Mux4~0_combout\ : std_logic;
SIGNAL \U1|Mux3~0_combout\ : std_logic;
SIGNAL \U1|Mux2~0_combout\ : std_logic;
SIGNAL \U1|Mux1~0_combout\ : std_logic;
SIGNAL \U1|Mux0~0_combout\ : std_logic;
SIGNAL tecla_sig : std_logic_vector(3 DOWNTO 0);
SIGNAL col_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL \U1|ALT_INV_Mux0~0_combout\ : std_logic;
SIGNAL \ALT_INV_Columna[3]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_Columna[2]~reg0_q\ : std_logic;
SIGNAL \ALT_INV_Columna[1]~reg0_q\ : std_logic;

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_Fila <= Fila;
Columna <= ww_Columna;
Tecla <= ww_Tecla;
Display_0 <= ww_Display_0;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reset~input_o\);
\U1|ALT_INV_Mux0~0_combout\ <= NOT \U1|Mux0~0_combout\;
\ALT_INV_Columna[3]~reg0_q\ <= NOT \Columna[3]~reg0_q\;
\ALT_INV_Columna[2]~reg0_q\ <= NOT \Columna[2]~reg0_q\;
\ALT_INV_Columna[1]~reg0_q\ <= NOT \Columna[1]~reg0_q\;

-- Location: IOOBUF_X0_Y5_N9
\Columna[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Columna[0]~reg0_q\,
	devoe => ww_devoe,
	o => \Columna[0]~output_o\);

-- Location: IOOBUF_X3_Y0_N23
\Columna[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Columna[1]~reg0_q\,
	devoe => ww_devoe,
	o => \Columna[1]~output_o\);

-- Location: IOOBUF_X1_Y0_N23
\Columna[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Columna[2]~reg0_q\,
	devoe => ww_devoe,
	o => \Columna[2]~output_o\);

-- Location: IOOBUF_X1_Y0_N30
\Columna[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_Columna[3]~reg0_q\,
	devoe => ww_devoe,
	o => \Columna[3]~output_o\);

-- Location: IOOBUF_X0_Y2_N16
\Tecla[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => tecla_sig(0),
	devoe => ww_devoe,
	o => \Tecla[0]~output_o\);

-- Location: IOOBUF_X1_Y0_N2
\Tecla[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => tecla_sig(1),
	devoe => ww_devoe,
	o => \Tecla[1]~output_o\);

-- Location: IOOBUF_X0_Y4_N23
\Tecla[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => tecla_sig(2),
	devoe => ww_devoe,
	o => \Tecla[2]~output_o\);

-- Location: IOOBUF_X0_Y2_N23
\Tecla[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => tecla_sig(3),
	devoe => ww_devoe,
	o => \Tecla[3]~output_o\);

-- Location: IOOBUF_X0_Y2_N2
\Display_0[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[0]~output_o\);

-- Location: IOOBUF_X0_Y4_N9
\Display_0[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[1]~output_o\);

-- Location: IOOBUF_X0_Y4_N16
\Display_0[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux4~0_combout\,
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
	i => \U1|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[3]~output_o\);

-- Location: IOOBUF_X0_Y4_N2
\Display_0[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[4]~output_o\);

-- Location: IOOBUF_X0_Y2_N9
\Display_0[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[5]~output_o\);

-- Location: IOOBUF_X0_Y3_N2
\Display_0[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U1|ALT_INV_Mux0~0_combout\,
	devoe => ww_devoe,
	o => \Display_0[6]~output_o\);

-- Location: IOIBUF_X0_Y14_N1
\clk~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G4
\clk~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: LCCOMB_X2_Y2_N4
\col_sel[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \col_sel[0]~1_combout\ = !col_sel(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => col_sel(0),
	combout => \col_sel[0]~1_combout\);

-- Location: IOIBUF_X0_Y14_N8
\reset~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_reset,
	o => \reset~input_o\);

-- Location: CLKCTRL_G2
\reset~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \reset~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \reset~inputclkctrl_outclk\);

-- Location: FF_X2_Y2_N5
\col_sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \col_sel[0]~1_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => col_sel(0));

-- Location: LCCOMB_X2_Y2_N6
\col_sel[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \col_sel[1]~0_combout\ = col_sel(1) $ (col_sel(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => col_sel(1),
	datad => col_sel(0),
	combout => \col_sel[1]~0_combout\);

-- Location: FF_X2_Y2_N7
\col_sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \col_sel[1]~0_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => col_sel(1));

-- Location: LCCOMB_X1_Y2_N12
\Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux3~0_combout\ = (col_sel(0)) # (col_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => col_sel(0),
	datad => col_sel(1),
	combout => \Mux3~0_combout\);

-- Location: FF_X1_Y2_N13
\Columna[0]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux3~0_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Columna[0]~reg0_q\);

-- Location: LCCOMB_X1_Y2_N30
\Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (col_sel(0) & !col_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => col_sel(0),
	datad => col_sel(1),
	combout => \Mux2~0_combout\);

-- Location: FF_X1_Y2_N31
\Columna[1]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux2~0_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Columna[1]~reg0_q\);

-- Location: LCCOMB_X1_Y2_N20
\Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (!col_sel(0) & col_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => col_sel(0),
	datad => col_sel(1),
	combout => \Mux1~0_combout\);

-- Location: FF_X1_Y2_N21
\Columna[2]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux1~0_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Columna[2]~reg0_q\);

-- Location: LCCOMB_X1_Y2_N10
\Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (col_sel(0) & col_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => col_sel(0),
	datad => col_sel(1),
	combout => \Mux0~0_combout\);

-- Location: FF_X1_Y2_N11
\Columna[3]~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux0~0_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \Columna[3]~reg0_q\);

-- Location: IOIBUF_X3_Y0_N1
\Fila[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(0),
	o => \Fila[0]~input_o\);

-- Location: IOIBUF_X1_Y0_N15
\Fila[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(2),
	o => \Fila[2]~input_o\);

-- Location: IOIBUF_X1_Y0_N8
\Fila[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(3),
	o => \Fila[3]~input_o\);

-- Location: IOIBUF_X3_Y0_N15
\Fila[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(1),
	o => \Fila[1]~input_o\);

-- Location: LCCOMB_X2_Y2_N18
\Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux7~0_combout\ = (\Fila[0]~input_o\ & ((\Fila[2]~input_o\ & (\Fila[3]~input_o\ $ (\Fila[1]~input_o\))) # (!\Fila[2]~input_o\ & (\Fila[3]~input_o\ & \Fila[1]~input_o\)))) # (!\Fila[0]~input_o\ & (\Fila[2]~input_o\ & (\Fila[3]~input_o\ & 
-- \Fila[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[0]~input_o\,
	datab => \Fila[2]~input_o\,
	datac => \Fila[3]~input_o\,
	datad => \Fila[1]~input_o\,
	combout => \Mux7~0_combout\);

-- Location: LCCOMB_X2_Y2_N0
\Mux7~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux7~1_combout\ = (\Fila[3]~input_o\ & ((\Fila[1]~input_o\) # (!\Fila[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Fila[2]~input_o\,
	datac => \Fila[3]~input_o\,
	datad => \Fila[1]~input_o\,
	combout => \Mux7~1_combout\);

-- Location: LCCOMB_X1_Y2_N4
\Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (\Fila[3]~input_o\ & \Fila[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Fila[3]~input_o\,
	datad => \Fila[2]~input_o\,
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X2_Y2_N2
\Mux23~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux23~0_combout\ = (col_sel(1) & (((\Fila[1]~input_o\) # (!\Equal0~0_combout\)))) # (!col_sel(1) & (\Mux7~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~1_combout\,
	datab => \Equal0~0_combout\,
	datac => col_sel(1),
	datad => \Fila[1]~input_o\,
	combout => \Mux23~0_combout\);

-- Location: LCCOMB_X2_Y2_N28
\Mux23~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux23~1_combout\ = (\Mux7~0_combout\ & (col_sel(0) $ (((!\Mux23~0_combout\))))) # (!\Mux7~0_combout\ & (((tecla_sig(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100001110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => col_sel(0),
	datab => \Mux7~0_combout\,
	datac => tecla_sig(0),
	datad => \Mux23~0_combout\,
	combout => \Mux23~1_combout\);

-- Location: LCCOMB_X2_Y2_N20
\Equal0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Equal0~1_combout\ = (((!\Fila[1]~input_o\) # (!\Fila[3]~input_o\)) # (!\Fila[2]~input_o\)) # (!\Fila[0]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[0]~input_o\,
	datab => \Fila[2]~input_o\,
	datac => \Fila[3]~input_o\,
	datad => \Fila[1]~input_o\,
	combout => \Equal0~1_combout\);

-- Location: FF_X2_Y2_N29
\tecla_sig[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux23~1_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	ena => \Equal0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tecla_sig(0));

-- Location: LCCOMB_X2_Y2_N26
\Mux22~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux22~2_combout\ = (\Fila[0]~input_o\ & ((\Fila[2]~input_o\ & (\Fila[3]~input_o\ $ (!\Fila[1]~input_o\))) # (!\Fila[2]~input_o\ & ((!\Fila[1]~input_o\) # (!\Fila[3]~input_o\))))) # (!\Fila[0]~input_o\ & (((!\Fila[1]~input_o\) # (!\Fila[3]~input_o\)) # 
-- (!\Fila[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001011101111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[0]~input_o\,
	datab => \Fila[2]~input_o\,
	datac => \Fila[3]~input_o\,
	datad => \Fila[1]~input_o\,
	combout => \Mux22~2_combout\);

-- Location: LCCOMB_X2_Y2_N8
\Mux22~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux22~6_combout\ = (!\Fila[0]~input_o\ & (\Fila[2]~input_o\ & \Fila[3]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[0]~input_o\,
	datab => \Fila[2]~input_o\,
	datac => \Fila[3]~input_o\,
	combout => \Mux22~6_combout\);

-- Location: LCCOMB_X2_Y2_N14
\Mux22~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux22~4_combout\ = (\Mux22~6_combout\) # ((col_sel(0)) # (!col_sel(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux22~6_combout\,
	datac => col_sel(1),
	datad => col_sel(0),
	combout => \Mux22~4_combout\);

-- Location: LCCOMB_X2_Y2_N24
\Mux22~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux22~3_combout\ = (\Fila[2]~input_o\ & ((col_sel(1)) # (\Fila[3]~input_o\ $ (col_sel(0))))) # (!\Fila[2]~input_o\ & ((col_sel(1) $ (col_sel(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[3]~input_o\,
	datab => \Fila[2]~input_o\,
	datac => col_sel(1),
	datad => col_sel(0),
	combout => \Mux22~3_combout\);

-- Location: LCCOMB_X2_Y2_N30
\Mux22~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux22~5_combout\ = (\Mux22~2_combout\ & (((tecla_sig(1))))) # (!\Mux22~2_combout\ & (\Mux22~4_combout\ & ((\Mux22~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux22~2_combout\,
	datab => \Mux22~4_combout\,
	datac => tecla_sig(1),
	datad => \Mux22~3_combout\,
	combout => \Mux22~5_combout\);

-- Location: FF_X2_Y2_N31
\tecla_sig[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux22~5_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	ena => \Equal0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tecla_sig(1));

-- Location: LCCOMB_X1_Y2_N26
\Mux21~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux21~0_combout\ = (\Mux7~0_combout\ & (\Mux7~1_combout\)) # (!\Mux7~0_combout\ & ((tecla_sig(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Mux7~0_combout\,
	datac => \Mux7~1_combout\,
	datad => tecla_sig(2),
	combout => \Mux21~0_combout\);

-- Location: LCCOMB_X2_Y2_N10
\Mux21~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux21~2_combout\ = (col_sel(0) & col_sel(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => col_sel(0),
	datad => col_sel(1),
	combout => \Mux21~2_combout\);

-- Location: LCCOMB_X2_Y2_N16
\Mux21~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux21~1_combout\ = (\Fila[1]~input_o\ & ((col_sel(1) & ((!col_sel(0)))) # (!col_sel(1) & (\Equal0~0_combout\)))) # (!\Fila[1]~input_o\ & (!col_sel(0) & (\Equal0~0_combout\ $ (col_sel(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \Fila[1]~input_o\,
	datac => col_sel(0),
	datad => col_sel(1),
	combout => \Mux21~1_combout\);

-- Location: LCCOMB_X1_Y2_N24
\Mux21~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux21~3_combout\ = (\Mux7~0_combout\ & ((\Mux21~2_combout\ & ((\Mux21~1_combout\) # (!\Mux21~0_combout\))) # (!\Mux21~2_combout\ & ((!\Mux21~1_combout\))))) # (!\Mux7~0_combout\ & (\Mux21~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001001101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux21~0_combout\,
	datab => \Mux7~0_combout\,
	datac => \Mux21~2_combout\,
	datad => \Mux21~1_combout\,
	combout => \Mux21~3_combout\);

-- Location: FF_X1_Y2_N25
\tecla_sig[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux21~3_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	ena => \Equal0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tecla_sig(2));

-- Location: LCCOMB_X2_Y2_N22
\Mux20~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux20~3_combout\ = (\Fila[3]~input_o\ & ((col_sel(1) & (\Fila[2]~input_o\)) # (!col_sel(1) & ((col_sel(0)))))) # (!\Fila[3]~input_o\ & (((!col_sel(0) & col_sel(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[3]~input_o\,
	datab => \Fila[2]~input_o\,
	datac => col_sel(0),
	datad => col_sel(1),
	combout => \Mux20~3_combout\);

-- Location: LCCOMB_X2_Y2_N12
\Mux20~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux20~2_combout\ = (\Mux7~0_combout\ & ((!\Mux20~3_combout\))) # (!\Mux7~0_combout\ & (tecla_sig(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux7~0_combout\,
	datac => tecla_sig(3),
	datad => \Mux20~3_combout\,
	combout => \Mux20~2_combout\);

-- Location: FF_X2_Y2_N13
\tecla_sig[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Mux20~2_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	ena => \Equal0~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => tecla_sig(3));

-- Location: LCCOMB_X1_Y2_N14
\U1|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux6~0_combout\ = (tecla_sig(2) & (!tecla_sig(1) & (tecla_sig(0) $ (!tecla_sig(3))))) # (!tecla_sig(2) & (tecla_sig(0) & (tecla_sig(1) $ (!tecla_sig(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tecla_sig(0),
	datab => tecla_sig(2),
	datac => tecla_sig(1),
	datad => tecla_sig(3),
	combout => \U1|Mux6~0_combout\);

-- Location: LCCOMB_X1_Y2_N28
\U1|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux5~0_combout\ = (tecla_sig(1) & ((tecla_sig(0) & ((tecla_sig(3)))) # (!tecla_sig(0) & (tecla_sig(2))))) # (!tecla_sig(1) & (tecla_sig(2) & (tecla_sig(0) $ (tecla_sig(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tecla_sig(0),
	datab => tecla_sig(2),
	datac => tecla_sig(1),
	datad => tecla_sig(3),
	combout => \U1|Mux5~0_combout\);

-- Location: LCCOMB_X1_Y2_N22
\U1|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux4~0_combout\ = (tecla_sig(2) & (tecla_sig(3) & ((tecla_sig(1)) # (!tecla_sig(0))))) # (!tecla_sig(2) & (!tecla_sig(0) & (tecla_sig(1) & !tecla_sig(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tecla_sig(0),
	datab => tecla_sig(2),
	datac => tecla_sig(1),
	datad => tecla_sig(3),
	combout => \U1|Mux4~0_combout\);

-- Location: LCCOMB_X1_Y2_N0
\U1|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux3~0_combout\ = (tecla_sig(1) & ((tecla_sig(0) & (tecla_sig(2))) # (!tecla_sig(0) & (!tecla_sig(2) & tecla_sig(3))))) # (!tecla_sig(1) & (!tecla_sig(3) & (tecla_sig(0) $ (tecla_sig(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tecla_sig(0),
	datab => tecla_sig(2),
	datac => tecla_sig(1),
	datad => tecla_sig(3),
	combout => \U1|Mux3~0_combout\);

-- Location: LCCOMB_X1_Y2_N6
\U1|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux2~0_combout\ = (tecla_sig(1) & (tecla_sig(0) & ((!tecla_sig(3))))) # (!tecla_sig(1) & ((tecla_sig(2) & ((!tecla_sig(3)))) # (!tecla_sig(2) & (tecla_sig(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tecla_sig(0),
	datab => tecla_sig(2),
	datac => tecla_sig(1),
	datad => tecla_sig(3),
	combout => \U1|Mux2~0_combout\);

-- Location: LCCOMB_X1_Y2_N16
\U1|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux1~0_combout\ = (tecla_sig(0) & (tecla_sig(3) $ (((tecla_sig(1)) # (!tecla_sig(2)))))) # (!tecla_sig(0) & (!tecla_sig(2) & (tecla_sig(1) & !tecla_sig(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tecla_sig(0),
	datab => tecla_sig(2),
	datac => tecla_sig(1),
	datad => tecla_sig(3),
	combout => \U1|Mux1~0_combout\);

-- Location: LCCOMB_X1_Y2_N18
\U1|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U1|Mux0~0_combout\ = (tecla_sig(0) & ((tecla_sig(3)) # (tecla_sig(2) $ (tecla_sig(1))))) # (!tecla_sig(0) & ((tecla_sig(1)) # (tecla_sig(2) $ (tecla_sig(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101101111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => tecla_sig(0),
	datab => tecla_sig(2),
	datac => tecla_sig(1),
	datad => tecla_sig(3),
	combout => \U1|Mux0~0_combout\);

ww_Columna(0) <= \Columna[0]~output_o\;

ww_Columna(1) <= \Columna[1]~output_o\;

ww_Columna(2) <= \Columna[2]~output_o\;

ww_Columna(3) <= \Columna[3]~output_o\;

ww_Tecla(0) <= \Tecla[0]~output_o\;

ww_Tecla(1) <= \Tecla[1]~output_o\;

ww_Tecla(2) <= \Tecla[2]~output_o\;

ww_Tecla(3) <= \Tecla[3]~output_o\;

ww_Display_0(0) <= \Display_0[0]~output_o\;

ww_Display_0(1) <= \Display_0[1]~output_o\;

ww_Display_0(2) <= \Display_0[2]~output_o\;

ww_Display_0(3) <= \Display_0[3]~output_o\;

ww_Display_0(4) <= \Display_0[4]~output_o\;

ww_Display_0(5) <= \Display_0[5]~output_o\;

ww_Display_0(6) <= \Display_0[6]~output_o\;
END structure;


