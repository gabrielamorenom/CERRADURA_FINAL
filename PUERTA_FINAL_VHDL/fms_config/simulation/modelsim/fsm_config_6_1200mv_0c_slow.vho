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

-- DATE "05/07/2026 17:02:06"

-- 
-- Device: Altera EP3C16F484C6 Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIII;
LIBRARY IEEE;
LIBRARY STD;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIII.CYCLONEIII_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.STD_LOGIC_ARITH.ALL;
USE STD.STANDARD.ALL;

ENTITY 	fsm_config IS
    PORT (
	clk_sys : IN std_logic;
	rst_n : IN std_logic;
	modo_admin : IN std_logic;
	tecla_hex : IN std_logic_vector(3 DOWNTO 0);
	tecla_ok : IN std_logic;
	franja_actual : IN std_logic_vector(1 DOWNTO 0);
	clave_ingresada : IN std_logic_vector(15 DOWNTO 0);
	acceso_permitido : OUT std_logic;
	datos_guardados : OUT std_logic;
	usuario_eliminado : OUT std_logic;
	usuario_habilitado : OUT std_logic;
	indice_usuario : OUT std_logic_vector(1 DOWNTO 0);
	usuario_cargado : OUT std_logic;
	mascara_horario : OUT std_logic_vector(3 DOWNTO 0);
	modo_edicion_hora : OUT std_logic;
	total_digitos : OUT STD.STANDARD.integer range 0 TO 4;
	buffer_clave : OUT std_logic_vector(15 DOWNTO 0)
	);
END fsm_config;

-- Design Ports Information
-- acceso_permitido	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- datos_guardados	=>  Location: PIN_G11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- usuario_eliminado	=>  Location: PIN_D17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- usuario_habilitado	=>  Location: PIN_G14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- indice_usuario[0]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- indice_usuario[1]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- usuario_cargado	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- mascara_horario[0]	=>  Location: PIN_C17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- mascara_horario[1]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- mascara_horario[2]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- mascara_horario[3]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- modo_edicion_hora	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- total_digitos[0]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- total_digitos[1]	=>  Location: PIN_C10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- total_digitos[2]	=>  Location: PIN_A6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[0]	=>  Location: PIN_B6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[1]	=>  Location: PIN_B9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[2]	=>  Location: PIN_B10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[3]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[4]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[5]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[6]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[7]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[8]	=>  Location: PIN_A10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[9]	=>  Location: PIN_E12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[10]	=>  Location: PIN_E13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[11]	=>  Location: PIN_E10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[12]	=>  Location: PIN_D10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[13]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[14]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- buffer_clave[15]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[1]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[0]	=>  Location: PIN_C15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[3]	=>  Location: PIN_H15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[2]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[4]	=>  Location: PIN_A9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[5]	=>  Location: PIN_AB10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[7]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[6]	=>  Location: PIN_H14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- franja_actual[1]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- franja_actual[0]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[8]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[9]	=>  Location: PIN_H11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[11]	=>  Location: PIN_A18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[10]	=>  Location: PIN_A8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[13]	=>  Location: PIN_B7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[12]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[15]	=>  Location: PIN_A7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clave_ingresada[14]	=>  Location: PIN_B8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk_sys	=>  Location: PIN_G2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tecla_ok	=>  Location: PIN_D13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- modo_admin	=>  Location: PIN_G13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- rst_n	=>  Location: PIN_G1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tecla_hex[1]	=>  Location: PIN_B15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tecla_hex[3]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tecla_hex[2]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- tecla_hex[0]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF fsm_config IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk_sys : std_logic;
SIGNAL ww_rst_n : std_logic;
SIGNAL ww_modo_admin : std_logic;
SIGNAL ww_tecla_hex : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_tecla_ok : std_logic;
SIGNAL ww_franja_actual : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_clave_ingresada : std_logic_vector(15 DOWNTO 0);
SIGNAL ww_acceso_permitido : std_logic;
SIGNAL ww_datos_guardados : std_logic;
SIGNAL ww_usuario_eliminado : std_logic;
SIGNAL ww_usuario_habilitado : std_logic;
SIGNAL ww_indice_usuario : std_logic_vector(1 DOWNTO 0);
SIGNAL ww_usuario_cargado : std_logic;
SIGNAL ww_mascara_horario : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_modo_edicion_hora : std_logic;
SIGNAL ww_total_digitos : std_logic_vector(2 DOWNTO 0);
SIGNAL ww_buffer_clave : std_logic_vector(15 DOWNTO 0);
SIGNAL \clk_sys~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \rst_n~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \acceso_permitido~output_o\ : std_logic;
SIGNAL \datos_guardados~output_o\ : std_logic;
SIGNAL \usuario_eliminado~output_o\ : std_logic;
SIGNAL \usuario_habilitado~output_o\ : std_logic;
SIGNAL \indice_usuario[0]~output_o\ : std_logic;
SIGNAL \indice_usuario[1]~output_o\ : std_logic;
SIGNAL \usuario_cargado~output_o\ : std_logic;
SIGNAL \mascara_horario[0]~output_o\ : std_logic;
SIGNAL \mascara_horario[1]~output_o\ : std_logic;
SIGNAL \mascara_horario[2]~output_o\ : std_logic;
SIGNAL \mascara_horario[3]~output_o\ : std_logic;
SIGNAL \modo_edicion_hora~output_o\ : std_logic;
SIGNAL \total_digitos[0]~output_o\ : std_logic;
SIGNAL \total_digitos[1]~output_o\ : std_logic;
SIGNAL \total_digitos[2]~output_o\ : std_logic;
SIGNAL \buffer_clave[0]~output_o\ : std_logic;
SIGNAL \buffer_clave[1]~output_o\ : std_logic;
SIGNAL \buffer_clave[2]~output_o\ : std_logic;
SIGNAL \buffer_clave[3]~output_o\ : std_logic;
SIGNAL \buffer_clave[4]~output_o\ : std_logic;
SIGNAL \buffer_clave[5]~output_o\ : std_logic;
SIGNAL \buffer_clave[6]~output_o\ : std_logic;
SIGNAL \buffer_clave[7]~output_o\ : std_logic;
SIGNAL \buffer_clave[8]~output_o\ : std_logic;
SIGNAL \buffer_clave[9]~output_o\ : std_logic;
SIGNAL \buffer_clave[10]~output_o\ : std_logic;
SIGNAL \buffer_clave[11]~output_o\ : std_logic;
SIGNAL \buffer_clave[12]~output_o\ : std_logic;
SIGNAL \buffer_clave[13]~output_o\ : std_logic;
SIGNAL \buffer_clave[14]~output_o\ : std_logic;
SIGNAL \buffer_clave[15]~output_o\ : std_logic;
SIGNAL \clave_ingresada[6]~input_o\ : std_logic;
SIGNAL \clave_ingresada[7]~input_o\ : std_logic;
SIGNAL \clk_sys~input_o\ : std_logic;
SIGNAL \clk_sys~inputclkctrl_outclk\ : std_logic;
SIGNAL \tecla_hex[3]~input_o\ : std_logic;
SIGNAL \tecla_hex[1]~input_o\ : std_logic;
SIGNAL \tecla_hex[0]~input_o\ : std_logic;
SIGNAL \tecla_hex[2]~input_o\ : std_logic;
SIGNAL \Selector24~2_combout\ : std_logic;
SIGNAL \modo_admin~input_o\ : std_logic;
SIGNAL \tecla_ok~input_o\ : std_logic;
SIGNAL \tecla_prev~feeder_combout\ : std_logic;
SIGNAL \rst_n~input_o\ : std_logic;
SIGNAL \rst_n~inputclkctrl_outclk\ : std_logic;
SIGNAL \tecla_prev~q\ : std_logic;
SIGNAL \tecla_pulso~combout\ : std_logic;
SIGNAL \Mux34~0_combout\ : std_logic;
SIGNAL \estado~12_combout\ : std_logic;
SIGNAL \Mux2~0_combout\ : std_logic;
SIGNAL \estado~7_combout\ : std_logic;
SIGNAL \estado~13_combout\ : std_logic;
SIGNAL \estado.IDENTIFICAR_MODIFICACION~q\ : std_logic;
SIGNAL \Mux40~0_combout\ : std_logic;
SIGNAL \Selector0~0_combout\ : std_logic;
SIGNAL \estado~10_combout\ : std_logic;
SIGNAL \estado~11_combout\ : std_logic;
SIGNAL \estado.IDENTIFICACION_USUARIOS~q\ : std_logic;
SIGNAL \Selector23~1_combout\ : std_logic;
SIGNAL \Selector21~0_combout\ : std_logic;
SIGNAL \Mux0~0_combout\ : std_logic;
SIGNAL \Selector24~0_combout\ : std_logic;
SIGNAL \Selector24~3_combout\ : std_logic;
SIGNAL \Selector24~1_combout\ : std_logic;
SIGNAL \Selector24~4_combout\ : std_logic;
SIGNAL \clave_temp[1]~0_combout\ : std_logic;
SIGNAL \editar_horario_i~q\ : std_logic;
SIGNAL \Selector21~1_combout\ : std_logic;
SIGNAL \Selector23~0_combout\ : std_logic;
SIGNAL \Mux31~0_combout\ : std_logic;
SIGNAL \Selector22~0_combout\ : std_logic;
SIGNAL \Selector23~2_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \Selector22~1_combout\ : std_logic;
SIGNAL \Selector22~2_combout\ : std_logic;
SIGNAL \Selector21~4_combout\ : std_logic;
SIGNAL \Selector21~2_combout\ : std_logic;
SIGNAL \Selector21~3_combout\ : std_logic;
SIGNAL \Selector21~5_combout\ : std_logic;
SIGNAL \Mux59~0_combout\ : std_logic;
SIGNAL \Selector17~0_combout\ : std_logic;
SIGNAL \Selector17~1_combout\ : std_logic;
SIGNAL \Selector17~2_combout\ : std_logic;
SIGNAL \Selector13~0_combout\ : std_logic;
SIGNAL \Selector13~1_combout\ : std_logic;
SIGNAL \claves_ram[3][15]~0_combout\ : std_logic;
SIGNAL \estado~8_combout\ : std_logic;
SIGNAL \estado~9_combout\ : std_logic;
SIGNAL \estado.ACTUALIZAR_REGISTRO~q\ : std_logic;
SIGNAL \datos_guardados~0_combout\ : std_logic;
SIGNAL \Mux1~0_combout\ : std_logic;
SIGNAL \usuario_sel[1]~2_combout\ : std_logic;
SIGNAL \usuario_sel[1]~1_combout\ : std_logic;
SIGNAL \usuario_sel[1]~3_combout\ : std_logic;
SIGNAL \usuario_sel[1]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[0][15]~1_combout\ : std_logic;
SIGNAL \claves_ram[0][15]~2_combout\ : std_logic;
SIGNAL \claves_ram[0][7]~q\ : std_logic;
SIGNAL \Selector18~0_combout\ : std_logic;
SIGNAL \Selector18~1_combout\ : std_logic;
SIGNAL \Selector14~0_combout\ : std_logic;
SIGNAL \Selector14~1_combout\ : std_logic;
SIGNAL \claves_ram[0][6]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[0][6]~q\ : std_logic;
SIGNAL \acceso_ok~3_combout\ : std_logic;
SIGNAL \Selector20~0_combout\ : std_logic;
SIGNAL \Selector20~1_combout\ : std_logic;
SIGNAL \claves_ram[0][0]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[0][0]~q\ : std_logic;
SIGNAL \clave_ingresada[0]~input_o\ : std_logic;
SIGNAL \Selector19~1_combout\ : std_logic;
SIGNAL \Selector19~0_combout\ : std_logic;
SIGNAL \Selector19~2_combout\ : std_logic;
SIGNAL \claves_ram[0][1]~q\ : std_logic;
SIGNAL \clave_ingresada[1]~input_o\ : std_logic;
SIGNAL \acceso_ok~0_combout\ : std_logic;
SIGNAL \clave_ingresada[5]~input_o\ : std_logic;
SIGNAL \Selector16~0_combout\ : std_logic;
SIGNAL \Selector16~1_combout\ : std_logic;
SIGNAL \claves_ram[0][4]~9_combout\ : std_logic;
SIGNAL \claves_ram[0][4]~q\ : std_logic;
SIGNAL \clave_ingresada[4]~input_o\ : std_logic;
SIGNAL \Selector15~0_combout\ : std_logic;
SIGNAL \Selector15~1_combout\ : std_logic;
SIGNAL \claves_ram[0][5]~10_combout\ : std_logic;
SIGNAL \claves_ram[0][5]~q\ : std_logic;
SIGNAL \acceso_ok~2_combout\ : std_logic;
SIGNAL \clave_ingresada[2]~input_o\ : std_logic;
SIGNAL \claves_ram[0][2]~8_combout\ : std_logic;
SIGNAL \claves_ram[0][2]~q\ : std_logic;
SIGNAL \claves_ram[0][3]~q\ : std_logic;
SIGNAL \clave_ingresada[3]~input_o\ : std_logic;
SIGNAL \acceso_ok~1_combout\ : std_logic;
SIGNAL \acceso_ok~4_combout\ : std_logic;
SIGNAL \clave_ingresada[13]~input_o\ : std_logic;
SIGNAL \Selector12~0_combout\ : std_logic;
SIGNAL \Selector12~1_combout\ : std_logic;
SIGNAL \Selector8~0_combout\ : std_logic;
SIGNAL \Selector8~1_combout\ : std_logic;
SIGNAL \claves_ram[0][12]~12_combout\ : std_logic;
SIGNAL \claves_ram[0][12]~q\ : std_logic;
SIGNAL \Selector11~0_combout\ : std_logic;
SIGNAL \Selector11~1_combout\ : std_logic;
SIGNAL \Selector7~0_combout\ : std_logic;
SIGNAL \Selector7~1_combout\ : std_logic;
SIGNAL \claves_ram[0][13]~q\ : std_logic;
SIGNAL \clave_ingresada[12]~input_o\ : std_logic;
SIGNAL \acceso_ok~7_combout\ : std_logic;
SIGNAL \clave_ingresada[15]~input_o\ : std_logic;
SIGNAL \clave_ingresada[14]~input_o\ : std_logic;
SIGNAL \Selector9~0_combout\ : std_logic;
SIGNAL \Selector9~1_combout\ : std_logic;
SIGNAL \Selector5~0_combout\ : std_logic;
SIGNAL \Selector5~1_combout\ : std_logic;
SIGNAL \claves_ram[0][15]~q\ : std_logic;
SIGNAL \Selector10~0_combout\ : std_logic;
SIGNAL \Selector10~1_combout\ : std_logic;
SIGNAL \Selector6~0_combout\ : std_logic;
SIGNAL \Selector6~1_combout\ : std_logic;
SIGNAL \claves_ram[0][14]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[0][14]~q\ : std_logic;
SIGNAL \acceso_ok~8_combout\ : std_logic;
SIGNAL \clave_ingresada[9]~input_o\ : std_logic;
SIGNAL \claves_ram[0][9]~11_combout\ : std_logic;
SIGNAL \claves_ram[0][9]~q\ : std_logic;
SIGNAL \claves_ram[0][8]~q\ : std_logic;
SIGNAL \clave_ingresada[8]~input_o\ : std_logic;
SIGNAL \acceso_ok~5_combout\ : std_logic;
SIGNAL \clave_ingresada[10]~input_o\ : std_logic;
SIGNAL \claves_ram[0][10]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[0][10]~q\ : std_logic;
SIGNAL \claves_ram[0][11]~q\ : std_logic;
SIGNAL \clave_ingresada[11]~input_o\ : std_logic;
SIGNAL \acceso_ok~6_combout\ : std_logic;
SIGNAL \acceso_ok~9_combout\ : std_logic;
SIGNAL \claves_ram[0][15]~3_combout\ : std_logic;
SIGNAL \usuarios_on[0]~2_combout\ : std_logic;
SIGNAL \usuarios_on[0]~8_combout\ : std_logic;
SIGNAL \Mux39~0_combout\ : std_logic;
SIGNAL \usuarios_on[1]~3_combout\ : std_logic;
SIGNAL \usuarios_on[0]~4_combout\ : std_logic;
SIGNAL \franja_actual[1]~input_o\ : std_logic;
SIGNAL \horario_temp~7_combout\ : std_logic;
SIGNAL \horario_temp~6_combout\ : std_logic;
SIGNAL \horario_temp~8_combout\ : std_logic;
SIGNAL \horario_temp~23_combout\ : std_logic;
SIGNAL \horario_temp~24_combout\ : std_logic;
SIGNAL \horario_temp~28_combout\ : std_logic;
SIGNAL \Mux29~0_combout\ : std_logic;
SIGNAL \horarios_ram[3][3]~12_combout\ : std_logic;
SIGNAL \Decoder0~2_combout\ : std_logic;
SIGNAL \horarios_ram[3][3]~3_combout\ : std_logic;
SIGNAL \horarios_ram[3][3]~q\ : std_logic;
SIGNAL \horario_temp~25_combout\ : std_logic;
SIGNAL \horarios_ram[2][3]~8_combout\ : std_logic;
SIGNAL \Decoder0~1_combout\ : std_logic;
SIGNAL \horarios_ram[2][3]~2_combout\ : std_logic;
SIGNAL \horarios_ram[2][3]~q\ : std_logic;
SIGNAL \horarios_ram[1][3]~feeder_combout\ : std_logic;
SIGNAL \Decoder0~0_combout\ : std_logic;
SIGNAL \horarios_ram[1][3]~1_combout\ : std_logic;
SIGNAL \horarios_ram[1][3]~q\ : std_logic;
SIGNAL \horario_temp~26_combout\ : std_logic;
SIGNAL \horario_temp~27_combout\ : std_logic;
SIGNAL \horario_temp~29_combout\ : std_logic;
SIGNAL \horario_temp~30_combout\ : std_logic;
SIGNAL \horarios_ram[0][3]~5_combout\ : std_logic;
SIGNAL \horarios_ram[0][3]~0_combout\ : std_logic;
SIGNAL \horarios_ram[0][3]~q\ : std_logic;
SIGNAL \horarios_ram[1][0]~q\ : std_logic;
SIGNAL \horarios_ram[2][0]~feeder_combout\ : std_logic;
SIGNAL \horarios_ram[2][0]~q\ : std_logic;
SIGNAL \horario_temp~4_combout\ : std_logic;
SIGNAL \horarios_ram[3][0]~11_combout\ : std_logic;
SIGNAL \horarios_ram[3][0]~q\ : std_logic;
SIGNAL \horario_temp~3_combout\ : std_logic;
SIGNAL \Mux32~0_combout\ : std_logic;
SIGNAL \horario_temp~2_combout\ : std_logic;
SIGNAL \horario_temp~5_combout\ : std_logic;
SIGNAL \horario_temp~9_combout\ : std_logic;
SIGNAL \horario_temp~10_combout\ : std_logic;
SIGNAL \horario_temp~11_combout\ : std_logic;
SIGNAL \horarios_ram[0][0]~4_combout\ : std_logic;
SIGNAL \horarios_ram[0][0]~q\ : std_logic;
SIGNAL \horario_temp~16_combout\ : std_logic;
SIGNAL \horario_temp~17_combout\ : std_logic;
SIGNAL \horario_temp~12_combout\ : std_logic;
SIGNAL \horario_temp~31_combout\ : std_logic;
SIGNAL \horarios_ram[3][1]~9_combout\ : std_logic;
SIGNAL \horarios_ram[3][1]~q\ : std_logic;
SIGNAL \horario_temp~13_combout\ : std_logic;
SIGNAL \horarios_ram[2][1]~q\ : std_logic;
SIGNAL \horarios_ram[1][1]~6_combout\ : std_logic;
SIGNAL \horarios_ram[1][1]~q\ : std_logic;
SIGNAL \horario_temp~14_combout\ : std_logic;
SIGNAL \horario_temp~15_combout\ : std_logic;
SIGNAL \horario_temp~18_combout\ : std_logic;
SIGNAL \horarios_ram[0][1]~q\ : std_logic;
SIGNAL \franja_actual[0]~input_o\ : std_logic;
SIGNAL \Mux65~0_combout\ : std_logic;
SIGNAL \Mux30~0_combout\ : std_logic;
SIGNAL \horario_temp~19_combout\ : std_logic;
SIGNAL \horarios_ram[1][2]~feeder_combout\ : std_logic;
SIGNAL \horarios_ram[1][2]~q\ : std_logic;
SIGNAL \horarios_ram[2][2]~7_combout\ : std_logic;
SIGNAL \horarios_ram[2][2]~q\ : std_logic;
SIGNAL \horario_temp~21_combout\ : std_logic;
SIGNAL \horarios_ram[3][2]~10_combout\ : std_logic;
SIGNAL \horarios_ram[3][2]~q\ : std_logic;
SIGNAL \horario_temp~20_combout\ : std_logic;
SIGNAL \horario_temp~22_combout\ : std_logic;
SIGNAL \horarios_ram[0][2]~q\ : std_logic;
SIGNAL \Mux65~1_combout\ : std_logic;
SIGNAL \acceso_ok~10_combout\ : std_logic;
SIGNAL \usuarios_on[2]~6_combout\ : std_logic;
SIGNAL \Mux67~0_combout\ : std_logic;
SIGNAL \Mux67~1_combout\ : std_logic;
SIGNAL \claves_ram[1][15]~4_combout\ : std_logic;
SIGNAL \claves_ram[2][15]~6_combout\ : std_logic;
SIGNAL \claves_ram[2][6]~q\ : std_logic;
SIGNAL \claves_ram[2][7]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[2][7]~q\ : std_logic;
SIGNAL \acceso_ok~25_combout\ : std_logic;
SIGNAL \claves_ram[2][1]~21_combout\ : std_logic;
SIGNAL \claves_ram[2][1]~q\ : std_logic;
SIGNAL \claves_ram[2][0]~q\ : std_logic;
SIGNAL \acceso_ok~22_combout\ : std_logic;
SIGNAL \claves_ram[2][2]~q\ : std_logic;
SIGNAL \claves_ram[2][3]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[2][3]~q\ : std_logic;
SIGNAL \acceso_ok~23_combout\ : std_logic;
SIGNAL \claves_ram[2][4]~22_combout\ : std_logic;
SIGNAL \claves_ram[2][4]~q\ : std_logic;
SIGNAL \claves_ram[2][5]~23_combout\ : std_logic;
SIGNAL \claves_ram[2][5]~q\ : std_logic;
SIGNAL \acceso_ok~24_combout\ : std_logic;
SIGNAL \acceso_ok~26_combout\ : std_logic;
SIGNAL \claves_ram[2][9]~q\ : std_logic;
SIGNAL \claves_ram[2][8]~24_combout\ : std_logic;
SIGNAL \claves_ram[2][8]~q\ : std_logic;
SIGNAL \acceso_ok~27_combout\ : std_logic;
SIGNAL \claves_ram[2][15]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[2][15]~q\ : std_logic;
SIGNAL \claves_ram[2][14]~q\ : std_logic;
SIGNAL \acceso_ok~30_combout\ : std_logic;
SIGNAL \claves_ram[2][12]~q\ : std_logic;
SIGNAL \claves_ram[2][13]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[2][13]~q\ : std_logic;
SIGNAL \acceso_ok~29_combout\ : std_logic;
SIGNAL \claves_ram[2][11]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[2][11]~q\ : std_logic;
SIGNAL \claves_ram[2][10]~q\ : std_logic;
SIGNAL \acceso_ok~28_combout\ : std_logic;
SIGNAL \acceso_ok~31_combout\ : std_logic;
SIGNAL \acceso_ok~32_combout\ : std_logic;
SIGNAL \Mux68~0_combout\ : std_logic;
SIGNAL \Mux68~1_combout\ : std_logic;
SIGNAL \claves_ram[3][15]~7_combout\ : std_logic;
SIGNAL \claves_ram[3][5]~q\ : std_logic;
SIGNAL \claves_ram[3][4]~27_combout\ : std_logic;
SIGNAL \claves_ram[3][4]~q\ : std_logic;
SIGNAL \acceso_ok~35_combout\ : std_logic;
SIGNAL \claves_ram[3][2]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[3][2]~q\ : std_logic;
SIGNAL \claves_ram[3][3]~26_combout\ : std_logic;
SIGNAL \claves_ram[3][3]~q\ : std_logic;
SIGNAL \acceso_ok~34_combout\ : std_logic;
SIGNAL \claves_ram[3][0]~25_combout\ : std_logic;
SIGNAL \claves_ram[3][0]~q\ : std_logic;
SIGNAL \claves_ram[3][1]~q\ : std_logic;
SIGNAL \acceso_ok~33_combout\ : std_logic;
SIGNAL \claves_ram[3][6]~q\ : std_logic;
SIGNAL \claves_ram[3][7]~28_combout\ : std_logic;
SIGNAL \claves_ram[3][7]~q\ : std_logic;
SIGNAL \acceso_ok~36_combout\ : std_logic;
SIGNAL \acceso_ok~37_combout\ : std_logic;
SIGNAL \usuarios_on[3]~7_combout\ : std_logic;
SIGNAL \claves_ram[3][14]~q\ : std_logic;
SIGNAL \claves_ram[3][15]~32_combout\ : std_logic;
SIGNAL \claves_ram[3][15]~q\ : std_logic;
SIGNAL \acceso_ok~41_combout\ : std_logic;
SIGNAL \claves_ram[3][11]~30_combout\ : std_logic;
SIGNAL \claves_ram[3][11]~q\ : std_logic;
SIGNAL \claves_ram[3][10]~q\ : std_logic;
SIGNAL \acceso_ok~39_combout\ : std_logic;
SIGNAL \claves_ram[3][12]~31_combout\ : std_logic;
SIGNAL \claves_ram[3][12]~q\ : std_logic;
SIGNAL \claves_ram[3][13]~q\ : std_logic;
SIGNAL \acceso_ok~40_combout\ : std_logic;
SIGNAL \claves_ram[3][9]~q\ : std_logic;
SIGNAL \claves_ram[3][8]~29_combout\ : std_logic;
SIGNAL \claves_ram[3][8]~q\ : std_logic;
SIGNAL \acceso_ok~38_combout\ : std_logic;
SIGNAL \acceso_ok~42_combout\ : std_logic;
SIGNAL \acceso_ok~43_combout\ : std_logic;
SIGNAL \usuarios_on[1]~5_combout\ : std_logic;
SIGNAL \claves_ram[1][15]~5_combout\ : std_logic;
SIGNAL \claves_ram[1][9]~q\ : std_logic;
SIGNAL \claves_ram[1][8]~18_combout\ : std_logic;
SIGNAL \claves_ram[1][8]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[1][8]~q\ : std_logic;
SIGNAL \acceso_ok~16_combout\ : std_logic;
SIGNAL \claves_ram[1][15]~q\ : std_logic;
SIGNAL \claves_ram[1][14]~20_combout\ : std_logic;
SIGNAL \claves_ram[1][14]~q\ : std_logic;
SIGNAL \acceso_ok~19_combout\ : std_logic;
SIGNAL \claves_ram[1][12]~q\ : std_logic;
SIGNAL \claves_ram[1][13]~feeder_combout\ : std_logic;
SIGNAL \claves_ram[1][13]~q\ : std_logic;
SIGNAL \acceso_ok~18_combout\ : std_logic;
SIGNAL \claves_ram[1][10]~19_combout\ : std_logic;
SIGNAL \claves_ram[1][10]~q\ : std_logic;
SIGNAL \claves_ram[1][11]~q\ : std_logic;
SIGNAL \acceso_ok~17_combout\ : std_logic;
SIGNAL \acceso_ok~20_combout\ : std_logic;
SIGNAL \claves_ram[1][2]~15_combout\ : std_logic;
SIGNAL \claves_ram[1][2]~q\ : std_logic;
SIGNAL \claves_ram[1][3]~q\ : std_logic;
SIGNAL \acceso_ok~12_combout\ : std_logic;
SIGNAL \claves_ram[1][4]~q\ : std_logic;
SIGNAL \claves_ram[1][5]~16_combout\ : std_logic;
SIGNAL \claves_ram[1][5]~q\ : std_logic;
SIGNAL \acceso_ok~13_combout\ : std_logic;
SIGNAL \claves_ram[1][7]~q\ : std_logic;
SIGNAL \claves_ram[1][6]~17_combout\ : std_logic;
SIGNAL \claves_ram[1][6]~q\ : std_logic;
SIGNAL \acceso_ok~14_combout\ : std_logic;
SIGNAL \claves_ram[1][1]~14_combout\ : std_logic;
SIGNAL \claves_ram[1][1]~q\ : std_logic;
SIGNAL \claves_ram[1][0]~13_combout\ : std_logic;
SIGNAL \claves_ram[1][0]~q\ : std_logic;
SIGNAL \acceso_ok~11_combout\ : std_logic;
SIGNAL \acceso_ok~15_combout\ : std_logic;
SIGNAL \Mux66~0_combout\ : std_logic;
SIGNAL \Mux66~1_combout\ : std_logic;
SIGNAL \acceso_ok~21_combout\ : std_logic;
SIGNAL \acceso_ok~44_combout\ : std_logic;
SIGNAL \datos_guardados~reg0_q\ : std_logic;
SIGNAL \usuario_eliminado~0_combout\ : std_logic;
SIGNAL \usuario_eliminado~reg0_q\ : std_logic;
SIGNAL \Mux69~0_combout\ : std_logic;
SIGNAL \Mux69~1_combout\ : std_logic;
SIGNAL \Selector0~1_combout\ : std_logic;
SIGNAL \usuario_listo~q\ : std_logic;
SIGNAL usuarios_on : std_logic_vector(3 DOWNTO 0);
SIGNAL usuario_sel : std_logic_vector(1 DOWNTO 0);
SIGNAL horario_temp : std_logic_vector(3 DOWNTO 0);
SIGNAL contador_digits : std_logic_vector(2 DOWNTO 0);
SIGNAL clave_temp : std_logic_vector(15 DOWNTO 0);
SIGNAL \ALT_INV_rst_n~inputclkctrl_outclk\ : std_logic;
SIGNAL \ALT_INV_modo_admin~input_o\ : std_logic;

