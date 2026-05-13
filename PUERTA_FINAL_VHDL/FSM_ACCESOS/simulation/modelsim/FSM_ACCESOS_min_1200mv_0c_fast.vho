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

-- DATE "05/06/2026 20:26:45"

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

ENTITY 	FSM_ACCESOS IS
    PORT (
	clk : IN std_logic;
	reset : IN std_logic;
	tecla_valida : IN std_logic;
	sensor_puerta : IN std_logic;
	acceso_ok : IN std_logic;
	digits_ok : IN std_logic;
	modo_admin : IN std_logic;
	servo_enable : OUT std_logic;
	alarma_enable : OUT std_logic;
	S1 : OUT std_logic;
	S0 : OUT std_logic;
	intentos_out : OUT std_logic_vector(1 DOWNTO 0)
	);
END FSM_ACCESOS;

-- Design Ports Information
-- servo_enable	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- alarma_enable	=>  Location: PIN_J7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- S1	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- S0	=>  Location: PIN_K8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- intentos_out[0]	=>  Location: PIN_K7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- intentos_out[1]	=>  Location: PIN_F1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- acceso_ok	=>  Location: PIN_G4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sensor_puerta	=>  Location: PIN_L8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- reset	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tecla_valida	=>  Location: PIN_G3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- modo_admin	=>  Location: PIN_F2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- digits_ok	=>  Location: PIN_H6,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF FSM_ACCESOS IS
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
SIGNAL ww_tecla_valida : std_logic;
SIGNAL ww_sensor_puerta : std_logic;
SIGNAL ww_acceso_ok : std_logic;
SIGNAL ww_digits_ok : std_logic;
SIGNAL ww_modo_admin : std_logic;
SIGNAL ww_servo_enable : std_logic;
SIGNAL ww_alarma_enable : std_logic;
SIGNAL ww_S1 : std_logic;
SIGNAL ww_S0 : std_logic;
SIGNAL ww_intentos_out : std_logic_vector(1 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \reset~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \servo_enable~output_o\ : std_logic;
SIGNAL \alarma_enable~output_o\ : std_logic;
SIGNAL \S1~output_o\ : std_logic;
SIGNAL \S0~output_o\ : std_logic;
SIGNAL \intentos_out[0]~output_o\ : std_logic;
SIGNAL \intentos_out[1]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \acceso_ok~input_o\ : std_logic;
SIGNAL \modo_admin~input_o\ : std_logic;
SIGNAL \digits_ok~input_o\ : std_logic;
SIGNAL \intentos~0_combout\ : std_logic;
SIGNAL \reset~input_o\ : std_logic;
SIGNAL \reset~inputclkctrl_outclk\ : std_logic;
SIGNAL \intentos~1_combout\ : std_logic;
SIGNAL \Selector0~6_combout\ : std_logic;
SIGNAL \sensor_puerta~input_o\ : std_logic;
SIGNAL \Selector0~4_combout\ : std_logic;
SIGNAL \tecla_valida~input_o\ : std_logic;
SIGNAL \Selector4~1_combout\ : std_logic;
SIGNAL \Selector0~1_combout\ : std_logic;
SIGNAL \Selector1~0_combout\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \Selector4~0_combout\ : std_logic;
SIGNAL \Selector4~2_combout\ : std_logic;
SIGNAL \state.CONFIG~q\ : std_logic;
SIGNAL \Selector0~2_combout\ : std_logic;
SIGNAL \Selector0~5_combout\ : std_logic;
SIGNAL \Selector0~7_combout\ : std_logic;
SIGNAL \state.IDLE~q\ : std_logic;
SIGNAL \Selector0~3_combout\ : std_logic;
SIGNAL \Selector1~1_combout\ : std_logic;
SIGNAL \state.CHECK~q\ : std_logic;
SIGNAL \Selector2~0_combout\ : std_logic;
SIGNAL \state.D_OPEN~q\ : std_logic;
SIGNAL \Selector3~0_combout\ : std_logic;
SIGNAL \Selector3~1_combout\ : std_logic;
SIGNAL \Selector3~2_combout\ : std_logic;
SIGNAL \state.ALM~q\ : std_logic;
SIGNAL \S1~0_combout\ : std_logic;
SIGNAL \S0~0_combout\ : std_logic;
SIGNAL intentos : std_logic_vector(1 DOWNTO 0);

BEGIN

ww_clk <= clk;
ww_reset <= reset;
ww_tecla_valida <= tecla_valida;
ww_sensor_puerta <= sensor_puerta;
ww_acceso_ok <= acceso_ok;
ww_digits_ok <= digits_ok;
ww_modo_admin <= modo_admin;
servo_enable <= ww_servo_enable;
alarma_enable <= ww_alarma_enable;
S1 <= ww_S1;
S0 <= ww_S0;
intentos_out <= ww_intentos_out;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);