BEGIN

ww_clk_sys <= clk_sys;
ww_rst_n <= rst_n;
ww_modo_admin <= modo_admin;
ww_tecla_hex <= tecla_hex;
ww_tecla_ok <= tecla_ok;
ww_franja_actual <= franja_actual;
ww_clave_ingresada <= clave_ingresada;
acceso_permitido <= ww_acceso_permitido;
datos_guardados <= ww_datos_guardados;
usuario_eliminado <= ww_usuario_eliminado;
usuario_habilitado <= ww_usuario_habilitado;
indice_usuario <= ww_indice_usuario;
usuario_cargado <= ww_usuario_cargado;
mascara_horario <= ww_mascara_horario;
modo_edicion_hora <= ww_modo_edicion_hora;
total_digitos <= IEEE.STD_LOGIC_ARITH.CONV_INTEGER(UNSIGNED(ww_total_digitos));
buffer_clave <= ww_buffer_clave;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk_sys~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk_sys~input_o\);

\rst_n~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \rst_n~input_o\);
\ALT_INV_rst_n~inputclkctrl_outclk\ <= NOT \rst_n~inputclkctrl_outclk\;
\ALT_INV_modo_admin~input_o\ <= NOT \modo_admin~input_o\;

-- Location: IOOBUF_X35_Y29_N9
\acceso_permitido~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \acceso_ok~44_combout\,
	devoe => ww_devoe,
	o => \acceso_permitido~output_o\);

-- Location: IOOBUF_X14_Y29_N16
\datos_guardados~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \datos_guardados~reg0_q\,
	devoe => ww_devoe,
	o => \datos_guardados~output_o\);

-- Location: IOOBUF_X37_Y29_N16
\usuario_eliminado~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \usuario_eliminado~reg0_q\,
	devoe => ww_devoe,
	o => \usuario_eliminado~output_o\);

-- Location: IOOBUF_X37_Y29_N9
\usuario_habilitado~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \Mux69~1_combout\,
	devoe => ww_devoe,
	o => \usuario_habilitado~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\indice_usuario[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => usuario_sel(0),
	devoe => ww_devoe,
	o => \indice_usuario[0]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\indice_usuario[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => usuario_sel(1),
	devoe => ww_devoe,
	o => \indice_usuario[1]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\usuario_cargado~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \usuario_listo~q\,
	devoe => ww_devoe,
	o => \usuario_cargado~output_o\);

-- Location: IOOBUF_X35_Y29_N16
\mascara_horario[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => horario_temp(0),
	devoe => ww_devoe,
	o => \mascara_horario[0]~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\mascara_horario[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => horario_temp(1),
	devoe => ww_devoe,
	o => \mascara_horario[1]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\mascara_horario[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => horario_temp(2),
	devoe => ww_devoe,
	o => \mascara_horario[2]~output_o\);

-- Location: IOOBUF_X28_Y29_N23
\mascara_horario[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => horario_temp(3),
	devoe => ww_devoe,
	o => \mascara_horario[3]~output_o\);

-- Location: IOOBUF_X28_Y29_N30
\modo_edicion_hora~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \editar_horario_i~q\,
	devoe => ww_devoe,
	o => \modo_edicion_hora~output_o\);

-- Location: IOOBUF_X37_Y29_N23
\total_digitos[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => contador_digits(0),
	devoe => ww_devoe,
	o => \total_digitos[0]~output_o\);

-- Location: IOOBUF_X14_Y29_N9
\total_digitos[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => contador_digits(1),
	devoe => ww_devoe,
	o => \total_digitos[1]~output_o\);

-- Location: IOOBUF_X11_Y29_N16
\total_digitos[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => contador_digits(2),
	devoe => ww_devoe,
	o => \total_digitos[2]~output_o\);

-- Location: IOOBUF_X11_Y29_N23
\buffer_clave[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(0),
	devoe => ww_devoe,
	o => \buffer_clave[0]~output_o\);

-- Location: IOOBUF_X14_Y29_N2
\buffer_clave[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(1),
	devoe => ww_devoe,
	o => \buffer_clave[1]~output_o\);

-- Location: IOOBUF_X16_Y29_N23
\buffer_clave[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(2),
	devoe => ww_devoe,
	o => \buffer_clave[2]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\buffer_clave[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(3),
	devoe => ww_devoe,
	o => \buffer_clave[3]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\buffer_clave[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(4),
	devoe => ww_devoe,
	o => \buffer_clave[4]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\buffer_clave[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(5),
	devoe => ww_devoe,
	o => \buffer_clave[5]~output_o\);

-- Location: IOOBUF_X32_Y29_N23
\buffer_clave[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(6),
	devoe => ww_devoe,
	o => \buffer_clave[6]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\buffer_clave[7]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(7),
	devoe => ww_devoe,
	o => \buffer_clave[7]~output_o\);

-- Location: IOOBUF_X16_Y29_N16
\buffer_clave[8]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(8),
	devoe => ww_devoe,
	o => \buffer_clave[8]~output_o\);

-- Location: IOOBUF_X21_Y29_N16
\buffer_clave[9]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(9),
	devoe => ww_devoe,
	o => \buffer_clave[9]~output_o\);

-- Location: IOOBUF_X23_Y29_N16
\buffer_clave[10]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(10),
	devoe => ww_devoe,
	o => \buffer_clave[10]~output_o\);

-- Location: IOOBUF_X16_Y29_N9
\buffer_clave[11]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(11),
	devoe => ww_devoe,
	o => \buffer_clave[11]~output_o\);

-- Location: IOOBUF_X16_Y29_N2
\buffer_clave[12]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(12),
	devoe => ww_devoe,
	o => \buffer_clave[12]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\buffer_clave[13]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(13),
	devoe => ww_devoe,
	o => \buffer_clave[13]~output_o\);

-- Location: IOOBUF_X21_Y29_N30
\buffer_clave[14]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(14),
	devoe => ww_devoe,
	o => \buffer_clave[14]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\buffer_clave[15]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => clave_temp(15),
	devoe => ww_devoe,
	o => \buffer_clave[15]~output_o\);

-- Location: IOIBUF_X35_Y29_N29
\clave_ingresada[6]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(6),
	o => \clave_ingresada[6]~input_o\);

-- Location: IOIBUF_X30_Y29_N15
\clave_ingresada[7]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(7),
	o => \clave_ingresada[7]~input_o\);

-- Location: IOIBUF_X0_Y14_N1
\clk_sys~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk_sys,
	o => \clk_sys~input_o\);

-- Location: CLKCTRL_G4
\clk_sys~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk_sys~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk_sys~inputclkctrl_outclk\);

-- Location: IOIBUF_X28_Y29_N1
\tecla_hex[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tecla_hex(3),
	o => \tecla_hex[3]~input_o\);

-- Location: IOIBUF_X26_Y29_N29
\tecla_hex[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tecla_hex(1),
	o => \tecla_hex[1]~input_o\);

-- Location: IOIBUF_X26_Y29_N15
\tecla_hex[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tecla_hex(0),
	o => \tecla_hex[0]~input_o\);

-- Location: IOIBUF_X30_Y29_N22
\tecla_hex[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tecla_hex(2),
	o => \tecla_hex[2]~input_o\);

-- Location: LCCOMB_X26_Y27_N14
\Selector24~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector24~2_combout\ = (\tecla_hex[3]~input_o\) # (\tecla_hex[2]~input_o\ $ (((!\tecla_hex[1]~input_o\ & !\tecla_hex[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111010101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[2]~input_o\,
	combout => \Selector24~2_combout\);

-- Location: IOIBUF_X30_Y29_N8
\modo_admin~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_modo_admin,
	o => \modo_admin~input_o\);

-- Location: IOIBUF_X23_Y29_N8
\tecla_ok~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_tecla_ok,
	o => \tecla_ok~input_o\);

-- Location: LCCOMB_X23_Y28_N6
\tecla_prev~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tecla_prev~feeder_combout\ = \tecla_ok~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \tecla_ok~input_o\,
	combout => \tecla_prev~feeder_combout\);

-- Location: IOIBUF_X0_Y14_N8
\rst_n~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_rst_n,
	o => \rst_n~input_o\);

-- Location: CLKCTRL_G2
\rst_n~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \rst_n~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \rst_n~inputclkctrl_outclk\);

-- Location: FF_X23_Y28_N7
tecla_prev : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \tecla_prev~feeder_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \tecla_prev~q\);

-- Location: LCCOMB_X23_Y28_N30
tecla_pulso : cycloneiii_lcell_comb
-- Equation(s):
-- \tecla_pulso~combout\ = (\tecla_prev~q\) # (!\tecla_ok~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_ok~input_o\,
	datad => \tecla_prev~q\,
	combout => \tecla_pulso~combout\);

-- Location: LCCOMB_X26_Y27_N20
\Mux34~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux34~0_combout\ = (\tecla_hex[3]~input_o\ & (\tecla_hex[1]~input_o\ & (\tecla_hex[0]~input_o\ $ (!\tecla_hex[2]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[2]~input_o\,
	combout => \Mux34~0_combout\);

-- Location: LCCOMB_X26_Y27_N30
\estado~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \estado~12_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (\modo_admin~input_o\ & ((\tecla_pulso~combout\) # (!\Mux34~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => \Mux34~0_combout\,
	datac => \tecla_pulso~combout\,
	datad => \modo_admin~input_o\,
	combout => \estado~12_combout\);

-- Location: LCCOMB_X27_Y27_N22
\Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux2~0_combout\ = (!\tecla_hex[3]~input_o\ & (\tecla_hex[2]~input_o\ $ (((\tecla_hex[1]~input_o\) # (\tecla_hex[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000101010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[2]~input_o\,
	combout => \Mux2~0_combout\);

-- Location: LCCOMB_X27_Y27_N4
\estado~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \estado~7_combout\ = (!\estado.IDENTIFICACION_USUARIOS~q\ & \modo_admin~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \estado.IDENTIFICACION_USUARIOS~q\,
	datad => \modo_admin~input_o\,
	combout => \estado~7_combout\);

-- Location: LCCOMB_X26_Y27_N26
\estado~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \estado~13_combout\ = (\estado~12_combout\) # ((\Mux2~0_combout\ & (!\tecla_pulso~combout\ & \estado~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado~12_combout\,
	datab => \Mux2~0_combout\,
	datac => \tecla_pulso~combout\,
	datad => \estado~7_combout\,
	combout => \estado~13_combout\);

-- Location: FF_X26_Y27_N27
\estado.IDENTIFICAR_MODIFICACION\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \estado~13_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado.IDENTIFICAR_MODIFICACION~q\);

-- Location: LCCOMB_X27_Y27_N28
\Mux40~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux40~0_combout\ = (\tecla_hex[3]~input_o\ & (\tecla_hex[1]~input_o\ & (!\tecla_hex[0]~input_o\ & !\tecla_hex[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[2]~input_o\,
	combout => \Mux40~0_combout\);

-- Location: LCCOMB_X26_Y27_N6
\Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & !\Mux40~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \estado.IDENTIFICAR_MODIFICACION~q\,
	datad => \Mux40~0_combout\,
	combout => \Selector0~0_combout\);

-- Location: LCCOMB_X26_Y27_N18
\estado~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \estado~10_combout\ = (!\Selector0~0_combout\ & (!\tecla_pulso~combout\ & ((\estado.IDENTIFICACION_USUARIOS~q\) # (!\Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~0_combout\,
	datab => \estado.IDENTIFICACION_USUARIOS~q\,
	datac => \tecla_pulso~combout\,
	datad => \Mux2~0_combout\,
	combout => \estado~10_combout\);

-- Location: LCCOMB_X26_Y27_N12
\estado~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \estado~11_combout\ = (\modo_admin~input_o\ & (!\estado~10_combout\ & ((\estado.IDENTIFICACION_USUARIOS~q\) # (!\tecla_pulso~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modo_admin~input_o\,
	datab => \tecla_pulso~combout\,
	datac => \estado.IDENTIFICACION_USUARIOS~q\,
	datad => \estado~10_combout\,
	combout => \estado~11_combout\);

-- Location: FF_X26_Y27_N13
\estado.IDENTIFICACION_USUARIOS\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \estado~11_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado.IDENTIFICACION_USUARIOS~q\);

-- Location: LCCOMB_X26_Y27_N0
\Selector23~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector23~1_combout\ = (\Selector24~2_combout\ & !\estado.IDENTIFICACION_USUARIOS~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Selector24~2_combout\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \Selector23~1_combout\);

-- Location: LCCOMB_X26_Y28_N16
\Selector21~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector21~0_combout\ = ((!\tecla_hex[1]~input_o\ & ((\tecla_hex[0]~input_o\) # (!\tecla_hex[2]~input_o\)))) # (!\tecla_hex[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[2]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[3]~input_o\,
	combout => \Selector21~0_combout\);

-- Location: LCCOMB_X26_Y28_N30
\Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux0~0_combout\ = (\tecla_hex[0]~input_o\ & \tecla_hex[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[1]~input_o\,
	combout => \Mux0~0_combout\);

-- Location: LCCOMB_X24_Y27_N10
\Selector24~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector24~0_combout\ = (\tecla_hex[0]~input_o\) # ((!\tecla_hex[3]~input_o\) # (!\tecla_hex[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \tecla_hex[0]~input_o\,
	datac => \tecla_hex[1]~input_o\,
	datad => \tecla_hex[3]~input_o\,
	combout => \Selector24~0_combout\);

-- Location: LCCOMB_X23_Y27_N6
\Selector24~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector24~3_combout\ = (\Selector24~2_combout\ & (((\estado.IDENTIFICAR_MODIFICACION~q\ & \Selector24~0_combout\)) # (!\estado.IDENTIFICACION_USUARIOS~q\))) # (!\Selector24~2_combout\ & (\estado.IDENTIFICAR_MODIFICACION~q\ & (\Selector24~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector24~2_combout\,
	datab => \estado.IDENTIFICAR_MODIFICACION~q\,
	datac => \Selector24~0_combout\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \Selector24~3_combout\);

-- Location: LCCOMB_X23_Y27_N2
\Selector24~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector24~1_combout\ = (\tecla_hex[3]~input_o\ & (\tecla_hex[1]~input_o\ & (\tecla_hex[2]~input_o\ & \estado.IDENTIFICAR_MODIFICACION~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[2]~input_o\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \Selector24~1_combout\);

-- Location: LCCOMB_X23_Y27_N4
\Selector24~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector24~4_combout\ = (\editar_horario_i~q\ & (\Selector24~3_combout\)) # (!\editar_horario_i~q\ & (((!\tecla_hex[0]~input_o\ & \Selector24~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector24~3_combout\,
	datab => \tecla_hex[0]~input_o\,
	datac => \editar_horario_i~q\,
	datad => \Selector24~1_combout\,
	combout => \Selector24~4_combout\);

-- Location: LCCOMB_X22_Y28_N16
\clave_temp[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \clave_temp[1]~0_combout\ = ((\tecla_ok~input_o\ & !\tecla_prev~q\)) # (!\modo_admin~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \modo_admin~input_o\,
	datac => \tecla_ok~input_o\,
	datad => \tecla_prev~q\,
	combout => \clave_temp[1]~0_combout\);

-- Location: FF_X23_Y27_N5
editar_horario_i : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector24~4_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \editar_horario_i~q\);

-- Location: LCCOMB_X23_Y27_N0
\Selector21~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector21~1_combout\ = (!\editar_horario_i~q\ & (((!\tecla_hex[2]~input_o\ & !\tecla_hex[1]~input_o\)) # (!\tecla_hex[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[2]~input_o\,
	datac => \editar_horario_i~q\,
	datad => \tecla_hex[1]~input_o\,
	combout => \Selector21~1_combout\);

-- Location: LCCOMB_X22_Y28_N10
\Selector23~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector23~0_combout\ = (\Selector21~0_combout\ & (!\Mux59~0_combout\ & \estado.IDENTIFICAR_MODIFICACION~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~0_combout\,
	datac => \Mux59~0_combout\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \Selector23~0_combout\);

-- Location: LCCOMB_X21_Y27_N14
\Mux31~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux31~0_combout\ = (\tecla_hex[2]~input_o\ & \tecla_hex[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \tecla_hex[2]~input_o\,
	datad => \tecla_hex[1]~input_o\,
	combout => \Mux31~0_combout\);

-- Location: LCCOMB_X22_Y27_N22
\Selector22~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector22~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & ((\Mux59~0_combout\) # ((\Mux31~0_combout\ & !\Selector21~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => \Mux31~0_combout\,
	datac => \Selector21~0_combout\,
	datad => \Mux59~0_combout\,
	combout => \Selector22~0_combout\);

-- Location: LCCOMB_X22_Y28_N28
\Selector23~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector23~2_combout\ = (contador_digits(0) & (((\Selector23~1_combout\) # (\Selector22~0_combout\)))) # (!contador_digits(0) & (\Selector23~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~0_combout\,
	datab => \Selector23~1_combout\,
	datac => contador_digits(0),
	datad => \Selector22~0_combout\,
	combout => \Selector23~2_combout\);

-- Location: FF_X22_Y28_N29
\contador_digits[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector23~2_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_digits(0));

-- Location: LCCOMB_X22_Y28_N20
\Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = contador_digits(1) $ (contador_digits(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => contador_digits(1),
	datad => contador_digits(0),
	combout => \Add0~0_combout\);

-- Location: LCCOMB_X22_Y28_N2
\Selector22~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector22~1_combout\ = (\Selector21~0_combout\ & (\Add0~0_combout\ & (!\Mux59~0_combout\ & \estado.IDENTIFICAR_MODIFICACION~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~0_combout\,
	datab => \Add0~0_combout\,
	datac => \Mux59~0_combout\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \Selector22~1_combout\);

-- Location: LCCOMB_X22_Y28_N18
\Selector22~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector22~2_combout\ = (\Selector22~1_combout\) # ((contador_digits(1) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector22~1_combout\,
	datac => contador_digits(1),
	datad => \Selector22~0_combout\,
	combout => \Selector22~2_combout\);

-- Location: FF_X22_Y28_N19
\contador_digits[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector22~2_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_digits(1));

-- Location: LCCOMB_X22_Y28_N0
\Selector21~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector21~4_combout\ = (contador_digits(2)) # ((\Selector21~1_combout\ & (contador_digits(1) & contador_digits(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~1_combout\,
	datab => contador_digits(1),
	datac => contador_digits(2),
	datad => contador_digits(0),
	combout => \Selector21~4_combout\);

-- Location: LCCOMB_X22_Y28_N8
\Selector21~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector21~2_combout\ = (\tecla_hex[1]~input_o\ & (contador_digits(2) & ((\tecla_hex[2]~input_o\) # (\tecla_hex[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => contador_digits(2),
	datac => \tecla_hex[2]~input_o\,
	datad => \tecla_hex[0]~input_o\,
	combout => \Selector21~2_combout\);

-- Location: LCCOMB_X22_Y28_N14
\Selector21~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector21~3_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & ((\Selector21~2_combout\) # ((contador_digits(2) & \Selector23~1_combout\)))) # (!\estado.IDENTIFICAR_MODIFICACION~q\ & (contador_digits(2) & ((\Selector23~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => contador_digits(2),
	datac => \Selector21~2_combout\,
	datad => \Selector23~1_combout\,
	combout => \Selector21~3_combout\);

-- Location: LCCOMB_X22_Y28_N4
\Selector21~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector21~5_combout\ = (\Selector21~3_combout\) # ((\Selector21~0_combout\ & (\Selector21~4_combout\ & \estado.IDENTIFICAR_MODIFICACION~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~0_combout\,
	datab => \Selector21~4_combout\,
	datac => \Selector21~3_combout\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \Selector21~5_combout\);

-- Location: FF_X22_Y28_N5
\contador_digits[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector21~5_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => contador_digits(2));

-- Location: LCCOMB_X23_Y27_N26
\Mux59~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux59~0_combout\ = (\Selector21~0_combout\ & (((contador_digits(2)) # (!\Selector21~1_combout\)))) # (!\Selector21~0_combout\ & (\Mux0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~0_combout\,
	datab => \Mux0~0_combout\,
	datac => contador_digits(2),
	datad => \Selector21~1_combout\,
	combout => \Mux59~0_combout\);

-- Location: LCCOMB_X26_Y27_N2
\Selector17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector17~0_combout\ = (\tecla_hex[2]~input_o\ & ((\tecla_hex[1]~input_o\ & ((!clave_temp(3)))) # (!\tecla_hex[1]~input_o\ & (!\tecla_hex[0]~input_o\)))) # (!\tecla_hex[2]~input_o\ & (\tecla_hex[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[2]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => clave_temp(3),
	combout => \Selector17~0_combout\);

-- Location: LCCOMB_X26_Y27_N28
\Selector17~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector17~1_combout\ = (\Mux59~0_combout\ & (((clave_temp(3))))) # (!\Mux59~0_combout\ & (\tecla_hex[3]~input_o\ & (!\Selector17~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \Selector17~0_combout\,
	datac => \Mux59~0_combout\,
	datad => clave_temp(3),
	combout => \Selector17~1_combout\);

-- Location: LCCOMB_X26_Y27_N10
\Selector17~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector17~2_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & ((\Selector17~1_combout\) # ((\Selector23~1_combout\ & clave_temp(3))))) # (!\estado.IDENTIFICAR_MODIFICACION~q\ & (\Selector23~1_combout\ & (clave_temp(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => \Selector23~1_combout\,
	datac => clave_temp(3),
	datad => \Selector17~1_combout\,
	combout => \Selector17~2_combout\);

-- Location: FF_X26_Y27_N11
\clave_temp[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector17~2_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(3));

-- Location: LCCOMB_X21_Y27_N8
\Selector13~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector13~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (\Selector21~0_combout\ & (!\Mux59~0_combout\ & clave_temp(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => \Selector21~0_combout\,
	datac => \Mux59~0_combout\,
	datad => clave_temp(3),
	combout => \Selector13~0_combout\);

-- Location: LCCOMB_X21_Y27_N24
\Selector13~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector13~1_combout\ = (\Selector13~0_combout\) # ((clave_temp(7) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector13~0_combout\,
	datac => clave_temp(7),
	datad => \Selector22~0_combout\,
	combout => \Selector13~1_combout\);

-- Location: FF_X21_Y27_N25
\clave_temp[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector13~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(7));

-- Location: LCCOMB_X22_Y28_N6
\claves_ram[3][15]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][15]~0_combout\ = (!contador_digits(0) & (contador_digits(2) & !contador_digits(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => contador_digits(0),
	datac => contador_digits(2),
	datad => contador_digits(1),
	combout => \claves_ram[3][15]~0_combout\);

-- Location: LCCOMB_X23_Y28_N10
\estado~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \estado~8_combout\ = (\tecla_pulso~combout\ & (((\estado.ACTUALIZAR_REGISTRO~q\)))) # (!\tecla_pulso~combout\ & (\tecla_hex[0]~input_o\ & ((\Selector24~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[0]~input_o\,
	datab => \estado.ACTUALIZAR_REGISTRO~q\,
	datac => \tecla_pulso~combout\,
	datad => \Selector24~1_combout\,
	combout => \estado~8_combout\);

-- Location: LCCOMB_X23_Y28_N4
\estado~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \estado~9_combout\ = (\modo_admin~input_o\ & \estado~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \modo_admin~input_o\,
	datad => \estado~8_combout\,
	combout => \estado~9_combout\);

-- Location: FF_X23_Y28_N5
\estado.ACTUALIZAR_REGISTRO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \estado~9_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \estado.ACTUALIZAR_REGISTRO~q\);

-- Location: LCCOMB_X23_Y28_N28
\datos_guardados~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \datos_guardados~0_combout\ = (\tecla_ok~input_o\ & (\estado.ACTUALIZAR_REGISTRO~q\ & !\tecla_prev~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_ok~input_o\,
	datac => \estado.ACTUALIZAR_REGISTRO~q\,
	datad => \tecla_prev~q\,
	combout => \datos_guardados~0_combout\);

-- Location: LCCOMB_X26_Y28_N2
\Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux1~0_combout\ = (!\tecla_hex[0]~input_o\ & \tecla_hex[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[1]~input_o\,
	combout => \Mux1~0_combout\);

-- Location: LCCOMB_X26_Y27_N4
\usuario_sel[1]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuario_sel[1]~2_combout\ = (\modo_admin~input_o\ & \tecla_ok~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modo_admin~input_o\,
	datac => \tecla_ok~input_o\,
	combout => \usuario_sel[1]~2_combout\);

-- Location: LCCOMB_X26_Y28_N8
\usuario_sel[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuario_sel[1]~1_combout\ = (!\tecla_hex[3]~input_o\ & (\tecla_hex[2]~input_o\ $ (((\tecla_hex[1]~input_o\) # (\tecla_hex[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[2]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[3]~input_o\,
	combout => \usuario_sel[1]~1_combout\);

-- Location: LCCOMB_X26_Y28_N18
\usuario_sel[1]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuario_sel[1]~3_combout\ = (\usuario_sel[1]~2_combout\ & (\usuario_sel[1]~1_combout\ & (!\tecla_prev~q\ & !\estado.IDENTIFICACION_USUARIOS~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \usuario_sel[1]~2_combout\,
	datab => \usuario_sel[1]~1_combout\,
	datac => \tecla_prev~q\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \usuario_sel[1]~3_combout\);

-- Location: FF_X26_Y28_N3
\usuario_sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Mux1~0_combout\,
	asdata => VCC,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sload => \tecla_hex[2]~input_o\,
	ena => \usuario_sel[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => usuario_sel(0));

-- Location: LCCOMB_X26_Y28_N4
\usuario_sel[1]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuario_sel[1]~feeder_combout\ = \Mux0~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux0~0_combout\,
	combout => \usuario_sel[1]~feeder_combout\);

-- Location: FF_X26_Y28_N5
\usuario_sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \usuario_sel[1]~feeder_combout\,
	asdata => VCC,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sload => \tecla_hex[2]~input_o\,
	ena => \usuario_sel[1]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => usuario_sel(1));

-- Location: LCCOMB_X22_Y28_N12
\claves_ram[0][15]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][15]~1_combout\ = (\modo_admin~input_o\ & (!\rst_n~input_o\ & !usuario_sel(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \modo_admin~input_o\,
	datac => \rst_n~input_o\,
	datad => usuario_sel(1),
	combout => \claves_ram[0][15]~1_combout\);

-- Location: LCCOMB_X22_Y28_N26
\claves_ram[0][15]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][15]~2_combout\ = (\claves_ram[3][15]~0_combout\ & (\datos_guardados~0_combout\ & (!usuario_sel(0) & \claves_ram[0][15]~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[3][15]~0_combout\,
	datab => \datos_guardados~0_combout\,
	datac => usuario_sel(0),
	datad => \claves_ram[0][15]~1_combout\,
	combout => \claves_ram[0][15]~2_combout\);

-- Location: FF_X23_Y26_N23
\claves_ram[0][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(7),
	sload => VCC,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][7]~q\);

-- Location: LCCOMB_X21_Y27_N16
\Selector18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector18~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (\tecla_hex[2]~input_o\ & (!\Mux59~0_combout\ & \Selector21~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => \tecla_hex[2]~input_o\,
	datac => \Mux59~0_combout\,
	datad => \Selector21~0_combout\,
	combout => \Selector18~0_combout\);

-- Location: LCCOMB_X21_Y27_N0
\Selector18~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector18~1_combout\ = (\Selector18~0_combout\) # ((clave_temp(2) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector22~0_combout\,
	datac => clave_temp(2),
	datad => \Selector18~0_combout\,
	combout => \Selector18~1_combout\);

-- Location: FF_X21_Y27_N1
\clave_temp[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector18~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(2));

-- Location: LCCOMB_X21_Y27_N26
\Selector14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector14~0_combout\ = (clave_temp(2) & (\estado.IDENTIFICAR_MODIFICACION~q\ & (!\Mux59~0_combout\ & \Selector21~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clave_temp(2),
	datab => \estado.IDENTIFICAR_MODIFICACION~q\,
	datac => \Mux59~0_combout\,
	datad => \Selector21~0_combout\,
	combout => \Selector14~0_combout\);

-- Location: LCCOMB_X21_Y27_N30
\Selector14~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector14~1_combout\ = (\Selector14~0_combout\) # ((clave_temp(6) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector14~0_combout\,
	datab => \Selector23~1_combout\,
	datac => clave_temp(6),
	datad => \Selector22~0_combout\,
	combout => \Selector14~1_combout\);

-- Location: FF_X21_Y27_N31
\clave_temp[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector14~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(6));

-- Location: LCCOMB_X21_Y26_N20
\claves_ram[0][6]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][6]~feeder_combout\ = clave_temp(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(6),
	combout => \claves_ram[0][6]~feeder_combout\);

-- Location: FF_X21_Y26_N21
\claves_ram[0][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][6]~feeder_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][6]~q\);

-- Location: LCCOMB_X23_Y26_N22
\acceso_ok~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~3_combout\ = (\clave_ingresada[6]~input_o\ & (\claves_ram[0][6]~q\ & (\clave_ingresada[7]~input_o\ $ (!\claves_ram[0][7]~q\)))) # (!\clave_ingresada[6]~input_o\ & (!\claves_ram[0][6]~q\ & (\clave_ingresada[7]~input_o\ $ 
-- (!\claves_ram[0][7]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[6]~input_o\,
	datab => \clave_ingresada[7]~input_o\,
	datac => \claves_ram[0][7]~q\,
	datad => \claves_ram[0][6]~q\,
	combout => \acceso_ok~3_combout\);

-- Location: LCCOMB_X22_Y27_N16
\Selector20~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector20~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (\tecla_hex[0]~input_o\ & (\Selector21~0_combout\ & !\Mux59~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => \tecla_hex[0]~input_o\,
	datac => \Selector21~0_combout\,
	datad => \Mux59~0_combout\,
	combout => \Selector20~0_combout\);

-- Location: LCCOMB_X22_Y27_N12
\Selector20~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector20~1_combout\ = (\Selector20~0_combout\) # ((clave_temp(0) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector20~0_combout\,
	datac => clave_temp(0),
	datad => \Selector22~0_combout\,
	combout => \Selector20~1_combout\);

-- Location: FF_X22_Y27_N13
\clave_temp[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector20~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(0));

-- Location: LCCOMB_X24_Y28_N22
\claves_ram[0][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][0]~feeder_combout\ = clave_temp(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(0),
	combout => \claves_ram[0][0]~feeder_combout\);

-- Location: FF_X24_Y28_N23
\claves_ram[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][0]~feeder_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][0]~q\);

-- Location: IOIBUF_X28_Y29_N8
\clave_ingresada[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(0),
	o => \clave_ingresada[0]~input_o\);

-- Location: LCCOMB_X22_Y27_N24
\Selector19~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector19~1_combout\ = (\tecla_hex[1]~input_o\ & (!\tecla_hex[3]~input_o\ & (\estado.IDENTIFICAR_MODIFICACION~q\ & !\Mux59~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[3]~input_o\,
	datac => \estado.IDENTIFICAR_MODIFICACION~q\,
	datad => \Mux59~0_combout\,
	combout => \Selector19~1_combout\);

-- Location: LCCOMB_X22_Y27_N10
\Selector19~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector19~0_combout\ = (clave_temp(1) & (\estado.IDENTIFICAR_MODIFICACION~q\ & ((\Mux59~0_combout\) # (\Mux31~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clave_temp(1),
	datab => \Mux59~0_combout\,
	datac => \estado.IDENTIFICAR_MODIFICACION~q\,
	datad => \Mux31~0_combout\,
	combout => \Selector19~0_combout\);

-- Location: LCCOMB_X22_Y27_N6
\Selector19~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector19~2_combout\ = (\Selector19~1_combout\) # ((\Selector19~0_combout\) # ((\Selector23~1_combout\ & clave_temp(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector19~1_combout\,
	datac => clave_temp(1),
	datad => \Selector19~0_combout\,
	combout => \Selector19~2_combout\);

-- Location: FF_X22_Y27_N7
\clave_temp[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector19~2_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(1));

-- Location: FF_X21_Y26_N17
\claves_ram[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(1),
	sload => VCC,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][1]~q\);

-- Location: IOIBUF_X32_Y29_N8
\clave_ingresada[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(1),
	o => \clave_ingresada[1]~input_o\);

-- Location: LCCOMB_X21_Y26_N16
\acceso_ok~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~0_combout\ = (\claves_ram[0][0]~q\ & (\clave_ingresada[0]~input_o\ & (\claves_ram[0][1]~q\ $ (!\clave_ingresada[1]~input_o\)))) # (!\claves_ram[0][0]~q\ & (!\clave_ingresada[0]~input_o\ & (\claves_ram[0][1]~q\ $ 
-- (!\clave_ingresada[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[0][0]~q\,
	datab => \clave_ingresada[0]~input_o\,
	datac => \claves_ram[0][1]~q\,
	datad => \clave_ingresada[1]~input_o\,
	combout => \acceso_ok~0_combout\);

-- Location: IOIBUF_X21_Y0_N29
\clave_ingresada[5]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(5),
	o => \clave_ingresada[5]~input_o\);

-- Location: LCCOMB_X22_Y27_N26
\Selector16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector16~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (clave_temp(0) & (\Selector21~0_combout\ & !\Mux59~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => clave_temp(0),
	datac => \Selector21~0_combout\,
	datad => \Mux59~0_combout\,
	combout => \Selector16~0_combout\);

-- Location: LCCOMB_X22_Y27_N8
\Selector16~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector16~1_combout\ = (\Selector16~0_combout\) # ((clave_temp(4) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector16~0_combout\,
	datab => \Selector23~1_combout\,
	datac => clave_temp(4),
	datad => \Selector22~0_combout\,
	combout => \Selector16~1_combout\);

-- Location: FF_X22_Y27_N9
\clave_temp[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector16~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(4));

-- Location: LCCOMB_X21_Y26_N2
\claves_ram[0][4]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][4]~9_combout\ = !clave_temp(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(4),
	combout => \claves_ram[0][4]~9_combout\);

-- Location: FF_X21_Y26_N3
\claves_ram[0][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][4]~9_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][4]~q\);

-- Location: IOIBUF_X16_Y29_N29
\clave_ingresada[4]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(4),
	o => \clave_ingresada[4]~input_o\);

-- Location: LCCOMB_X22_Y27_N28
\Selector15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector15~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (!\Mux59~0_combout\ & (\Selector21~0_combout\ & clave_temp(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => \Mux59~0_combout\,
	datac => \Selector21~0_combout\,
	datad => clave_temp(1),
	combout => \Selector15~0_combout\);

-- Location: LCCOMB_X22_Y27_N30
\Selector15~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector15~1_combout\ = (\Selector15~0_combout\) # ((clave_temp(5) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector15~0_combout\,
	datac => clave_temp(5),
	datad => \Selector22~0_combout\,
	combout => \Selector15~1_combout\);

-- Location: FF_X22_Y27_N31
\clave_temp[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector15~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(5));

-- Location: LCCOMB_X21_Y26_N12
\claves_ram[0][5]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][5]~10_combout\ = !clave_temp(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(5),
	combout => \claves_ram[0][5]~10_combout\);

-- Location: FF_X21_Y26_N13
\claves_ram[0][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][5]~10_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][5]~q\);

-- Location: LCCOMB_X21_Y26_N22
\acceso_ok~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~2_combout\ = (\clave_ingresada[5]~input_o\ & (!\claves_ram[0][5]~q\ & (\claves_ram[0][4]~q\ $ (\clave_ingresada[4]~input_o\)))) # (!\clave_ingresada[5]~input_o\ & (\claves_ram[0][5]~q\ & (\claves_ram[0][4]~q\ $ (\clave_ingresada[4]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[5]~input_o\,
	datab => \claves_ram[0][4]~q\,
	datac => \clave_ingresada[4]~input_o\,
	datad => \claves_ram[0][5]~q\,
	combout => \acceso_ok~2_combout\);

-- Location: IOIBUF_X35_Y29_N1
\clave_ingresada[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(2),
	o => \clave_ingresada[2]~input_o\);

-- Location: LCCOMB_X21_Y28_N16
\claves_ram[0][2]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][2]~8_combout\ = !clave_temp(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(2),
	combout => \claves_ram[0][2]~8_combout\);

-- Location: FF_X21_Y28_N17
\claves_ram[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][2]~8_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][2]~q\);

-- Location: FF_X23_Y26_N21
\claves_ram[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(3),
	sload => VCC,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][3]~q\);

-- Location: IOIBUF_X35_Y29_N22
\clave_ingresada[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(3),
	o => \clave_ingresada[3]~input_o\);

-- Location: LCCOMB_X23_Y26_N20
\acceso_ok~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~1_combout\ = (\clave_ingresada[2]~input_o\ & (!\claves_ram[0][2]~q\ & (\claves_ram[0][3]~q\ $ (!\clave_ingresada[3]~input_o\)))) # (!\clave_ingresada[2]~input_o\ & (\claves_ram[0][2]~q\ & (\claves_ram[0][3]~q\ $ 
-- (!\clave_ingresada[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[2]~input_o\,
	datab => \claves_ram[0][2]~q\,
	datac => \claves_ram[0][3]~q\,
	datad => \clave_ingresada[3]~input_o\,
	combout => \acceso_ok~1_combout\);

-- Location: LCCOMB_X21_Y26_N18
\acceso_ok~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~4_combout\ = (\acceso_ok~3_combout\ & (\acceso_ok~0_combout\ & (\acceso_ok~2_combout\ & \acceso_ok~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~3_combout\,
	datab => \acceso_ok~0_combout\,
	datac => \acceso_ok~2_combout\,
	datad => \acceso_ok~1_combout\,
	combout => \acceso_ok~4_combout\);

-- Location: IOIBUF_X11_Y29_N8
\clave_ingresada[13]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(13),
	o => \clave_ingresada[13]~input_o\);

-- Location: LCCOMB_X22_Y27_N18
\Selector12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector12~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (clave_temp(4) & (\Selector21~0_combout\ & !\Mux59~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => clave_temp(4),
	datac => \Selector21~0_combout\,
	datad => \Mux59~0_combout\,
	combout => \Selector12~0_combout\);

-- Location: LCCOMB_X22_Y27_N0
\Selector12~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector12~1_combout\ = (\Selector12~0_combout\) # ((clave_temp(8) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector12~0_combout\,
	datac => clave_temp(8),
	datad => \Selector22~0_combout\,
	combout => \Selector12~1_combout\);

-- Location: FF_X22_Y27_N1
\clave_temp[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector12~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(8));

-- Location: LCCOMB_X22_Y28_N22
\Selector8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector8~0_combout\ = (\Selector21~0_combout\ & (clave_temp(8) & (!\Mux59~0_combout\ & \estado.IDENTIFICAR_MODIFICACION~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~0_combout\,
	datab => clave_temp(8),
	datac => \Mux59~0_combout\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \Selector8~0_combout\);

-- Location: LCCOMB_X22_Y28_N30
\Selector8~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector8~1_combout\ = (\Selector8~0_combout\) # ((clave_temp(12) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector8~0_combout\,
	datab => \Selector23~1_combout\,
	datac => clave_temp(12),
	datad => \Selector22~0_combout\,
	combout => \Selector8~1_combout\);

-- Location: FF_X22_Y28_N31
\clave_temp[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector8~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(12));

-- Location: LCCOMB_X21_Y26_N4
\claves_ram[0][12]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][12]~12_combout\ = !clave_temp(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(12),
	combout => \claves_ram[0][12]~12_combout\);

-- Location: FF_X21_Y26_N5
\claves_ram[0][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][12]~12_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][12]~q\);

-- Location: LCCOMB_X22_Y27_N4
\Selector11~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector11~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (clave_temp(5) & (\Selector21~0_combout\ & !\Mux59~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => clave_temp(5),
	datac => \Selector21~0_combout\,
	datad => \Mux59~0_combout\,
	combout => \Selector11~0_combout\);

-- Location: LCCOMB_X22_Y27_N14
\Selector11~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector11~1_combout\ = (\Selector11~0_combout\) # ((clave_temp(9) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector11~0_combout\,
	datac => clave_temp(9),
	datad => \Selector22~0_combout\,
	combout => \Selector11~1_combout\);

-- Location: FF_X22_Y27_N15
\clave_temp[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector11~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(9));

-- Location: LCCOMB_X22_Y27_N2
\Selector7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector7~0_combout\ = (\Selector21~0_combout\ & (clave_temp(9) & (\estado.IDENTIFICAR_MODIFICACION~q\ & !\Mux59~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector21~0_combout\,
	datab => clave_temp(9),
	datac => \estado.IDENTIFICAR_MODIFICACION~q\,
	datad => \Mux59~0_combout\,
	combout => \Selector7~0_combout\);

-- Location: LCCOMB_X22_Y27_N20
\Selector7~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector7~1_combout\ = (\Selector7~0_combout\) # ((clave_temp(13) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector7~0_combout\,
	datac => clave_temp(13),
	datad => \Selector22~0_combout\,
	combout => \Selector7~1_combout\);

-- Location: FF_X22_Y27_N21
\clave_temp[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector7~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(13));

-- Location: FF_X21_Y28_N13
\claves_ram[0][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(13),
	sload => VCC,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][13]~q\);

-- Location: IOIBUF_X21_Y29_N22
\clave_ingresada[12]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(12),
	o => \clave_ingresada[12]~input_o\);

-- Location: LCCOMB_X21_Y28_N12
\acceso_ok~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~7_combout\ = (\clave_ingresada[13]~input_o\ & (\claves_ram[0][13]~q\ & (\claves_ram[0][12]~q\ $ (\clave_ingresada[12]~input_o\)))) # (!\clave_ingresada[13]~input_o\ & (!\claves_ram[0][13]~q\ & (\claves_ram[0][12]~q\ $ 
-- (\clave_ingresada[12]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[13]~input_o\,
	datab => \claves_ram[0][12]~q\,
	datac => \claves_ram[0][13]~q\,
	datad => \clave_ingresada[12]~input_o\,
	combout => \acceso_ok~7_combout\);

-- Location: IOIBUF_X11_Y29_N1
\clave_ingresada[15]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(15),
	o => \clave_ingresada[15]~input_o\);

-- Location: IOIBUF_X14_Y29_N29
\clave_ingresada[14]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(14),
	o => \clave_ingresada[14]~input_o\);

-- Location: LCCOMB_X21_Y27_N20
\Selector9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector9~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (clave_temp(7) & (!\Mux59~0_combout\ & \Selector21~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => clave_temp(7),
	datac => \Mux59~0_combout\,
	datad => \Selector21~0_combout\,
	combout => \Selector9~0_combout\);

-- Location: LCCOMB_X21_Y27_N28
\Selector9~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector9~1_combout\ = (\Selector9~0_combout\) # ((clave_temp(11) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector22~0_combout\,
	datac => clave_temp(11),
	datad => \Selector9~0_combout\,
	combout => \Selector9~1_combout\);

-- Location: FF_X21_Y27_N29
\clave_temp[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector9~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(11));

-- Location: LCCOMB_X21_Y27_N12
\Selector5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector5~0_combout\ = (\estado.IDENTIFICAR_MODIFICACION~q\ & (clave_temp(11) & (!\Mux59~0_combout\ & \Selector21~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICAR_MODIFICACION~q\,
	datab => clave_temp(11),
	datac => \Mux59~0_combout\,
	datad => \Selector21~0_combout\,
	combout => \Selector5~0_combout\);

-- Location: LCCOMB_X21_Y27_N4
\Selector5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector5~1_combout\ = (\Selector5~0_combout\) # ((clave_temp(15) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector5~0_combout\,
	datab => \Selector23~1_combout\,
	datac => clave_temp(15),
	datad => \Selector22~0_combout\,
	combout => \Selector5~1_combout\);

-- Location: FF_X21_Y27_N5
\clave_temp[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector5~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(15));

-- Location: FF_X21_Y28_N9
\claves_ram[0][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(15),
	sload => VCC,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][15]~q\);

-- Location: LCCOMB_X21_Y27_N10
\Selector10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector10~0_combout\ = (clave_temp(6) & (\Selector21~0_combout\ & (!\Mux59~0_combout\ & \estado.IDENTIFICAR_MODIFICACION~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clave_temp(6),
	datab => \Selector21~0_combout\,
	datac => \Mux59~0_combout\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \Selector10~0_combout\);

-- Location: LCCOMB_X21_Y27_N22
\Selector10~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector10~1_combout\ = (\Selector10~0_combout\) # ((clave_temp(10) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector10~0_combout\,
	datab => \Selector23~1_combout\,
	datac => clave_temp(10),
	datad => \Selector22~0_combout\,
	combout => \Selector10~1_combout\);

-- Location: FF_X21_Y27_N23
\clave_temp[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector10~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(10));

-- Location: LCCOMB_X21_Y27_N18
\Selector6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector6~0_combout\ = (clave_temp(10) & (\Selector21~0_combout\ & (!\Mux59~0_combout\ & \estado.IDENTIFICAR_MODIFICACION~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => clave_temp(10),
	datab => \Selector21~0_combout\,
	datac => \Mux59~0_combout\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \Selector6~0_combout\);

-- Location: LCCOMB_X21_Y27_N6
\Selector6~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector6~1_combout\ = (\Selector6~0_combout\) # ((clave_temp(14) & ((\Selector23~1_combout\) # (\Selector22~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector23~1_combout\,
	datab => \Selector22~0_combout\,
	datac => clave_temp(14),
	datad => \Selector6~0_combout\,
	combout => \Selector6~1_combout\);

-- Location: FF_X21_Y27_N7
\clave_temp[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector6~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => clave_temp(14));

-- Location: LCCOMB_X21_Y28_N6
\claves_ram[0][14]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][14]~feeder_combout\ = clave_temp(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(14),
	combout => \claves_ram[0][14]~feeder_combout\);

-- Location: FF_X21_Y28_N7
\claves_ram[0][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][14]~feeder_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][14]~q\);

-- Location: LCCOMB_X21_Y28_N8
\acceso_ok~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~8_combout\ = (\clave_ingresada[15]~input_o\ & (\claves_ram[0][15]~q\ & (\clave_ingresada[14]~input_o\ $ (!\claves_ram[0][14]~q\)))) # (!\clave_ingresada[15]~input_o\ & (!\claves_ram[0][15]~q\ & (\clave_ingresada[14]~input_o\ $ 
-- (!\claves_ram[0][14]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[15]~input_o\,
	datab => \clave_ingresada[14]~input_o\,
	datac => \claves_ram[0][15]~q\,
	datad => \claves_ram[0][14]~q\,
	combout => \acceso_ok~8_combout\);

-- Location: IOIBUF_X19_Y29_N29
\clave_ingresada[9]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(9),
	o => \clave_ingresada[9]~input_o\);

-- Location: LCCOMB_X21_Y28_N28
\claves_ram[0][9]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][9]~11_combout\ = !clave_temp(9)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(9),
	combout => \claves_ram[0][9]~11_combout\);

-- Location: FF_X21_Y28_N29
\claves_ram[0][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][9]~11_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][9]~q\);

-- Location: FF_X21_Y28_N27
\claves_ram[0][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(8),
	sload => VCC,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][8]~q\);

-- Location: IOIBUF_X21_Y29_N1
\clave_ingresada[8]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(8),
	o => \clave_ingresada[8]~input_o\);

-- Location: LCCOMB_X21_Y28_N26
\acceso_ok~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~5_combout\ = (\clave_ingresada[9]~input_o\ & (!\claves_ram[0][9]~q\ & (\claves_ram[0][8]~q\ $ (!\clave_ingresada[8]~input_o\)))) # (!\clave_ingresada[9]~input_o\ & (\claves_ram[0][9]~q\ & (\claves_ram[0][8]~q\ $ 
-- (!\clave_ingresada[8]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[9]~input_o\,
	datab => \claves_ram[0][9]~q\,
	datac => \claves_ram[0][8]~q\,
	datad => \clave_ingresada[8]~input_o\,
	combout => \acceso_ok~5_combout\);

-- Location: IOIBUF_X14_Y29_N22
\clave_ingresada[10]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(10),
	o => \clave_ingresada[10]~input_o\);

-- Location: LCCOMB_X24_Y28_N20
\claves_ram[0][10]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][10]~feeder_combout\ = clave_temp(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(10),
	combout => \claves_ram[0][10]~feeder_combout\);

-- Location: FF_X24_Y28_N21
\claves_ram[0][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[0][10]~feeder_combout\,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][10]~q\);

-- Location: FF_X21_Y28_N19
\claves_ram[0][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(11),
	sload => VCC,
	ena => \claves_ram[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[0][11]~q\);

-- Location: IOIBUF_X32_Y29_N15
\clave_ingresada[11]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clave_ingresada(11),
	o => \clave_ingresada[11]~input_o\);

-- Location: LCCOMB_X21_Y28_N18
\acceso_ok~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~6_combout\ = (\clave_ingresada[10]~input_o\ & (\claves_ram[0][10]~q\ & (\claves_ram[0][11]~q\ $ (!\clave_ingresada[11]~input_o\)))) # (!\clave_ingresada[10]~input_o\ & (!\claves_ram[0][10]~q\ & (\claves_ram[0][11]~q\ $ 
-- (!\clave_ingresada[11]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[10]~input_o\,
	datab => \claves_ram[0][10]~q\,
	datac => \claves_ram[0][11]~q\,
	datad => \clave_ingresada[11]~input_o\,
	combout => \acceso_ok~6_combout\);

-- Location: LCCOMB_X21_Y28_N30
\acceso_ok~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~9_combout\ = (\acceso_ok~7_combout\ & (\acceso_ok~8_combout\ & (\acceso_ok~5_combout\ & \acceso_ok~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~7_combout\,
	datab => \acceso_ok~8_combout\,
	datac => \acceso_ok~5_combout\,
	datad => \acceso_ok~6_combout\,
	combout => \acceso_ok~9_combout\);

-- Location: LCCOMB_X24_Y27_N28
\claves_ram[0][15]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[0][15]~3_combout\ = (!usuario_sel(1) & !usuario_sel(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => usuario_sel(1),
	datad => usuario_sel(0),
	combout => \claves_ram[0][15]~3_combout\);

-- Location: LCCOMB_X24_Y28_N26
\usuarios_on[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuarios_on[0]~2_combout\ = (!\rst_n~input_o\ & (\modo_admin~input_o\ & (\estado.IDENTIFICACION_USUARIOS~q\ & !\tecla_pulso~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \modo_admin~input_o\,
	datac => \estado.IDENTIFICACION_USUARIOS~q\,
	datad => \tecla_pulso~combout\,
	combout => \usuarios_on[0]~2_combout\);

-- Location: LCCOMB_X24_Y28_N18
\usuarios_on[0]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuarios_on[0]~8_combout\ = (!\tecla_hex[2]~input_o\ & (\tecla_hex[1]~input_o\ & (\usuarios_on[0]~2_combout\ & \tecla_hex[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[2]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \usuarios_on[0]~2_combout\,
	datad => \tecla_hex[3]~input_o\,
	combout => \usuarios_on[0]~8_combout\);

-- Location: LCCOMB_X24_Y28_N12
\Mux39~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux39~0_combout\ = (\tecla_hex[3]~input_o\ & (!\tecla_hex[2]~input_o\ & \tecla_hex[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datac => \tecla_hex[2]~input_o\,
	datad => \tecla_hex[1]~input_o\,
	combout => \Mux39~0_combout\);

-- Location: LCCOMB_X24_Y28_N2
\usuarios_on[1]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuarios_on[1]~3_combout\ = (\usuarios_on[0]~2_combout\ & (((\Mux39~0_combout\ & \tecla_hex[0]~input_o\)) # (!\estado.IDENTIFICAR_MODIFICACION~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux39~0_combout\,
	datab => \tecla_hex[0]~input_o\,
	datac => \usuarios_on[0]~2_combout\,
	datad => \estado.IDENTIFICAR_MODIFICACION~q\,
	combout => \usuarios_on[1]~3_combout\);

-- Location: LCCOMB_X24_Y28_N30
\usuarios_on[0]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuarios_on[0]~4_combout\ = (\claves_ram[0][15]~3_combout\ & (!\usuarios_on[1]~3_combout\ & ((\usuarios_on[0]~8_combout\) # (usuarios_on(0))))) # (!\claves_ram[0][15]~3_combout\ & (((usuarios_on(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[0][15]~3_combout\,
	datab => \usuarios_on[0]~8_combout\,
	datac => usuarios_on(0),
	datad => \usuarios_on[1]~3_combout\,
	combout => \usuarios_on[0]~4_combout\);

-- Location: FF_X24_Y28_N31
\usuarios_on[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \usuarios_on[0]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => usuarios_on(0));

-- Location: IOIBUF_X28_Y29_N15
\franja_actual[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_franja_actual(1),
	o => \franja_actual[1]~input_o\);

-- Location: LCCOMB_X26_Y27_N8
\horario_temp~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~7_combout\ = (!\estado.IDENTIFICACION_USUARIOS~q\ & (\tecla_hex[2]~input_o\ $ (((\tecla_hex[1]~input_o\) # (\tecla_hex[0]~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[2]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \horario_temp~7_combout\);

-- Location: LCCOMB_X24_Y27_N18
\horario_temp~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~6_combout\ = (\estado.IDENTIFICACION_USUARIOS~q\ & ((\tecla_hex[3]~input_o\ & (!\tecla_hex[1]~input_o\)) # (!\tecla_hex[3]~input_o\ & ((\editar_horario_i~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \editar_horario_i~q\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \horario_temp~6_combout\);

-- Location: LCCOMB_X24_Y27_N0
\horario_temp~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~8_combout\ = (\tecla_hex[3]~input_o\ & (\estado.IDENTIFICAR_MODIFICACION~q\ & ((\horario_temp~6_combout\)))) # (!\tecla_hex[3]~input_o\ & ((\horario_temp~7_combout\) # ((\estado.IDENTIFICAR_MODIFICACION~q\ & \horario_temp~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \estado.IDENTIFICAR_MODIFICACION~q\,
	datac => \horario_temp~7_combout\,
	datad => \horario_temp~6_combout\,
	combout => \horario_temp~8_combout\);

-- Location: LCCOMB_X23_Y27_N20
\horario_temp~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~23_combout\ = (\tecla_hex[3]~input_o\ & (\estado.IDENTIFICACION_USUARIOS~q\ & ((\tecla_hex[2]~input_o\) # (!\editar_horario_i~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \editar_horario_i~q\,
	datac => \tecla_hex[2]~input_o\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \horario_temp~23_combout\);

-- Location: LCCOMB_X23_Y27_N22
\horario_temp~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~24_combout\ = (horario_temp(3) & ((\tecla_pulso~combout\) # ((\horario_temp~23_combout\) # (!\horario_temp~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_pulso~combout\,
	datab => \horario_temp~23_combout\,
	datac => \horario_temp~8_combout\,
	datad => horario_temp(3),
	combout => \horario_temp~24_combout\);

-- Location: LCCOMB_X23_Y27_N12
\horario_temp~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~28_combout\ = (\estado.IDENTIFICACION_USUARIOS~q\ & (((\editar_horario_i~q\ & !\tecla_hex[2]~input_o\)) # (!\tecla_hex[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \editar_horario_i~q\,
	datac => \tecla_hex[2]~input_o\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \horario_temp~28_combout\);

-- Location: LCCOMB_X23_Y27_N14
\Mux29~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux29~0_combout\ = (!\tecla_hex[1]~input_o\ & (!\tecla_hex[0]~input_o\ & (!\tecla_hex[2]~input_o\ & \tecla_hex[3]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[0]~input_o\,
	datac => \tecla_hex[2]~input_o\,
	datad => \tecla_hex[3]~input_o\,
	combout => \Mux29~0_combout\);

-- Location: LCCOMB_X23_Y28_N16
\horarios_ram[3][3]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[3][3]~12_combout\ = !horario_temp(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => horario_temp(3),
	combout => \horarios_ram[3][3]~12_combout\);

-- Location: LCCOMB_X26_Y28_N12
\Decoder0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~2_combout\ = (usuario_sel(1) & usuario_sel(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => usuario_sel(1),
	datad => usuario_sel(0),
	combout => \Decoder0~2_combout\);

-- Location: LCCOMB_X23_Y28_N24
\horarios_ram[3][3]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[3][3]~3_combout\ = (!\rst_n~input_o\ & (\datos_guardados~0_combout\ & (\modo_admin~input_o\ & \Decoder0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \datos_guardados~0_combout\,
	datac => \modo_admin~input_o\,
	datad => \Decoder0~2_combout\,
	combout => \horarios_ram[3][3]~3_combout\);

-- Location: FF_X23_Y28_N17
\horarios_ram[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[3][3]~12_combout\,
	ena => \horarios_ram[3][3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[3][3]~q\);

-- Location: LCCOMB_X23_Y27_N8
\horario_temp~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~25_combout\ = (!\tecla_hex[1]~input_o\ & ((\tecla_hex[2]~input_o\ & (!\horarios_ram[3][3]~q\)) # (!\tecla_hex[2]~input_o\ & ((!\horarios_ram[0][3]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[2]~input_o\,
	datac => \horarios_ram[3][3]~q\,
	datad => \horarios_ram[0][3]~q\,
	combout => \horario_temp~25_combout\);

-- Location: LCCOMB_X26_Y26_N26
\horarios_ram[2][3]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[2][3]~8_combout\ = !horario_temp(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(3),
	combout => \horarios_ram[2][3]~8_combout\);

-- Location: LCCOMB_X26_Y28_N10
\Decoder0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~1_combout\ = (usuario_sel(1) & !usuario_sel(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => usuario_sel(1),
	datad => usuario_sel(0),
	combout => \Decoder0~1_combout\);

-- Location: LCCOMB_X26_Y26_N8
\horarios_ram[2][3]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[2][3]~2_combout\ = (\modo_admin~input_o\ & (\Decoder0~1_combout\ & (!\rst_n~input_o\ & \datos_guardados~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modo_admin~input_o\,
	datab => \Decoder0~1_combout\,
	datac => \rst_n~input_o\,
	datad => \datos_guardados~0_combout\,
	combout => \horarios_ram[2][3]~2_combout\);

-- Location: FF_X26_Y26_N27
\horarios_ram[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[2][3]~8_combout\,
	ena => \horarios_ram[2][3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[2][3]~q\);

-- Location: LCCOMB_X26_Y26_N12
\horarios_ram[1][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[1][3]~feeder_combout\ = horario_temp(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(3),
	combout => \horarios_ram[1][3]~feeder_combout\);

-- Location: LCCOMB_X26_Y28_N24
\Decoder0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Decoder0~0_combout\ = (!usuario_sel(1) & usuario_sel(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => usuario_sel(1),
	datad => usuario_sel(0),
	combout => \Decoder0~0_combout\);

-- Location: LCCOMB_X26_Y26_N6
\horarios_ram[1][3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[1][3]~1_combout\ = (!\rst_n~input_o\ & (\modo_admin~input_o\ & (\Decoder0~0_combout\ & \datos_guardados~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \modo_admin~input_o\,
	datac => \Decoder0~0_combout\,
	datad => \datos_guardados~0_combout\,
	combout => \horarios_ram[1][3]~1_combout\);

-- Location: FF_X26_Y26_N13
\horarios_ram[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[1][3]~feeder_combout\,
	ena => \horarios_ram[1][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[1][3]~q\);

-- Location: LCCOMB_X26_Y26_N10
\horario_temp~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~26_combout\ = (\tecla_hex[1]~input_o\ & ((\tecla_hex[0]~input_o\ & (!\horarios_ram[2][3]~q\)) # (!\tecla_hex[0]~input_o\ & ((\horarios_ram[1][3]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[0]~input_o\,
	datac => \horarios_ram[2][3]~q\,
	datad => \horarios_ram[1][3]~q\,
	combout => \horario_temp~26_combout\);

-- Location: LCCOMB_X23_Y27_N10
\horario_temp~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~27_combout\ = (!\estado.IDENTIFICACION_USUARIOS~q\ & ((\horario_temp~25_combout\) # (\horario_temp~26_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICACION_USUARIOS~q\,
	datac => \horario_temp~25_combout\,
	datad => \horario_temp~26_combout\,
	combout => \horario_temp~27_combout\);

-- Location: LCCOMB_X23_Y27_N28
\horario_temp~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~29_combout\ = (\horario_temp~27_combout\) # ((\horario_temp~28_combout\ & (\Mux29~0_combout\ $ (horario_temp(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario_temp~28_combout\,
	datab => \Mux29~0_combout\,
	datac => horario_temp(3),
	datad => \horario_temp~27_combout\,
	combout => \horario_temp~29_combout\);

-- Location: LCCOMB_X23_Y27_N30
\horario_temp~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~30_combout\ = (\horario_temp~24_combout\) # ((!\tecla_pulso~combout\ & (\horario_temp~8_combout\ & \horario_temp~29_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_pulso~combout\,
	datab => \horario_temp~8_combout\,
	datac => \horario_temp~24_combout\,
	datad => \horario_temp~29_combout\,
	combout => \horario_temp~30_combout\);

-- Location: FF_X23_Y27_N31
\horario_temp[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horario_temp~30_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => horario_temp(3));

-- Location: LCCOMB_X24_Y27_N16
\horarios_ram[0][3]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[0][3]~5_combout\ = !horario_temp(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(3),
	combout => \horarios_ram[0][3]~5_combout\);

-- Location: LCCOMB_X24_Y27_N2
\horarios_ram[0][3]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[0][3]~0_combout\ = (!\rst_n~input_o\ & (\modo_admin~input_o\ & (\datos_guardados~0_combout\ & \claves_ram[0][15]~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datab => \modo_admin~input_o\,
	datac => \datos_guardados~0_combout\,
	datad => \claves_ram[0][15]~3_combout\,
	combout => \horarios_ram[0][3]~0_combout\);

-- Location: FF_X24_Y27_N17
\horarios_ram[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[0][3]~5_combout\,
	ena => \horarios_ram[0][3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[0][3]~q\);

-- Location: FF_X26_Y26_N21
\horarios_ram[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => horario_temp(0),
	sload => VCC,
	ena => \horarios_ram[1][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[1][0]~q\);

-- Location: LCCOMB_X26_Y26_N0
\horarios_ram[2][0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[2][0]~feeder_combout\ = horario_temp(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(0),
	combout => \horarios_ram[2][0]~feeder_combout\);

-- Location: FF_X26_Y26_N1
\horarios_ram[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[2][0]~feeder_combout\,
	ena => \horarios_ram[2][3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[2][0]~q\);

-- Location: LCCOMB_X26_Y26_N20
\horario_temp~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~4_combout\ = (\tecla_hex[1]~input_o\ & ((\tecla_hex[0]~input_o\ & ((\horarios_ram[2][0]~q\))) # (!\tecla_hex[0]~input_o\ & (\horarios_ram[1][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[0]~input_o\,
	datac => \horarios_ram[1][0]~q\,
	datad => \horarios_ram[2][0]~q\,
	combout => \horario_temp~4_combout\);

-- Location: LCCOMB_X23_Y28_N12
\horarios_ram[3][0]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[3][0]~11_combout\ = !horario_temp(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => horario_temp(0),
	combout => \horarios_ram[3][0]~11_combout\);

-- Location: FF_X23_Y28_N13
\horarios_ram[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[3][0]~11_combout\,
	ena => \horarios_ram[3][3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[3][0]~q\);

-- Location: LCCOMB_X24_Y27_N24
\horario_temp~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~3_combout\ = (!\tecla_hex[1]~input_o\ & ((\tecla_hex[2]~input_o\ & (!\horarios_ram[3][0]~q\)) # (!\tecla_hex[2]~input_o\ & ((!\horarios_ram[0][0]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[2]~input_o\,
	datac => \horarios_ram[3][0]~q\,
	datad => \horarios_ram[0][0]~q\,
	combout => \horario_temp~3_combout\);

-- Location: LCCOMB_X27_Y27_N8
\Mux32~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux32~0_combout\ = (!\tecla_hex[3]~input_o\ & (!\tecla_hex[1]~input_o\ & (\tecla_hex[0]~input_o\ & \tecla_hex[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[2]~input_o\,
	combout => \Mux32~0_combout\);

-- Location: LCCOMB_X27_Y27_N18
\horario_temp~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~2_combout\ = (\estado.IDENTIFICACION_USUARIOS~q\ & (\modo_admin~input_o\ & (horario_temp(0) $ (\Mux32~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICACION_USUARIOS~q\,
	datab => horario_temp(0),
	datac => \Mux32~0_combout\,
	datad => \modo_admin~input_o\,
	combout => \horario_temp~2_combout\);

-- Location: LCCOMB_X27_Y27_N0
\horario_temp~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~5_combout\ = (\horario_temp~2_combout\) # ((\estado~7_combout\ & ((\horario_temp~4_combout\) # (\horario_temp~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario_temp~4_combout\,
	datab => \estado~7_combout\,
	datac => \horario_temp~3_combout\,
	datad => \horario_temp~2_combout\,
	combout => \horario_temp~5_combout\);

-- Location: LCCOMB_X27_Y27_N14
\horario_temp~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~9_combout\ = (\tecla_hex[0]~input_o\) # (!\tecla_hex[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[2]~input_o\,
	combout => \horario_temp~9_combout\);

-- Location: LCCOMB_X27_Y27_N12
\horario_temp~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~10_combout\ = (((\horario_temp~9_combout\ & \editar_horario_i~q\)) # (!\estado.IDENTIFICACION_USUARIOS~q\)) # (!\tecla_hex[3]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \horario_temp~9_combout\,
	datac => \estado.IDENTIFICACION_USUARIOS~q\,
	datad => \editar_horario_i~q\,
	combout => \horario_temp~10_combout\);

-- Location: LCCOMB_X27_Y27_N30
\horario_temp~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~11_combout\ = ((\horario_temp~10_combout\ & (!\tecla_pulso~combout\ & \horario_temp~8_combout\))) # (!\modo_admin~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario_temp~10_combout\,
	datab => \modo_admin~input_o\,
	datac => \tecla_pulso~combout\,
	datad => \horario_temp~8_combout\,
	combout => \horario_temp~11_combout\);

-- Location: FF_X27_Y27_N1
\horario_temp[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horario_temp~5_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	ena => \horario_temp~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => horario_temp(0));

-- Location: LCCOMB_X24_Y27_N12
\horarios_ram[0][0]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[0][0]~4_combout\ = !horario_temp(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => horario_temp(0),
	combout => \horarios_ram[0][0]~4_combout\);

-- Location: FF_X24_Y27_N13
\horarios_ram[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[0][0]~4_combout\,
	ena => \horarios_ram[0][3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[0][0]~q\);

-- Location: LCCOMB_X24_Y27_N20
\horario_temp~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~16_combout\ = (\tecla_hex[0]~input_o\ & ((!\estado.IDENTIFICACION_USUARIOS~q\))) # (!\tecla_hex[0]~input_o\ & (\tecla_hex[1]~input_o\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \tecla_hex[0]~input_o\,
	datac => \tecla_hex[1]~input_o\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \horario_temp~16_combout\);

-- Location: LCCOMB_X24_Y27_N30
\horario_temp~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~17_combout\ = (\estado.IDENTIFICACION_USUARIOS~q\ & (\tecla_hex[2]~input_o\ & ((\horario_temp~16_combout\)))) # (!\estado.IDENTIFICACION_USUARIOS~q\ & (horario_temp(1) & (\tecla_hex[2]~input_o\ $ (\horario_temp~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICACION_USUARIOS~q\,
	datab => \tecla_hex[2]~input_o\,
	datac => horario_temp(1),
	datad => \horario_temp~16_combout\,
	combout => \horario_temp~17_combout\);

-- Location: LCCOMB_X23_Y27_N18
\horario_temp~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~12_combout\ = (!\tecla_hex[3]~input_o\ & (((\editar_horario_i~q\ & \estado.IDENTIFICAR_MODIFICACION~q\)) # (!\estado.IDENTIFICACION_USUARIOS~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \editar_horario_i~q\,
	datac => \estado.IDENTIFICAR_MODIFICACION~q\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \horario_temp~12_combout\);

-- Location: LCCOMB_X23_Y27_N24
\horario_temp~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~31_combout\ = (\tecla_ok~input_o\ & (!\tecla_prev~q\ & \horario_temp~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_ok~input_o\,
	datac => \tecla_prev~q\,
	datad => \horario_temp~12_combout\,
	combout => \horario_temp~31_combout\);

-- Location: LCCOMB_X23_Y28_N8
\horarios_ram[3][1]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[3][1]~9_combout\ = !horario_temp(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(1),
	combout => \horarios_ram[3][1]~9_combout\);

-- Location: FF_X23_Y28_N9
\horarios_ram[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[3][1]~9_combout\,
	ena => \horarios_ram[3][3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[3][1]~q\);

-- Location: LCCOMB_X24_Y27_N22
\horario_temp~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~13_combout\ = (!\tecla_hex[1]~input_o\ & ((\tecla_hex[2]~input_o\ & ((!\horarios_ram[3][1]~q\))) # (!\tecla_hex[2]~input_o\ & (\horarios_ram[0][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[2]~input_o\,
	datac => \horarios_ram[0][1]~q\,
	datad => \horarios_ram[3][1]~q\,
	combout => \horario_temp~13_combout\);

-- Location: FF_X26_Y26_N23
\horarios_ram[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => horario_temp(1),
	sload => VCC,
	ena => \horarios_ram[2][3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[2][1]~q\);

-- Location: LCCOMB_X26_Y26_N28
\horarios_ram[1][1]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[1][1]~6_combout\ = !horario_temp(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(1),
	combout => \horarios_ram[1][1]~6_combout\);

-- Location: FF_X26_Y26_N29
\horarios_ram[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[1][1]~6_combout\,
	ena => \horarios_ram[1][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[1][1]~q\);

-- Location: LCCOMB_X26_Y26_N30
\horario_temp~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~14_combout\ = (\tecla_hex[1]~input_o\ & ((\tecla_hex[0]~input_o\ & (\horarios_ram[2][1]~q\)) # (!\tecla_hex[0]~input_o\ & ((!\horarios_ram[1][1]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \tecla_hex[0]~input_o\,
	datac => \horarios_ram[2][1]~q\,
	datad => \horarios_ram[1][1]~q\,
	combout => \horario_temp~14_combout\);

-- Location: LCCOMB_X24_Y27_N6
\horario_temp~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~15_combout\ = (\horario_temp~7_combout\ & ((\horario_temp~13_combout\) # (\horario_temp~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario_temp~7_combout\,
	datac => \horario_temp~13_combout\,
	datad => \horario_temp~14_combout\,
	combout => \horario_temp~15_combout\);

-- Location: LCCOMB_X23_Y27_N16
\horario_temp~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~18_combout\ = (\horario_temp~31_combout\ & ((\horario_temp~15_combout\) # (\horario_temp~17_combout\ $ (horario_temp(1))))) # (!\horario_temp~31_combout\ & (((horario_temp(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110001111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario_temp~17_combout\,
	datab => \horario_temp~31_combout\,
	datac => horario_temp(1),
	datad => \horario_temp~15_combout\,
	combout => \horario_temp~18_combout\);

-- Location: FF_X23_Y27_N17
\horario_temp[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horario_temp~18_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => horario_temp(1));

-- Location: FF_X24_Y27_N23
\horarios_ram[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => horario_temp(1),
	sload => VCC,
	ena => \horarios_ram[0][3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[0][1]~q\);

-- Location: IOIBUF_X30_Y29_N1
\franja_actual[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_franja_actual(0),
	o => \franja_actual[0]~input_o\);

-- Location: LCCOMB_X24_Y27_N14
\Mux65~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux65~0_combout\ = (\franja_actual[0]~input_o\ & (((\horarios_ram[0][1]~q\) # (\franja_actual[1]~input_o\)))) # (!\franja_actual[0]~input_o\ & (!\horarios_ram[0][0]~q\ & ((!\franja_actual[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horarios_ram[0][0]~q\,
	datab => \horarios_ram[0][1]~q\,
	datac => \franja_actual[0]~input_o\,
	datad => \franja_actual[1]~input_o\,
	combout => \Mux65~0_combout\);

-- Location: LCCOMB_X27_Y27_N20
\Mux30~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux30~0_combout\ = (!\tecla_hex[3]~input_o\ & (\tecla_hex[1]~input_o\ & (\tecla_hex[0]~input_o\ & \tecla_hex[2]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[3]~input_o\,
	datab => \tecla_hex[1]~input_o\,
	datac => \tecla_hex[0]~input_o\,
	datad => \tecla_hex[2]~input_o\,
	combout => \Mux30~0_combout\);

-- Location: LCCOMB_X27_Y27_N6
\horario_temp~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~19_combout\ = (\estado.IDENTIFICACION_USUARIOS~q\ & (\modo_admin~input_o\ & (\Mux30~0_combout\ $ (horario_temp(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \estado.IDENTIFICACION_USUARIOS~q\,
	datab => \Mux30~0_combout\,
	datac => horario_temp(2),
	datad => \modo_admin~input_o\,
	combout => \horario_temp~19_combout\);

-- Location: LCCOMB_X26_Y26_N14
\horarios_ram[1][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[1][2]~feeder_combout\ = horario_temp(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(2),
	combout => \horarios_ram[1][2]~feeder_combout\);

-- Location: FF_X26_Y26_N15
\horarios_ram[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[1][2]~feeder_combout\,
	ena => \horarios_ram[1][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[1][2]~q\);

-- Location: LCCOMB_X26_Y26_N4
\horarios_ram[2][2]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[2][2]~7_combout\ = !horario_temp(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => horario_temp(2),
	combout => \horarios_ram[2][2]~7_combout\);

-- Location: FF_X26_Y26_N5
\horarios_ram[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[2][2]~7_combout\,
	ena => \horarios_ram[2][3]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[2][2]~q\);

-- Location: LCCOMB_X26_Y26_N16
\horario_temp~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~21_combout\ = (\tecla_hex[1]~input_o\ & ((\tecla_hex[0]~input_o\ & ((!\horarios_ram[2][2]~q\))) # (!\tecla_hex[0]~input_o\ & (\horarios_ram[1][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_hex[1]~input_o\,
	datab => \horarios_ram[1][2]~q\,
	datac => \horarios_ram[2][2]~q\,
	datad => \tecla_hex[0]~input_o\,
	combout => \horario_temp~21_combout\);

-- Location: LCCOMB_X23_Y28_N26
\horarios_ram[3][2]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horarios_ram[3][2]~10_combout\ = !horario_temp(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => horario_temp(2),
	combout => \horarios_ram[3][2]~10_combout\);

-- Location: FF_X23_Y28_N27
\horarios_ram[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horarios_ram[3][2]~10_combout\,
	ena => \horarios_ram[3][3]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[3][2]~q\);

-- Location: LCCOMB_X24_Y27_N8
\horario_temp~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~20_combout\ = (!\tecla_hex[1]~input_o\ & ((\tecla_hex[2]~input_o\ & (!\horarios_ram[3][2]~q\)) # (!\tecla_hex[2]~input_o\ & ((\horarios_ram[0][2]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horarios_ram[3][2]~q\,
	datab => \tecla_hex[2]~input_o\,
	datac => \tecla_hex[1]~input_o\,
	datad => \horarios_ram[0][2]~q\,
	combout => \horario_temp~20_combout\);

-- Location: LCCOMB_X27_Y27_N26
\horario_temp~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \horario_temp~22_combout\ = (\horario_temp~19_combout\) # ((\estado~7_combout\ & ((\horario_temp~21_combout\) # (\horario_temp~20_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horario_temp~19_combout\,
	datab => \estado~7_combout\,
	datac => \horario_temp~21_combout\,
	datad => \horario_temp~20_combout\,
	combout => \horario_temp~22_combout\);

-- Location: FF_X27_Y27_N27
\horario_temp[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \horario_temp~22_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	ena => \horario_temp~11_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => horario_temp(2));

-- Location: FF_X24_Y27_N29
\horarios_ram[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => horario_temp(2),
	sload => VCC,
	ena => \horarios_ram[0][3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \horarios_ram[0][2]~q\);

-- Location: LCCOMB_X24_Y27_N26
\Mux65~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux65~1_combout\ = (\franja_actual[1]~input_o\ & ((\Mux65~0_combout\ & (!\horarios_ram[0][3]~q\)) # (!\Mux65~0_combout\ & ((\horarios_ram[0][2]~q\))))) # (!\franja_actual[1]~input_o\ & (((\Mux65~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \franja_actual[1]~input_o\,
	datab => \horarios_ram[0][3]~q\,
	datac => \Mux65~0_combout\,
	datad => \horarios_ram[0][2]~q\,
	combout => \Mux65~1_combout\);

-- Location: LCCOMB_X24_Y27_N4
\acceso_ok~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~10_combout\ = (\acceso_ok~4_combout\ & (\acceso_ok~9_combout\ & (!usuarios_on(0) & \Mux65~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~4_combout\,
	datab => \acceso_ok~9_combout\,
	datac => usuarios_on(0),
	datad => \Mux65~1_combout\,
	combout => \acceso_ok~10_combout\);

-- Location: LCCOMB_X24_Y28_N10
\usuarios_on[2]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuarios_on[2]~6_combout\ = (\Decoder0~1_combout\ & (!\usuarios_on[1]~3_combout\ & ((usuarios_on(2)) # (\usuarios_on[0]~8_combout\)))) # (!\Decoder0~1_combout\ & (((usuarios_on(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Decoder0~1_combout\,
	datab => \usuarios_on[1]~3_combout\,
	datac => usuarios_on(2),
	datad => \usuarios_on[0]~8_combout\,
	combout => \usuarios_on[2]~6_combout\);

-- Location: FF_X24_Y28_N11
\usuarios_on[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \usuarios_on[2]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => usuarios_on(2));

-- Location: LCCOMB_X26_Y26_N22
\Mux67~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux67~0_combout\ = (\franja_actual[1]~input_o\ & (((\franja_actual[0]~input_o\)))) # (!\franja_actual[1]~input_o\ & ((\franja_actual[0]~input_o\ & ((\horarios_ram[2][1]~q\))) # (!\franja_actual[0]~input_o\ & (\horarios_ram[2][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \franja_actual[1]~input_o\,
	datab => \horarios_ram[2][0]~q\,
	datac => \horarios_ram[2][1]~q\,
	datad => \franja_actual[0]~input_o\,
	combout => \Mux67~0_combout\);

-- Location: LCCOMB_X26_Y26_N24
\Mux67~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux67~1_combout\ = (\franja_actual[1]~input_o\ & ((\Mux67~0_combout\ & (!\horarios_ram[2][3]~q\)) # (!\Mux67~0_combout\ & ((!\horarios_ram[2][2]~q\))))) # (!\franja_actual[1]~input_o\ & (((\Mux67~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horarios_ram[2][3]~q\,
	datab => \horarios_ram[2][2]~q\,
	datac => \franja_actual[1]~input_o\,
	datad => \Mux67~0_combout\,
	combout => \Mux67~1_combout\);

-- Location: LCCOMB_X24_Y28_N8
\claves_ram[1][15]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][15]~4_combout\ = (!\rst_n~input_o\ & \modo_admin~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \rst_n~input_o\,
	datad => \modo_admin~input_o\,
	combout => \claves_ram[1][15]~4_combout\);

-- Location: LCCOMB_X23_Y28_N20
\claves_ram[2][15]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][15]~6_combout\ = (\claves_ram[1][15]~4_combout\ & (\datos_guardados~0_combout\ & (\claves_ram[3][15]~0_combout\ & \Decoder0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[1][15]~4_combout\,
	datab => \datos_guardados~0_combout\,
	datac => \claves_ram[3][15]~0_combout\,
	datad => \Decoder0~1_combout\,
	combout => \claves_ram[2][15]~6_combout\);

-- Location: FF_X27_Y28_N13
\claves_ram[2][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(6),
	sload => VCC,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][6]~q\);

-- Location: LCCOMB_X26_Y28_N22
\claves_ram[2][7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][7]~feeder_combout\ = clave_temp(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(7),
	combout => \claves_ram[2][7]~feeder_combout\);

-- Location: FF_X26_Y28_N23
\claves_ram[2][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][7]~feeder_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][7]~q\);

-- Location: LCCOMB_X27_Y28_N12
\acceso_ok~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~25_combout\ = (\clave_ingresada[6]~input_o\ & (\claves_ram[2][6]~q\ & (\clave_ingresada[7]~input_o\ $ (!\claves_ram[2][7]~q\)))) # (!\clave_ingresada[6]~input_o\ & (!\claves_ram[2][6]~q\ & (\clave_ingresada[7]~input_o\ $ 
-- (!\claves_ram[2][7]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[6]~input_o\,
	datab => \clave_ingresada[7]~input_o\,
	datac => \claves_ram[2][6]~q\,
	datad => \claves_ram[2][7]~q\,
	combout => \acceso_ok~25_combout\);

-- Location: LCCOMB_X27_Y28_N18
\claves_ram[2][1]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][1]~21_combout\ = !clave_temp(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(1),
	combout => \claves_ram[2][1]~21_combout\);

-- Location: FF_X27_Y28_N19
\claves_ram[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][1]~21_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][1]~q\);

-- Location: FF_X27_Y28_N1
\claves_ram[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(0),
	sload => VCC,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][0]~q\);

-- Location: LCCOMB_X27_Y28_N0
\acceso_ok~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~22_combout\ = (\clave_ingresada[1]~input_o\ & (!\claves_ram[2][1]~q\ & (\claves_ram[2][0]~q\ $ (!\clave_ingresada[0]~input_o\)))) # (!\clave_ingresada[1]~input_o\ & (\claves_ram[2][1]~q\ & (\claves_ram[2][0]~q\ $ 
-- (!\clave_ingresada[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[1]~input_o\,
	datab => \claves_ram[2][1]~q\,
	datac => \claves_ram[2][0]~q\,
	datad => \clave_ingresada[0]~input_o\,
	combout => \acceso_ok~22_combout\);

-- Location: FF_X27_Y28_N27
\claves_ram[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(2),
	sload => VCC,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][2]~q\);

-- Location: LCCOMB_X27_Y28_N24
\claves_ram[2][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][3]~feeder_combout\ = clave_temp(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(3),
	combout => \claves_ram[2][3]~feeder_combout\);

-- Location: FF_X27_Y28_N25
\claves_ram[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][3]~feeder_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][3]~q\);

-- Location: LCCOMB_X27_Y28_N26
\acceso_ok~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~23_combout\ = (\clave_ingresada[2]~input_o\ & (\claves_ram[2][2]~q\ & (\clave_ingresada[3]~input_o\ $ (!\claves_ram[2][3]~q\)))) # (!\clave_ingresada[2]~input_o\ & (!\claves_ram[2][2]~q\ & (\clave_ingresada[3]~input_o\ $ 
-- (!\claves_ram[2][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[2]~input_o\,
	datab => \clave_ingresada[3]~input_o\,
	datac => \claves_ram[2][2]~q\,
	datad => \claves_ram[2][3]~q\,
	combout => \acceso_ok~23_combout\);

-- Location: LCCOMB_X24_Y26_N24
\claves_ram[2][4]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][4]~22_combout\ = !clave_temp(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(4),
	combout => \claves_ram[2][4]~22_combout\);

-- Location: FF_X24_Y26_N25
\claves_ram[2][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][4]~22_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][4]~q\);

-- Location: LCCOMB_X24_Y26_N10
\claves_ram[2][5]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][5]~23_combout\ = !clave_temp(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(5),
	combout => \claves_ram[2][5]~23_combout\);

-- Location: FF_X24_Y26_N11
\claves_ram[2][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][5]~23_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][5]~q\);

-- Location: LCCOMB_X24_Y26_N0
\acceso_ok~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~24_combout\ = (\clave_ingresada[5]~input_o\ & (!\claves_ram[2][5]~q\ & (\claves_ram[2][4]~q\ $ (\clave_ingresada[4]~input_o\)))) # (!\clave_ingresada[5]~input_o\ & (\claves_ram[2][5]~q\ & (\claves_ram[2][4]~q\ $ 
-- (\clave_ingresada[4]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[5]~input_o\,
	datab => \claves_ram[2][4]~q\,
	datac => \clave_ingresada[4]~input_o\,
	datad => \claves_ram[2][5]~q\,
	combout => \acceso_ok~24_combout\);

-- Location: LCCOMB_X27_Y28_N30
\acceso_ok~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~26_combout\ = (\acceso_ok~25_combout\ & (\acceso_ok~22_combout\ & (\acceso_ok~23_combout\ & \acceso_ok~24_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~25_combout\,
	datab => \acceso_ok~22_combout\,
	datac => \acceso_ok~23_combout\,
	datad => \acceso_ok~24_combout\,
	combout => \acceso_ok~26_combout\);

-- Location: FF_X22_Y26_N11
\claves_ram[2][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(9),
	sload => VCC,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][9]~q\);

-- Location: LCCOMB_X22_Y26_N24
\claves_ram[2][8]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][8]~24_combout\ = !clave_temp(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(8),
	combout => \claves_ram[2][8]~24_combout\);

-- Location: FF_X22_Y26_N25
\claves_ram[2][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][8]~24_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][8]~q\);

-- Location: LCCOMB_X22_Y26_N10
\acceso_ok~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~27_combout\ = (\clave_ingresada[8]~input_o\ & (!\claves_ram[2][8]~q\ & (\clave_ingresada[9]~input_o\ $ (!\claves_ram[2][9]~q\)))) # (!\clave_ingresada[8]~input_o\ & (\claves_ram[2][8]~q\ & (\clave_ingresada[9]~input_o\ $ 
-- (!\claves_ram[2][9]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[8]~input_o\,
	datab => \clave_ingresada[9]~input_o\,
	datac => \claves_ram[2][9]~q\,
	datad => \claves_ram[2][8]~q\,
	combout => \acceso_ok~27_combout\);

-- Location: LCCOMB_X22_Y26_N6
\claves_ram[2][15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][15]~feeder_combout\ = clave_temp(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(15),
	combout => \claves_ram[2][15]~feeder_combout\);

-- Location: FF_X22_Y26_N7
\claves_ram[2][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][15]~feeder_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][15]~q\);

-- Location: FF_X22_Y26_N17
\claves_ram[2][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(14),
	sload => VCC,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][14]~q\);

-- Location: LCCOMB_X22_Y26_N16
\acceso_ok~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~30_combout\ = (\claves_ram[2][15]~q\ & (\clave_ingresada[15]~input_o\ & (\claves_ram[2][14]~q\ $ (!\clave_ingresada[14]~input_o\)))) # (!\claves_ram[2][15]~q\ & (!\clave_ingresada[15]~input_o\ & (\claves_ram[2][14]~q\ $ 
-- (!\clave_ingresada[14]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[2][15]~q\,
	datab => \clave_ingresada[15]~input_o\,
	datac => \claves_ram[2][14]~q\,
	datad => \clave_ingresada[14]~input_o\,
	combout => \acceso_ok~30_combout\);

-- Location: FF_X22_Y26_N9
\claves_ram[2][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(12),
	sload => VCC,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][12]~q\);

-- Location: LCCOMB_X22_Y26_N2
\claves_ram[2][13]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][13]~feeder_combout\ = clave_temp(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(13),
	combout => \claves_ram[2][13]~feeder_combout\);

-- Location: FF_X22_Y26_N3
\claves_ram[2][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][13]~feeder_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][13]~q\);

-- Location: LCCOMB_X22_Y26_N8
\acceso_ok~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~29_combout\ = (\clave_ingresada[12]~input_o\ & (\claves_ram[2][12]~q\ & (\clave_ingresada[13]~input_o\ $ (!\claves_ram[2][13]~q\)))) # (!\clave_ingresada[12]~input_o\ & (!\claves_ram[2][12]~q\ & (\clave_ingresada[13]~input_o\ $ 
-- (!\claves_ram[2][13]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[12]~input_o\,
	datab => \clave_ingresada[13]~input_o\,
	datac => \claves_ram[2][12]~q\,
	datad => \claves_ram[2][13]~q\,
	combout => \acceso_ok~29_combout\);

-- Location: LCCOMB_X22_Y26_N18
\claves_ram[2][11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[2][11]~feeder_combout\ = clave_temp(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(11),
	combout => \claves_ram[2][11]~feeder_combout\);

-- Location: FF_X22_Y26_N19
\claves_ram[2][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[2][11]~feeder_combout\,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][11]~q\);

-- Location: FF_X22_Y26_N1
\claves_ram[2][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(10),
	sload => VCC,
	ena => \claves_ram[2][15]~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[2][10]~q\);

-- Location: LCCOMB_X22_Y26_N0
\acceso_ok~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~28_combout\ = (\clave_ingresada[11]~input_o\ & (\claves_ram[2][11]~q\ & (\claves_ram[2][10]~q\ $ (!\clave_ingresada[10]~input_o\)))) # (!\clave_ingresada[11]~input_o\ & (!\claves_ram[2][11]~q\ & (\claves_ram[2][10]~q\ $ 
-- (!\clave_ingresada[10]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[11]~input_o\,
	datab => \claves_ram[2][11]~q\,
	datac => \claves_ram[2][10]~q\,
	datad => \clave_ingresada[10]~input_o\,
	combout => \acceso_ok~28_combout\);

-- Location: LCCOMB_X22_Y26_N26
\acceso_ok~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~31_combout\ = (\acceso_ok~27_combout\ & (\acceso_ok~30_combout\ & (\acceso_ok~29_combout\ & \acceso_ok~28_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~27_combout\,
	datab => \acceso_ok~30_combout\,
	datac => \acceso_ok~29_combout\,
	datad => \acceso_ok~28_combout\,
	combout => \acceso_ok~31_combout\);

-- Location: LCCOMB_X26_Y28_N20
\acceso_ok~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~32_combout\ = (!usuarios_on(2) & (\Mux67~1_combout\ & (\acceso_ok~26_combout\ & \acceso_ok~31_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => usuarios_on(2),
	datab => \Mux67~1_combout\,
	datac => \acceso_ok~26_combout\,
	datad => \acceso_ok~31_combout\,
	combout => \acceso_ok~32_combout\);

-- Location: LCCOMB_X23_Y28_N22
\Mux68~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux68~0_combout\ = (\franja_actual[1]~input_o\ & (((\franja_actual[0]~input_o\) # (!\horarios_ram[3][2]~q\)))) # (!\franja_actual[1]~input_o\ & (!\horarios_ram[3][0]~q\ & ((!\franja_actual[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000011011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \franja_actual[1]~input_o\,
	datab => \horarios_ram[3][0]~q\,
	datac => \horarios_ram[3][2]~q\,
	datad => \franja_actual[0]~input_o\,
	combout => \Mux68~0_combout\);

-- Location: LCCOMB_X23_Y28_N18
\Mux68~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux68~1_combout\ = (\Mux68~0_combout\ & (((!\franja_actual[0]~input_o\)) # (!\horarios_ram[3][3]~q\))) # (!\Mux68~0_combout\ & (((!\horarios_ram[3][1]~q\ & \franja_actual[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horarios_ram[3][3]~q\,
	datab => \horarios_ram[3][1]~q\,
	datac => \Mux68~0_combout\,
	datad => \franja_actual[0]~input_o\,
	combout => \Mux68~1_combout\);

-- Location: LCCOMB_X23_Y28_N14
\claves_ram[3][15]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][15]~7_combout\ = (\datos_guardados~0_combout\ & (\claves_ram[1][15]~4_combout\ & (\claves_ram[3][15]~0_combout\ & \Decoder0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \datos_guardados~0_combout\,
	datab => \claves_ram[1][15]~4_combout\,
	datac => \claves_ram[3][15]~0_combout\,
	datad => \Decoder0~2_combout\,
	combout => \claves_ram[3][15]~7_combout\);

-- Location: FF_X24_Y26_N3
\claves_ram[3][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(5),
	sload => VCC,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][5]~q\);

-- Location: LCCOMB_X24_Y26_N12
\claves_ram[3][4]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][4]~27_combout\ = !clave_temp(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(4),
	combout => \claves_ram[3][4]~27_combout\);

-- Location: FF_X24_Y26_N13
\claves_ram[3][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][4]~27_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][4]~q\);

-- Location: LCCOMB_X24_Y26_N2
\acceso_ok~35\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~35_combout\ = (\clave_ingresada[5]~input_o\ & (\claves_ram[3][5]~q\ & (\clave_ingresada[4]~input_o\ $ (\claves_ram[3][4]~q\)))) # (!\clave_ingresada[5]~input_o\ & (!\claves_ram[3][5]~q\ & (\clave_ingresada[4]~input_o\ $ 
-- (\claves_ram[3][4]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[5]~input_o\,
	datab => \clave_ingresada[4]~input_o\,
	datac => \claves_ram[3][5]~q\,
	datad => \claves_ram[3][4]~q\,
	combout => \acceso_ok~35_combout\);

-- Location: LCCOMB_X27_Y28_N16
\claves_ram[3][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][2]~feeder_combout\ = clave_temp(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(2),
	combout => \claves_ram[3][2]~feeder_combout\);

-- Location: FF_X27_Y28_N17
\claves_ram[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][2]~feeder_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][2]~q\);

-- Location: LCCOMB_X27_Y28_N6
\claves_ram[3][3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][3]~26_combout\ = !clave_temp(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(3),
	combout => \claves_ram[3][3]~26_combout\);

-- Location: FF_X27_Y28_N7
\claves_ram[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][3]~26_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][3]~q\);

-- Location: LCCOMB_X27_Y28_N28
\acceso_ok~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~34_combout\ = (\clave_ingresada[2]~input_o\ & (\claves_ram[3][2]~q\ & (\clave_ingresada[3]~input_o\ $ (\claves_ram[3][3]~q\)))) # (!\clave_ingresada[2]~input_o\ & (!\claves_ram[3][2]~q\ & (\clave_ingresada[3]~input_o\ $ 
-- (\claves_ram[3][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[2]~input_o\,
	datab => \claves_ram[3][2]~q\,
	datac => \clave_ingresada[3]~input_o\,
	datad => \claves_ram[3][3]~q\,
	combout => \acceso_ok~34_combout\);

-- Location: LCCOMB_X27_Y28_N22
\claves_ram[3][0]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][0]~25_combout\ = !clave_temp(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(0),
	combout => \claves_ram[3][0]~25_combout\);

-- Location: FF_X27_Y28_N23
\claves_ram[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][0]~25_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][0]~q\);

-- Location: FF_X27_Y28_N5
\claves_ram[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(1),
	sload => VCC,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][1]~q\);

-- Location: LCCOMB_X27_Y28_N4
\acceso_ok~33\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~33_combout\ = (\claves_ram[3][0]~q\ & (!\clave_ingresada[0]~input_o\ & (\claves_ram[3][1]~q\ $ (!\clave_ingresada[1]~input_o\)))) # (!\claves_ram[3][0]~q\ & (\clave_ingresada[0]~input_o\ & (\claves_ram[3][1]~q\ $ 
-- (!\clave_ingresada[1]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[3][0]~q\,
	datab => \clave_ingresada[0]~input_o\,
	datac => \claves_ram[3][1]~q\,
	datad => \clave_ingresada[1]~input_o\,
	combout => \acceso_ok~33_combout\);

-- Location: FF_X27_Y28_N3
\claves_ram[3][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(6),
	sload => VCC,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][6]~q\);

-- Location: LCCOMB_X27_Y28_N20
\claves_ram[3][7]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][7]~28_combout\ = !clave_temp(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(7),
	combout => \claves_ram[3][7]~28_combout\);

-- Location: FF_X27_Y28_N21
\claves_ram[3][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][7]~28_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][7]~q\);

-- Location: LCCOMB_X27_Y28_N2
\acceso_ok~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~36_combout\ = (\clave_ingresada[6]~input_o\ & (\claves_ram[3][6]~q\ & (\clave_ingresada[7]~input_o\ $ (\claves_ram[3][7]~q\)))) # (!\clave_ingresada[6]~input_o\ & (!\claves_ram[3][6]~q\ & (\clave_ingresada[7]~input_o\ $ 
-- (\claves_ram[3][7]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[6]~input_o\,
	datab => \clave_ingresada[7]~input_o\,
	datac => \claves_ram[3][6]~q\,
	datad => \claves_ram[3][7]~q\,
	combout => \acceso_ok~36_combout\);

-- Location: LCCOMB_X27_Y28_N10
\acceso_ok~37\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~37_combout\ = (\acceso_ok~35_combout\ & (\acceso_ok~34_combout\ & (\acceso_ok~33_combout\ & \acceso_ok~36_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~35_combout\,
	datab => \acceso_ok~34_combout\,
	datac => \acceso_ok~33_combout\,
	datad => \acceso_ok~36_combout\,
	combout => \acceso_ok~37_combout\);

-- Location: LCCOMB_X24_Y28_N16
\usuarios_on[3]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuarios_on[3]~7_combout\ = (\Decoder0~2_combout\ & (!\usuarios_on[1]~3_combout\ & ((\usuarios_on[0]~8_combout\) # (usuarios_on(3))))) # (!\Decoder0~2_combout\ & (((usuarios_on(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Decoder0~2_combout\,
	datab => \usuarios_on[0]~8_combout\,
	datac => usuarios_on(3),
	datad => \usuarios_on[1]~3_combout\,
	combout => \usuarios_on[3]~7_combout\);

-- Location: FF_X24_Y28_N17
\usuarios_on[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \usuarios_on[3]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => usuarios_on(3));

-- Location: FF_X21_Y28_N23
\claves_ram[3][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(14),
	sload => VCC,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][14]~q\);

-- Location: LCCOMB_X21_Y28_N20
\claves_ram[3][15]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][15]~32_combout\ = !clave_temp(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(15),
	combout => \claves_ram[3][15]~32_combout\);

-- Location: FF_X21_Y28_N21
\claves_ram[3][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][15]~32_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][15]~q\);

-- Location: LCCOMB_X21_Y28_N22
\acceso_ok~41\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~41_combout\ = (\clave_ingresada[15]~input_o\ & (!\claves_ram[3][15]~q\ & (\clave_ingresada[14]~input_o\ $ (!\claves_ram[3][14]~q\)))) # (!\clave_ingresada[15]~input_o\ & (\claves_ram[3][15]~q\ & (\clave_ingresada[14]~input_o\ $ 
-- (!\claves_ram[3][14]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[15]~input_o\,
	datab => \clave_ingresada[14]~input_o\,
	datac => \claves_ram[3][14]~q\,
	datad => \claves_ram[3][15]~q\,
	combout => \acceso_ok~41_combout\);

-- Location: LCCOMB_X21_Y28_N2
\claves_ram[3][11]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][11]~30_combout\ = !clave_temp(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(11),
	combout => \claves_ram[3][11]~30_combout\);

-- Location: FF_X21_Y28_N3
\claves_ram[3][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][11]~30_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][11]~q\);

-- Location: FF_X21_Y28_N1
\claves_ram[3][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(10),
	sload => VCC,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][10]~q\);

-- Location: LCCOMB_X21_Y28_N0
\acceso_ok~39\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~39_combout\ = (\clave_ingresada[10]~input_o\ & (\claves_ram[3][10]~q\ & (\claves_ram[3][11]~q\ $ (\clave_ingresada[11]~input_o\)))) # (!\clave_ingresada[10]~input_o\ & (!\claves_ram[3][10]~q\ & (\claves_ram[3][11]~q\ $ 
-- (\clave_ingresada[11]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[10]~input_o\,
	datab => \claves_ram[3][11]~q\,
	datac => \claves_ram[3][10]~q\,
	datad => \clave_ingresada[11]~input_o\,
	combout => \acceso_ok~39_combout\);

-- Location: LCCOMB_X22_Y28_N24
\claves_ram[3][12]~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][12]~31_combout\ = !clave_temp(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(12),
	combout => \claves_ram[3][12]~31_combout\);

-- Location: FF_X22_Y28_N25
\claves_ram[3][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][12]~31_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][12]~q\);

-- Location: FF_X21_Y28_N5
\claves_ram[3][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(13),
	sload => VCC,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][13]~q\);

-- Location: LCCOMB_X21_Y28_N4
\acceso_ok~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~40_combout\ = (\clave_ingresada[13]~input_o\ & (\claves_ram[3][13]~q\ & (\claves_ram[3][12]~q\ $ (\clave_ingresada[12]~input_o\)))) # (!\clave_ingresada[13]~input_o\ & (!\claves_ram[3][13]~q\ & (\claves_ram[3][12]~q\ $ 
-- (\clave_ingresada[12]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[13]~input_o\,
	datab => \claves_ram[3][12]~q\,
	datac => \claves_ram[3][13]~q\,
	datad => \clave_ingresada[12]~input_o\,
	combout => \acceso_ok~40_combout\);

-- Location: FF_X21_Y28_N25
\claves_ram[3][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(9),
	sload => VCC,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][9]~q\);

-- Location: LCCOMB_X21_Y28_N10
\claves_ram[3][8]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[3][8]~29_combout\ = !clave_temp(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(8),
	combout => \claves_ram[3][8]~29_combout\);

-- Location: FF_X21_Y28_N11
\claves_ram[3][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[3][8]~29_combout\,
	ena => \claves_ram[3][15]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[3][8]~q\);

-- Location: LCCOMB_X21_Y28_N24
\acceso_ok~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~38_combout\ = (\clave_ingresada[9]~input_o\ & (\claves_ram[3][9]~q\ & (\clave_ingresada[8]~input_o\ $ (\claves_ram[3][8]~q\)))) # (!\clave_ingresada[9]~input_o\ & (!\claves_ram[3][9]~q\ & (\clave_ingresada[8]~input_o\ $ 
-- (\claves_ram[3][8]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[9]~input_o\,
	datab => \clave_ingresada[8]~input_o\,
	datac => \claves_ram[3][9]~q\,
	datad => \claves_ram[3][8]~q\,
	combout => \acceso_ok~38_combout\);

-- Location: LCCOMB_X21_Y28_N14
\acceso_ok~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~42_combout\ = (\acceso_ok~41_combout\ & (\acceso_ok~39_combout\ & (\acceso_ok~40_combout\ & \acceso_ok~38_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~41_combout\,
	datab => \acceso_ok~39_combout\,
	datac => \acceso_ok~40_combout\,
	datad => \acceso_ok~38_combout\,
	combout => \acceso_ok~42_combout\);

-- Location: LCCOMB_X26_Y28_N26
\acceso_ok~43\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~43_combout\ = (\Mux68~1_combout\ & (\acceso_ok~37_combout\ & (!usuarios_on(3) & \acceso_ok~42_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Mux68~1_combout\,
	datab => \acceso_ok~37_combout\,
	datac => usuarios_on(3),
	datad => \acceso_ok~42_combout\,
	combout => \acceso_ok~43_combout\);

-- Location: LCCOMB_X24_Y28_N24
\usuarios_on[1]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuarios_on[1]~5_combout\ = (\Decoder0~0_combout\ & (!\usuarios_on[1]~3_combout\ & ((\usuarios_on[0]~8_combout\) # (usuarios_on(1))))) # (!\Decoder0~0_combout\ & (((usuarios_on(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Decoder0~0_combout\,
	datab => \usuarios_on[0]~8_combout\,
	datac => usuarios_on(1),
	datad => \usuarios_on[1]~3_combout\,
	combout => \usuarios_on[1]~5_combout\);

-- Location: FF_X24_Y28_N25
\usuarios_on[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \usuarios_on[1]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => usuarios_on(1));

-- Location: LCCOMB_X23_Y26_N2
\claves_ram[1][15]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][15]~5_combout\ = (\claves_ram[3][15]~0_combout\ & (\claves_ram[1][15]~4_combout\ & (\datos_guardados~0_combout\ & \Decoder0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[3][15]~0_combout\,
	datab => \claves_ram[1][15]~4_combout\,
	datac => \datos_guardados~0_combout\,
	datad => \Decoder0~0_combout\,
	combout => \claves_ram[1][15]~5_combout\);

-- Location: FF_X22_Y26_N5
\claves_ram[1][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(9),
	sload => VCC,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][9]~q\);

-- Location: LCCOMB_X22_Y26_N12
\claves_ram[1][8]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][8]~18_combout\ = !clave_temp(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(8),
	combout => \claves_ram[1][8]~18_combout\);

-- Location: LCCOMB_X23_Y26_N4
\claves_ram[1][8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][8]~feeder_combout\ = \claves_ram[1][8]~18_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \claves_ram[1][8]~18_combout\,
	combout => \claves_ram[1][8]~feeder_combout\);

-- Location: FF_X23_Y26_N5
\claves_ram[1][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][8]~feeder_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][8]~q\);

-- Location: LCCOMB_X22_Y26_N4
\acceso_ok~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~16_combout\ = (\clave_ingresada[8]~input_o\ & (!\claves_ram[1][8]~q\ & (\clave_ingresada[9]~input_o\ $ (!\claves_ram[1][9]~q\)))) # (!\clave_ingresada[8]~input_o\ & (\claves_ram[1][8]~q\ & (\clave_ingresada[9]~input_o\ $ 
-- (!\claves_ram[1][9]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[8]~input_o\,
	datab => \clave_ingresada[9]~input_o\,
	datac => \claves_ram[1][9]~q\,
	datad => \claves_ram[1][8]~q\,
	combout => \acceso_ok~16_combout\);

-- Location: FF_X22_Y26_N29
\claves_ram[1][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(15),
	sload => VCC,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][15]~q\);

-- Location: LCCOMB_X23_Y26_N24
\claves_ram[1][14]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][14]~20_combout\ = !clave_temp(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(14),
	combout => \claves_ram[1][14]~20_combout\);

-- Location: FF_X23_Y26_N25
\claves_ram[1][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][14]~20_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][14]~q\);

-- Location: LCCOMB_X22_Y26_N28
\acceso_ok~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~19_combout\ = (\clave_ingresada[15]~input_o\ & (\claves_ram[1][15]~q\ & (\clave_ingresada[14]~input_o\ $ (\claves_ram[1][14]~q\)))) # (!\clave_ingresada[15]~input_o\ & (!\claves_ram[1][15]~q\ & (\clave_ingresada[14]~input_o\ $ 
-- (\claves_ram[1][14]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[15]~input_o\,
	datab => \clave_ingresada[14]~input_o\,
	datac => \claves_ram[1][15]~q\,
	datad => \claves_ram[1][14]~q\,
	combout => \acceso_ok~19_combout\);

-- Location: FF_X22_Y26_N31
\claves_ram[1][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(12),
	sload => VCC,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][12]~q\);

-- Location: LCCOMB_X22_Y26_N20
\claves_ram[1][13]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][13]~feeder_combout\ = clave_temp(13)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(13),
	combout => \claves_ram[1][13]~feeder_combout\);

-- Location: FF_X22_Y26_N21
\claves_ram[1][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][13]~feeder_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][13]~q\);

-- Location: LCCOMB_X22_Y26_N30
\acceso_ok~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~18_combout\ = (\clave_ingresada[12]~input_o\ & (\claves_ram[1][12]~q\ & (\clave_ingresada[13]~input_o\ $ (!\claves_ram[1][13]~q\)))) # (!\clave_ingresada[12]~input_o\ & (!\claves_ram[1][12]~q\ & (\clave_ingresada[13]~input_o\ $ 
-- (!\claves_ram[1][13]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010000100001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[12]~input_o\,
	datab => \clave_ingresada[13]~input_o\,
	datac => \claves_ram[1][12]~q\,
	datad => \claves_ram[1][13]~q\,
	combout => \acceso_ok~18_combout\);

-- Location: LCCOMB_X23_Y26_N14
\claves_ram[1][10]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][10]~19_combout\ = !clave_temp(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(10),
	combout => \claves_ram[1][10]~19_combout\);

-- Location: FF_X23_Y26_N15
\claves_ram[1][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][10]~19_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][10]~q\);

-- Location: FF_X22_Y26_N23
\claves_ram[1][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(11),
	sload => VCC,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][11]~q\);

-- Location: LCCOMB_X22_Y26_N22
\acceso_ok~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~17_combout\ = (\clave_ingresada[11]~input_o\ & (\claves_ram[1][11]~q\ & (\claves_ram[1][10]~q\ $ (\clave_ingresada[10]~input_o\)))) # (!\clave_ingresada[11]~input_o\ & (!\claves_ram[1][11]~q\ & (\claves_ram[1][10]~q\ $ 
-- (\clave_ingresada[10]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[11]~input_o\,
	datab => \claves_ram[1][10]~q\,
	datac => \claves_ram[1][11]~q\,
	datad => \clave_ingresada[10]~input_o\,
	combout => \acceso_ok~17_combout\);

-- Location: LCCOMB_X21_Y26_N6
\acceso_ok~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~20_combout\ = (\acceso_ok~16_combout\ & (\acceso_ok~19_combout\ & (\acceso_ok~18_combout\ & \acceso_ok~17_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~16_combout\,
	datab => \acceso_ok~19_combout\,
	datac => \acceso_ok~18_combout\,
	datad => \acceso_ok~17_combout\,
	combout => \acceso_ok~20_combout\);

-- Location: LCCOMB_X23_Y26_N16
\claves_ram[1][2]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][2]~15_combout\ = !clave_temp(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(2),
	combout => \claves_ram[1][2]~15_combout\);

-- Location: FF_X23_Y26_N17
\claves_ram[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][2]~15_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][2]~q\);

-- Location: FF_X23_Y26_N7
\claves_ram[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(3),
	sload => VCC,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][3]~q\);

-- Location: LCCOMB_X23_Y26_N6
\acceso_ok~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~12_combout\ = (\clave_ingresada[2]~input_o\ & (!\claves_ram[1][2]~q\ & (\claves_ram[1][3]~q\ $ (!\clave_ingresada[3]~input_o\)))) # (!\clave_ingresada[2]~input_o\ & (\claves_ram[1][2]~q\ & (\claves_ram[1][3]~q\ $ 
-- (!\clave_ingresada[3]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[2]~input_o\,
	datab => \claves_ram[1][2]~q\,
	datac => \claves_ram[1][3]~q\,
	datad => \clave_ingresada[3]~input_o\,
	combout => \acceso_ok~12_combout\);

-- Location: FF_X23_Y26_N19
\claves_ram[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(4),
	sload => VCC,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][4]~q\);

-- Location: LCCOMB_X23_Y26_N28
\claves_ram[1][5]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][5]~16_combout\ = !clave_temp(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(5),
	combout => \claves_ram[1][5]~16_combout\);

-- Location: FF_X23_Y26_N29
\claves_ram[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][5]~16_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][5]~q\);

-- Location: LCCOMB_X23_Y26_N18
\acceso_ok~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~13_combout\ = (\clave_ingresada[4]~input_o\ & (\claves_ram[1][4]~q\ & (\clave_ingresada[5]~input_o\ $ (\claves_ram[1][5]~q\)))) # (!\clave_ingresada[4]~input_o\ & (!\claves_ram[1][4]~q\ & (\clave_ingresada[5]~input_o\ $ 
-- (\claves_ram[1][5]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[4]~input_o\,
	datab => \clave_ingresada[5]~input_o\,
	datac => \claves_ram[1][4]~q\,
	datad => \claves_ram[1][5]~q\,
	combout => \acceso_ok~13_combout\);

-- Location: FF_X23_Y26_N27
\claves_ram[1][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => clave_temp(7),
	sload => VCC,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][7]~q\);

-- Location: LCCOMB_X23_Y26_N12
\claves_ram[1][6]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][6]~17_combout\ = !clave_temp(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(6),
	combout => \claves_ram[1][6]~17_combout\);

-- Location: FF_X23_Y26_N13
\claves_ram[1][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][6]~17_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][6]~q\);

-- Location: LCCOMB_X23_Y26_N26
\acceso_ok~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~14_combout\ = (\clave_ingresada[6]~input_o\ & (!\claves_ram[1][6]~q\ & (\clave_ingresada[7]~input_o\ $ (!\claves_ram[1][7]~q\)))) # (!\clave_ingresada[6]~input_o\ & (\claves_ram[1][6]~q\ & (\clave_ingresada[7]~input_o\ $ 
-- (!\claves_ram[1][7]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \clave_ingresada[6]~input_o\,
	datab => \clave_ingresada[7]~input_o\,
	datac => \claves_ram[1][7]~q\,
	datad => \claves_ram[1][6]~q\,
	combout => \acceso_ok~14_combout\);

-- Location: LCCOMB_X23_Y26_N30
\claves_ram[1][1]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][1]~14_combout\ = !clave_temp(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => clave_temp(1),
	combout => \claves_ram[1][1]~14_combout\);

-- Location: FF_X23_Y26_N31
\claves_ram[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][1]~14_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][1]~q\);

-- Location: LCCOMB_X23_Y26_N8
\claves_ram[1][0]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \claves_ram[1][0]~13_combout\ = !clave_temp(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => clave_temp(0),
	combout => \claves_ram[1][0]~13_combout\);

-- Location: FF_X23_Y26_N9
\claves_ram[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \claves_ram[1][0]~13_combout\,
	ena => \claves_ram[1][15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \claves_ram[1][0]~q\);

-- Location: LCCOMB_X23_Y26_N0
\acceso_ok~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~11_combout\ = (\claves_ram[1][1]~q\ & (!\clave_ingresada[1]~input_o\ & (\claves_ram[1][0]~q\ $ (\clave_ingresada[0]~input_o\)))) # (!\claves_ram[1][1]~q\ & (\clave_ingresada[1]~input_o\ & (\claves_ram[1][0]~q\ $ 
-- (\clave_ingresada[0]~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \claves_ram[1][1]~q\,
	datab => \claves_ram[1][0]~q\,
	datac => \clave_ingresada[0]~input_o\,
	datad => \clave_ingresada[1]~input_o\,
	combout => \acceso_ok~11_combout\);

-- Location: LCCOMB_X23_Y26_N10
\acceso_ok~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~15_combout\ = (\acceso_ok~12_combout\ & (\acceso_ok~13_combout\ & (\acceso_ok~14_combout\ & \acceso_ok~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~12_combout\,
	datab => \acceso_ok~13_combout\,
	datac => \acceso_ok~14_combout\,
	datad => \acceso_ok~11_combout\,
	combout => \acceso_ok~15_combout\);

-- Location: LCCOMB_X26_Y26_N18
\Mux66~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux66~0_combout\ = (\franja_actual[1]~input_o\ & ((\horarios_ram[1][2]~q\) # ((\franja_actual[0]~input_o\)))) # (!\franja_actual[1]~input_o\ & (((!\franja_actual[0]~input_o\ & \horarios_ram[1][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \franja_actual[1]~input_o\,
	datab => \horarios_ram[1][2]~q\,
	datac => \franja_actual[0]~input_o\,
	datad => \horarios_ram[1][0]~q\,
	combout => \Mux66~0_combout\);

-- Location: LCCOMB_X26_Y26_N2
\Mux66~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux66~1_combout\ = (\franja_actual[0]~input_o\ & ((\Mux66~0_combout\ & (\horarios_ram[1][3]~q\)) # (!\Mux66~0_combout\ & ((!\horarios_ram[1][1]~q\))))) # (!\franja_actual[0]~input_o\ & (((\Mux66~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \horarios_ram[1][3]~q\,
	datab => \horarios_ram[1][1]~q\,
	datac => \franja_actual[0]~input_o\,
	datad => \Mux66~0_combout\,
	combout => \Mux66~1_combout\);

-- Location: LCCOMB_X26_Y28_N28
\acceso_ok~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~21_combout\ = (!usuarios_on(1) & (\acceso_ok~20_combout\ & (\acceso_ok~15_combout\ & \Mux66~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => usuarios_on(1),
	datab => \acceso_ok~20_combout\,
	datac => \acceso_ok~15_combout\,
	datad => \Mux66~1_combout\,
	combout => \acceso_ok~21_combout\);

-- Location: LCCOMB_X26_Y28_N0
\acceso_ok~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \acceso_ok~44_combout\ = (\acceso_ok~10_combout\) # ((\acceso_ok~32_combout\) # ((\acceso_ok~43_combout\) # (\acceso_ok~21_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \acceso_ok~10_combout\,
	datab => \acceso_ok~32_combout\,
	datac => \acceso_ok~43_combout\,
	datad => \acceso_ok~21_combout\,
	combout => \acceso_ok~44_combout\);

-- Location: FF_X24_Y28_N1
\datos_guardados~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	asdata => \datos_guardados~0_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \datos_guardados~reg0_q\);

-- Location: LCCOMB_X26_Y27_N16
\usuario_eliminado~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \usuario_eliminado~0_combout\ = (\modo_admin~input_o\ & (!\tecla_pulso~combout\ & (\estado.IDENTIFICAR_MODIFICACION~q\ & \Mux40~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \modo_admin~input_o\,
	datab => \tecla_pulso~combout\,
	datac => \estado.IDENTIFICAR_MODIFICACION~q\,
	datad => \Mux40~0_combout\,
	combout => \usuario_eliminado~0_combout\);

-- Location: FF_X26_Y27_N17
\usuario_eliminado~reg0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \usuario_eliminado~0_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \usuario_eliminado~reg0_q\);

-- Location: LCCOMB_X26_Y27_N22
\Mux69~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux69~0_combout\ = (usuario_sel(1) & (((usuario_sel(0))))) # (!usuario_sel(1) & ((usuario_sel(0) & ((!usuarios_on(1)))) # (!usuario_sel(0) & (!usuarios_on(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000111110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => usuarios_on(0),
	datab => usuario_sel(1),
	datac => usuario_sel(0),
	datad => usuarios_on(1),
	combout => \Mux69~0_combout\);

-- Location: LCCOMB_X26_Y28_N14
\Mux69~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Mux69~1_combout\ = (usuario_sel(1) & ((\Mux69~0_combout\ & (!usuarios_on(3))) # (!\Mux69~0_combout\ & ((!usuarios_on(2)))))) # (!usuario_sel(1) & (((\Mux69~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => usuarios_on(3),
	datab => usuarios_on(2),
	datac => usuario_sel(1),
	datad => \Mux69~0_combout\,
	combout => \Mux69~1_combout\);

-- Location: LCCOMB_X26_Y27_N24
\Selector0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \Selector0~1_combout\ = (\usuario_listo~q\ & ((\Selector0~0_combout\) # ((!\estado.IDENTIFICACION_USUARIOS~q\)))) # (!\usuario_listo~q\ & (((\Mux2~0_combout\ & !\estado.IDENTIFICACION_USUARIOS~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Selector0~0_combout\,
	datab => \Mux2~0_combout\,
	datac => \usuario_listo~q\,
	datad => \estado.IDENTIFICACION_USUARIOS~q\,
	combout => \Selector0~1_combout\);

-- Location: FF_X26_Y27_N25
usuario_listo : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk_sys~inputclkctrl_outclk\,
	d => \Selector0~1_combout\,
	clrn => \ALT_INV_rst_n~inputclkctrl_outclk\,
	sclr => \ALT_INV_modo_admin~input_o\,
	ena => \clave_temp[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \usuario_listo~q\);

ww_acceso_permitido <= \acceso_permitido~output_o\;

ww_datos_guardados <= \datos_guardados~output_o\;

ww_usuario_eliminado <= \usuario_eliminado~output_o\;

ww_usuario_habilitado <= \usuario_habilitado~output_o\;

ww_indice_usuario(0) <= \indice_usuario[0]~output_o\;

ww_indice_usuario(1) <= \indice_usuario[1]~output_o\;

ww_usuario_cargado <= \usuario_cargado~output_o\;

ww_mascara_horario(0) <= \mascara_horario[0]~output_o\;

ww_mascara_horario(1) <= \mascara_horario[1]~output_o\;

ww_mascara_horario(2) <= \mascara_horario[2]~output_o\;

ww_mascara_horario(3) <= \mascara_horario[3]~output_o\;

ww_modo_edicion_hora <= \modo_edicion_hora~output_o\;

ww_total_digitos(0) <= \total_digitos[0]~output_o\;

ww_total_digitos(1) <= \total_digitos[1]~output_o\;

ww_total_digitos(2) <= \total_digitos[2]~output_o\;

ww_buffer_clave(0) <= \buffer_clave[0]~output_o\;

ww_buffer_clave(1) <= \buffer_clave[1]~output_o\;

ww_buffer_clave(2) <= \buffer_clave[2]~output_o\;

ww_buffer_clave(3) <= \buffer_clave[3]~output_o\;

ww_buffer_clave(4) <= \buffer_clave[4]~output_o\;

ww_buffer_clave(5) <= \buffer_clave[5]~output_o\;

ww_buffer_clave(6) <= \buffer_clave[6]~output_o\;

ww_buffer_clave(7) <= \buffer_clave[7]~output_o\;

ww_buffer_clave(8) <= \buffer_clave[8]~output_o\;

ww_buffer_clave(9) <= \buffer_clave[9]~output_o\;

ww_buffer_clave(10) <= \buffer_clave[10]~output_o\;

ww_buffer_clave(11) <= \buffer_clave[11]~output_o\;

ww_buffer_clave(12) <= \buffer_clave[12]~output_o\;

ww_buffer_clave(13) <= \buffer_clave[13]~output_o\;

ww_buffer_clave(14) <= \buffer_clave[14]~output_o\;

ww_buffer_clave(15) <= \buffer_clave[15]~output_o\;
END structure;