\reset~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \reset~input_o\);

-- Location: IOOBUF_X0_Y24_N16
\servo_enable~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \state.D_OPEN~q\,
	devoe => ww_devoe,
	o => \servo_enable~output_o\);

-- Location: IOOBUF_X0_Y22_N16
\alarma_enable~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \state.ALM~q\,
	devoe => ww_devoe,
	o => \alarma_enable~output_o\);

-- Location: IOOBUF_X0_Y24_N2
\S1~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \S1~0_combout\,
	devoe => ww_devoe,
	o => \S1~output_o\);

-- Location: IOOBUF_X0_Y22_N9
\S0~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \S0~0_combout\,
	devoe => ww_devoe,
	o => \S0~output_o\);

-- Location: IOOBUF_X0_Y22_N23
\intentos_out[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => intentos(0),
	devoe => ww_devoe,
	o => \intentos_out[0]~output_o\);

-- Location: IOOBUF_X0_Y23_N2
\intentos_out[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => intentos(1),
	devoe => ww_devoe,
	o => \intentos_out[1]~output_o\);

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

-- Location: IOIBUF_X0_Y23_N8
\acceso_ok~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_acceso_ok,
	o => \acceso_ok~input_o\);

-- Location: IOIBUF_X0_Y24_N22
\modo_admin~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_modo_admin,
	o => \modo_admin~input_o\);

-- Location: IOIBUF_X0_Y25_N22
\digits_ok~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_digits_ok,
	o => \digits_ok~input_o\);

-- Location: LCCOMB_X2_Y23_N24
\intentos~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \intentos~0_combout\ = (!\acceso_ok~input_o\ & ((intentos(1)) # (!intentos(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~input_o\,
	datac => intentos(0),
	datad => intentos(1),
	combout => \intentos~0_combout\);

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

-- Location: FF_X2_Y23_N25
\intentos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \intentos~0_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	ena => \state.CHECK~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => intentos(0));

-- Location: LCCOMB_X2_Y23_N18
\intentos~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \intentos~1_combout\ = (!\acceso_ok~input_o\ & ((intentos(1)) # (intentos(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~input_o\,
	datac => intentos(1),
	datad => intentos(0),
	combout => \intentos~1_combout\);

-- Location: FF_X2_Y23_N19
\intentos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \intentos~1_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	ena => \state.CHECK~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => intentos(1));

-- Location: LCCOMB_X1_Y23_N12
\Selector0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~6_combout\ = (\state.CHECK~q\ & ((\acceso_ok~input_o\) # (intentos(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~input_o\,
	datac => \state.CHECK~q\,
	datad => intentos(1),
	combout => \Selector0~6_combout\);

-- Location: IOIBUF_X0_Y22_N1
\sensor_puerta~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sensor_puerta,
	o => \sensor_puerta~input_o\);

-- Location: LCCOMB_X1_Y23_N20
\Selector0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~4_combout\ = (!\sensor_puerta~input_o\ & (!\digits_ok~input_o\ & (!\state.IDLE~q\ & !\modo_admin~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor_puerta~input_o\,
	datab => \digits_ok~input_o\,
	datac => \state.IDLE~q\,
	datad => \modo_admin~input_o\,
	combout => \Selector0~4_combout\);

-- Location: IOIBUF_X0_Y23_N15
\tecla_valida~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tecla_valida,
	o => \tecla_valida~input_o\);

-- Location: LCCOMB_X1_Y23_N2
\Selector4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector4~1_combout\ = (\modo_admin~input_o\ & (!\sensor_puerta~input_o\ & (!\state.IDLE~q\ & !\state.CHECK~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modo_admin~input_o\,
	datab => \sensor_puerta~input_o\,
	datac => \state.IDLE~q\,
	datad => \state.CHECK~q\,
	combout => \Selector4~1_combout\);

-- Location: LCCOMB_X1_Y23_N4
\Selector0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~1_combout\ = (\state.IDLE~q\ & !\state.CHECK~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \state.IDLE~q\,
	datad => \state.CHECK~q\,
	combout => \Selector0~1_combout\);

-- Location: LCCOMB_X1_Y23_N30
\Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector1~0_combout\ = (!\state.IDLE~q\ & ((\sensor_puerta~input_o\) # ((\digits_ok~input_o\) # (\modo_admin~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor_puerta~input_o\,
	datab => \digits_ok~input_o\,
	datac => \state.IDLE~q\,
	datad => \modo_admin~input_o\,
	combout => \Selector1~0_combout\);

-- Location: LCCOMB_X1_Y23_N6
\Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = (!\state.CHECK~q\ & ((\sensor_puerta~input_o\) # ((!\state.D_OPEN~q\) # (!\state.IDLE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \sensor_puerta~input_o\,
	datab => \state.CHECK~q\,
	datac => \state.IDLE~q\,
	datad => \state.D_OPEN~q\,
	combout => \Selector0~0_combout\);

-- Location: LCCOMB_X1_Y23_N28
\Selector4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector4~0_combout\ = (!\Selector1~0_combout\ & (\Selector0~0_combout\ & ((!\Selector0~1_combout\) # (!\Selector0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~2_combout\,
	datab => \Selector0~1_combout\,
	datac => \Selector1~0_combout\,
	datad => \Selector0~0_combout\,
	combout => \Selector4~0_combout\);

-- Location: LCCOMB_X1_Y23_N14
\Selector4~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector4~2_combout\ = (\Selector4~1_combout\) # ((\state.CONFIG~q\ & \Selector4~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \Selector4~1_combout\,
	datac => \state.CONFIG~q\,
	datad => \Selector4~0_combout\,
	combout => \Selector4~2_combout\);

-- Location: FF_X1_Y23_N15
\state.CONFIG\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector4~2_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.CONFIG~q\);

-- Location: LCCOMB_X1_Y23_N16
\Selector0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~2_combout\ = (!\state.D_OPEN~q\ & ((\state.CONFIG~q\ & (!\modo_admin~input_o\)) # (!\state.CONFIG~q\ & ((\tecla_valida~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modo_admin~input_o\,
	datab => \tecla_valida~input_o\,
	datac => \state.CONFIG~q\,
	datad => \state.D_OPEN~q\,
	combout => \Selector0~2_combout\);

-- Location: LCCOMB_X1_Y23_N18
\Selector0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~5_combout\ = (!\Selector0~4_combout\ & (\Selector0~0_combout\ & ((!\Selector0~1_combout\) # (!\Selector0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~2_combout\,
	datab => \Selector0~4_combout\,
	datac => \Selector0~1_combout\,
	datad => \Selector0~0_combout\,
	combout => \Selector0~5_combout\);

-- Location: LCCOMB_X1_Y23_N26
\Selector0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~7_combout\ = (\Selector0~6_combout\) # ((\Selector0~5_combout\) # ((!\Selector0~4_combout\ & \Selector0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~6_combout\,
	datab => \Selector0~4_combout\,
	datac => \Selector0~3_combout\,
	datad => \Selector0~5_combout\,
	combout => \Selector0~7_combout\);

-- Location: FF_X1_Y23_N27
\state.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector0~7_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.IDLE~q\);

-- Location: LCCOMB_X1_Y23_N22
\Selector0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~3_combout\ = (!\state.IDLE~q\ & !\state.CHECK~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \state.IDLE~q\,
	datad => \state.CHECK~q\,
	combout => \Selector0~3_combout\);

-- Location: LCCOMB_X1_Y23_N8
\Selector1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector1~1_combout\ = (!\modo_admin~input_o\ & (\digits_ok~input_o\ & (\Selector0~3_combout\ & !\sensor_puerta~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modo_admin~input_o\,
	datab => \digits_ok~input_o\,
	datac => \Selector0~3_combout\,
	datad => \sensor_puerta~input_o\,
	combout => \Selector1~1_combout\);

-- Location: FF_X1_Y23_N9
\state.CHECK\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector1~1_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.CHECK~q\);

-- Location: LCCOMB_X1_Y23_N0
\Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector2~0_combout\ = (\acceso_ok~input_o\ & ((\state.CHECK~q\) # ((\state.D_OPEN~q\ & \sensor_puerta~input_o\)))) # (!\acceso_ok~input_o\ & (((\state.D_OPEN~q\ & \sensor_puerta~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~input_o\,
	datab => \state.CHECK~q\,
	datac => \state.D_OPEN~q\,
	datad => \sensor_puerta~input_o\,
	combout => \Selector2~0_combout\);

-- Location: FF_X1_Y23_N1
\state.D_OPEN\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector2~0_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.D_OPEN~q\);

-- Location: LCCOMB_X1_Y23_N24
\Selector3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector3~0_combout\ = (\sensor_puerta~input_o\ & (!\state.IDLE~q\ & !\state.CHECK~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \sensor_puerta~input_o\,
	datac => \state.IDLE~q\,
	datad => \state.CHECK~q\,
	combout => \Selector3~0_combout\);

-- Location: LCCOMB_X2_Y23_N28
\Selector3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector3~1_combout\ = (!\acceso_ok~input_o\ & (intentos(1) & \state.CHECK~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~input_o\,
	datab => intentos(1),
	datad => \state.CHECK~q\,
	combout => \Selector3~1_combout\);

-- Location: LCCOMB_X1_Y23_N10
\Selector3~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector3~2_combout\ = (\Selector3~0_combout\) # ((\Selector3~1_combout\) # ((\state.ALM~q\ & \Selector4~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector3~0_combout\,
	datab => \Selector3~1_combout\,
	datac => \state.ALM~q\,
	datad => \Selector4~0_combout\,
	combout => \Selector3~2_combout\);

-- Location: FF_X1_Y23_N11
\state.ALM\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Selector3~2_combout\,
	clrn => \reset~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \state.ALM~q\);

-- Location: LCCOMB_X1_Y24_N16
\S1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \S1~0_combout\ = (\state.D_OPEN~q\) # (\state.ALM~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \state.D_OPEN~q\,
	datac => \state.ALM~q\,
	combout => \S1~0_combout\);

-- Location: LCCOMB_X1_Y22_N16
\S0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \S0~0_combout\ = (\state.ALM~q\) # (\state.CHECK~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \state.ALM~q\,
	datad => \state.CHECK~q\,
	combout => \S0~0_combout\);

ww_servo_enable <= \servo_enable~output_o\;

ww_alarma_enable <= \alarma_enable~output_o\;

ww_S1 <= \S1~output_o\;

ww_S0 <= \S0~output_o\;

ww_intentos_out(0) <= \intentos_out[0]~output_o\;

ww_intentos_out(1) <= \intentos_out[1]~output_o\;
END structure;


