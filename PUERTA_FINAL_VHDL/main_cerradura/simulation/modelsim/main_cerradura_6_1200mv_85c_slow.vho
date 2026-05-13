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

-- DATE "05/07/2026 17:32:28"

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

ENTITY 	main_cerradura IS
    PORT (
	CLOCK_50 : IN std_logic;
	Reset : IN std_logic;
	UP_DOWN : IN std_logic;
	sensor_puerta : IN std_logic;
	Fila : IN std_logic_vector(3 DOWNTO 0);
	Columna : BUFFER std_logic_vector(3 DOWNTO 0);
	HEX0 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX1 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX2 : BUFFER std_logic_vector(6 DOWNTO 0);
	HEX3 : BUFFER std_logic_vector(6 DOWNTO 0);
	BEEP : BUFFER std_logic;
	servo_pwm : BUFFER std_logic;
	LED_OPEN : BUFFER std_logic;
	LED_ALARMA : BUFFER std_logic;
	LED_CONFIG : BUFFER std_logic
	);
END main_cerradura;

-- Design Ports Information
-- Columna[0]	=>  Location: PIN_AA10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Columna[1]	=>  Location: PIN_AA8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Columna[2]	=>  Location: PIN_AA5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Columna[3]	=>  Location: PIN_AB4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[0]	=>  Location: PIN_E11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[1]	=>  Location: PIN_F11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[2]	=>  Location: PIN_H12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[3]	=>  Location: PIN_H13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[4]	=>  Location: PIN_G12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[5]	=>  Location: PIN_F12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX0[6]	=>  Location: PIN_F13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[0]	=>  Location: PIN_A13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[1]	=>  Location: PIN_B13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[2]	=>  Location: PIN_C13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[3]	=>  Location: PIN_A14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[4]	=>  Location: PIN_B14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[5]	=>  Location: PIN_E14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX1[6]	=>  Location: PIN_A15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_D15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_A16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_B16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_E15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_A17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_B17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_F14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_B18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_A19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_G15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- BEEP	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- servo_pwm	=>  Location: PIN_AA17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED_OPEN	=>  Location: PIN_E1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED_ALARMA	=>  Location: PIN_B1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- LED_CONFIG	=>  Location: PIN_C2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLOCK_50	=>  Location: PIN_G21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Reset	=>  Location: PIN_D2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sensor_puerta	=>  Location: PIN_T12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[0]	=>  Location: PIN_AB16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[2]	=>  Location: PIN_AB15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[1]	=>  Location: PIN_AA16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- Fila[3]	=>  Location: PIN_AB14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- UP_DOWN	=>  Location: PIN_J6,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF main_cerradura IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLOCK_50 : std_logic;
SIGNAL ww_Reset : std_logic;
SIGNAL ww_UP_DOWN : std_logic;
SIGNAL ww_sensor_puerta : std_logic;
SIGNAL ww_Fila : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_Columna : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_HEX0 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX1 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_BEEP : std_logic;
SIGNAL ww_servo_pwm : std_logic;
SIGNAL ww_LED_OPEN : std_logic;
SIGNAL ww_LED_ALARMA : std_logic;
SIGNAL ww_LED_CONFIG : std_logic;
SIGNAL \U_DIV|out1~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \CLOCK_50~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \Columna[0]~output_o\ : std_logic;
SIGNAL \Columna[1]~output_o\ : std_logic;
SIGNAL \Columna[2]~output_o\ : std_logic;
SIGNAL \Columna[3]~output_o\ : std_logic;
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
SIGNAL \BEEP~output_o\ : std_logic;
SIGNAL \servo_pwm~output_o\ : std_logic;
SIGNAL \LED_OPEN~output_o\ : std_logic;
SIGNAL \LED_ALARMA~output_o\ : std_logic;
SIGNAL \LED_CONFIG~output_o\ : std_logic;
SIGNAL \CLOCK_50~input_o\ : std_logic;
SIGNAL \CLOCK_50~inputclkctrl_outclk\ : std_logic;
SIGNAL \U_TECLADO|col_idx[0]~0_combout\ : std_logic;
SIGNAL \Reset~input_o\ : std_logic;
SIGNAL \U_TECLADO|Add2~0_combout\ : std_logic;
SIGNAL \U_TECLADO|scan_div~6_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~1\ : std_logic;
SIGNAL \U_TECLADO|Add2~2_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~3\ : std_logic;
SIGNAL \U_TECLADO|Add2~4_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~5\ : std_logic;
SIGNAL \U_TECLADO|Add2~6_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~7\ : std_logic;
SIGNAL \U_TECLADO|Add2~8_combout\ : std_logic;
SIGNAL \U_TECLADO|scan_div~5_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~9\ : std_logic;
SIGNAL \U_TECLADO|Add2~10_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~11\ : std_logic;
SIGNAL \U_TECLADO|Add2~12_combout\ : std_logic;
SIGNAL \U_TECLADO|scan_div~4_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~13\ : std_logic;
SIGNAL \U_TECLADO|Add2~14_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~15\ : std_logic;
SIGNAL \U_TECLADO|Add2~16_combout\ : std_logic;
SIGNAL \U_TECLADO|scan_div~3_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~17\ : std_logic;
SIGNAL \U_TECLADO|Add2~18_combout\ : std_logic;
SIGNAL \U_TECLADO|scan_div~2_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~19\ : std_logic;
SIGNAL \U_TECLADO|Add2~20_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~21\ : std_logic;
SIGNAL \U_TECLADO|Add2~22_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~23\ : std_logic;
SIGNAL \U_TECLADO|Add2~24_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~25\ : std_logic;
SIGNAL \U_TECLADO|Add2~26_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~27\ : std_logic;
SIGNAL \U_TECLADO|Add2~28_combout\ : std_logic;
SIGNAL \U_TECLADO|scan_div~1_combout\ : std_logic;
SIGNAL \U_TECLADO|Add2~29\ : std_logic;
SIGNAL \U_TECLADO|Add2~30_combout\ : std_logic;
SIGNAL \U_TECLADO|scan_div~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Equal0~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Equal0~3_combout\ : std_logic;
SIGNAL \U_TECLADO|Equal0~1_combout\ : std_logic;
SIGNAL \U_TECLADO|Equal0~2_combout\ : std_logic;
SIGNAL \U_TECLADO|Equal0~4_combout\ : std_logic;
SIGNAL \U_TECLADO|Add1~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux3~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux2~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux1~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux7~0_combout\ : std_logic;
SIGNAL \Fila[0]~input_o\ : std_logic;
SIGNAL \Fila[1]~input_o\ : std_logic;
SIGNAL \U_TECLADO|Equal1~0_combout\ : std_logic;
SIGNAL \Fila[2]~input_o\ : std_logic;
SIGNAL \U_TECLADO|row_index~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux8~0_combout\ : std_logic;
SIGNAL \Fila[3]~input_o\ : std_logic;
SIGNAL \U_TECLADO|Equal1~1_combout\ : std_logic;
SIGNAL \U_TECLADO|release_count[0]~5_combout\ : std_logic;
SIGNAL \U_TECLADO|Equal1~2_combout\ : std_logic;
SIGNAL \U_TECLADO|key_armed~0_combout\ : std_logic;
SIGNAL \U_TECLADO|release_count[4]~15_combout\ : std_logic;
SIGNAL \U_TECLADO|release_count[0]~6\ : std_logic;
SIGNAL \U_TECLADO|release_count[1]~7_combout\ : std_logic;
SIGNAL \U_TECLADO|release_count[1]~8\ : std_logic;
SIGNAL \U_TECLADO|release_count[2]~9_combout\ : std_logic;
SIGNAL \U_TECLADO|release_count[2]~10\ : std_logic;
SIGNAL \U_TECLADO|release_count[3]~11_combout\ : std_logic;
SIGNAL \U_TECLADO|release_count[3]~12\ : std_logic;
SIGNAL \U_TECLADO|release_count[4]~13_combout\ : std_logic;
SIGNAL \U_TECLADO|key_armed~1_combout\ : std_logic;
SIGNAL \U_TECLADO|key_armed~q\ : std_logic;
SIGNAL \U_TECLADO|key_latched[3]~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux9~0_combout\ : std_logic;
SIGNAL \U_TECLADO|tecla_valida~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|tecla_ant~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|pulso_tecla~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux10~0_combout\ : std_logic;
SIGNAL \U_TECLADO|Mux7~1_combout\ : std_logic;
SIGNAL \tecla_salir_s~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector23~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector23~3_combout\ : std_logic;
SIGNAL \tecla_salir_s~combout\ : std_logic;
SIGNAL \U_FSM|salir_prev~feeder_combout\ : std_logic;
SIGNAL \U_FSM|salir_prev~q\ : std_logic;
SIGNAL \U_FSM|Selector9~6_combout\ : std_logic;
SIGNAL \U_SHIFT|contador~2_combout\ : std_logic;
SIGNAL \U_SHIFT|Add0~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector3~0_combout\ : std_logic;
SIGNAL \tecla_admin_s~0_combout\ : std_logic;
SIGNAL \tecla_admin_s~combout\ : std_logic;
SIGNAL \U_FSM|admin_prev~q\ : std_logic;
SIGNAL \sensor_puerta~input_o\ : std_logic;
SIGNAL \U_FSM|Selector8~3_combout\ : std_logic;
SIGNAL \U_FSM|Selector14~2_combout\ : std_logic;
SIGNAL \U_FSM|Selector8~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector8~2_combout\ : std_logic;
SIGNAL \U_FSM|Selector8~4_combout\ : std_logic;
SIGNAL \U_FSM|sensor_armado~q\ : std_logic;
SIGNAL \U_FSM|Selector9~5_combout\ : std_logic;
SIGNAL \U_FSM|Selector7~0_combout\ : std_logic;
SIGNAL \U_DIV|Add0~0_combout\ : std_logic;
SIGNAL \U_DIV|Add0~1\ : std_logic;
SIGNAL \U_DIV|Add0~2_combout\ : std_logic;
SIGNAL \U_DIV|Add0~3\ : std_logic;
SIGNAL \U_DIV|Add0~4_combout\ : std_logic;
SIGNAL \U_DIV|Add0~5\ : std_logic;
SIGNAL \U_DIV|Add0~6_combout\ : std_logic;
SIGNAL \U_DIV|Add0~7\ : std_logic;
SIGNAL \U_DIV|Add0~8_combout\ : std_logic;
SIGNAL \U_DIV|Add0~9\ : std_logic;
SIGNAL \U_DIV|Add0~10_combout\ : std_logic;
SIGNAL \U_DIV|Add0~11\ : std_logic;
SIGNAL \U_DIV|Add0~12_combout\ : std_logic;
SIGNAL \U_DIV|Add0~13\ : std_logic;
SIGNAL \U_DIV|Add0~14_combout\ : std_logic;
SIGNAL \U_DIV|cnt~11_combout\ : std_logic;
SIGNAL \U_DIV|Add0~15\ : std_logic;
SIGNAL \U_DIV|Add0~16_combout\ : std_logic;
SIGNAL \U_DIV|Add0~17\ : std_logic;
SIGNAL \U_DIV|Add0~18_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~5_combout\ : std_logic;
SIGNAL \U_DIV|Add0~19\ : std_logic;
SIGNAL \U_DIV|Add0~20_combout\ : std_logic;
SIGNAL \U_DIV|Add0~21\ : std_logic;
SIGNAL \U_DIV|Add0~22_combout\ : std_logic;
SIGNAL \U_DIV|Add0~23\ : std_logic;
SIGNAL \U_DIV|Add0~24_combout\ : std_logic;
SIGNAL \U_DIV|cnt~10_combout\ : std_logic;
SIGNAL \U_DIV|Add0~25\ : std_logic;
SIGNAL \U_DIV|Add0~26_combout\ : std_logic;
SIGNAL \U_DIV|cnt~9_combout\ : std_logic;
SIGNAL \U_DIV|Add0~27\ : std_logic;
SIGNAL \U_DIV|Add0~28_combout\ : std_logic;
SIGNAL \U_DIV|cnt~8_combout\ : std_logic;
SIGNAL \U_DIV|Add0~29\ : std_logic;
SIGNAL \U_DIV|Add0~30_combout\ : std_logic;
SIGNAL \U_DIV|cnt~7_combout\ : std_logic;
SIGNAL \U_DIV|Add0~31\ : std_logic;
SIGNAL \U_DIV|Add0~32_combout\ : std_logic;
SIGNAL \U_DIV|Add0~33\ : std_logic;
SIGNAL \U_DIV|Add0~34_combout\ : std_logic;
SIGNAL \U_DIV|cnt~6_combout\ : std_logic;
SIGNAL \U_DIV|Add0~35\ : std_logic;
SIGNAL \U_DIV|Add0~36_combout\ : std_logic;
SIGNAL \U_DIV|Add0~37\ : std_logic;
SIGNAL \U_DIV|Add0~38_combout\ : std_logic;
SIGNAL \U_DIV|cnt~5_combout\ : std_logic;
SIGNAL \U_DIV|Add0~39\ : std_logic;
SIGNAL \U_DIV|Add0~40_combout\ : std_logic;
SIGNAL \U_DIV|cnt~4_combout\ : std_logic;
SIGNAL \U_DIV|Add0~41\ : std_logic;
SIGNAL \U_DIV|Add0~42_combout\ : std_logic;
SIGNAL \U_DIV|cnt~3_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~1_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~2_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~3_combout\ : std_logic;
SIGNAL \U_DIV|Add0~43\ : std_logic;
SIGNAL \U_DIV|Add0~44_combout\ : std_logic;
SIGNAL \U_DIV|cnt~2_combout\ : std_logic;
SIGNAL \U_DIV|Add0~45\ : std_logic;
SIGNAL \U_DIV|Add0~46_combout\ : std_logic;
SIGNAL \U_DIV|cnt~1_combout\ : std_logic;
SIGNAL \U_DIV|Add0~47\ : std_logic;
SIGNAL \U_DIV|Add0~48_combout\ : std_logic;
SIGNAL \U_DIV|Add0~49\ : std_logic;
SIGNAL \U_DIV|Add0~50_combout\ : std_logic;
SIGNAL \U_DIV|cnt~0_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~0_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~4_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~6_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~7_combout\ : std_logic;
SIGNAL \U_DIV|Equal0~8_combout\ : std_logic;
SIGNAL \U_DIV|out1~feeder_combout\ : std_logic;
SIGNAL \U_DIV|out1~q\ : std_logic;
SIGNAL \U_FSM|tick_prev~q\ : std_logic;
SIGNAL \U_FSM|segundos_alarma[1]~0_combout\ : std_logic;
SIGNAL \U_FSM|segundos_alarma[1]~1_combout\ : std_logic;
SIGNAL \U_FSM|segundos_alarma[1]~2_combout\ : std_logic;
SIGNAL \U_FSM|Selector6~0_combout\ : std_logic;
SIGNAL \U_FSM|Add2~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector5~0_combout\ : std_logic;
SIGNAL \U_FSM|Add2~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector4~0_combout\ : std_logic;
SIGNAL \U_FSM|LessThan2~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector9~2_combout\ : std_logic;
SIGNAL \U_FSM|Selector9~3_combout\ : std_logic;
SIGNAL \U_FSM|Selector9~4_combout\ : std_logic;
SIGNAL \U_FSM|Selector12~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector10~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector12~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector10~1_combout\ : std_logic;
SIGNAL \U_FSM|state.ERR~q\ : std_logic;
SIGNAL \U_FSM|segundos_open[1]~0_combout\ : std_logic;
SIGNAL \U_FSM|segundos_open[1]~1_combout\ : std_logic;
SIGNAL \U_FSM|segundos_open[1]~2_combout\ : std_logic;
SIGNAL \U_FSM|Selector2~0_combout\ : std_logic;
SIGNAL \U_FSM|Add1~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector1~0_combout\ : std_logic;
SIGNAL \U_FSM|Add1~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector0~0_combout\ : std_logic;
SIGNAL \U_FSM|LessThan1~0_combout\ : std_logic;
SIGNAL \U_FSM|process_0~2_combout\ : std_logic;
SIGNAL \U_FSM|Selector9~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector11~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector11~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector11~2_combout\ : std_logic;
SIGNAL \U_FSM|state.D_OPEN~q\ : std_logic;
SIGNAL \HEX1~6_combout\ : std_logic;
SIGNAL \U_SHIFT|LessThan0~0_combout\ : std_logic;
SIGNAL \U_SHIFT|contador~0_combout\ : std_logic;
SIGNAL \U_SHIFT|contador~1_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data[3]~1_combout\ : std_logic;
SIGNAL \U_FSM|process_0~0_combout\ : std_logic;
SIGNAL \U_FSM|process_0~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector9~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector9~8_combout\ : std_logic;
SIGNAL \U_FSM|state.IDLE~q\ : std_logic;
SIGNAL \U_FSM|Selector8~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector9~7_combout\ : std_logic;
SIGNAL \U_FSM|Selector13~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector13~1_combout\ : std_logic;
SIGNAL \U_FSM|state.CONFIG~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado.EDIT_HORARIO~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector22~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux5~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector42~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector42~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|digitos~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp[15]~21_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp[15]~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp[15]~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp[15]~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|digitos~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector42~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector42~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector22~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector22~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector22~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado.EDIT_CLAVE~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector21~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector24~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector24~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado.ACTUALIZAR~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector12~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector25~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado.MOSTRAR~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuario_sel[1]~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado~10_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado~12_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado.ID_USER~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector21~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux0~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector21~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector21~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector21~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector21~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|estado.ID_MODI~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector23~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[0]~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuario_sel[1]~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuario_sel[1]~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuario_sel[0]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[1]~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[3]~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[0]~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[3]~4_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~8_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~3_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][15]~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][15]~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][6]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~12_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][7]~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][7]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][7]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~3_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~2_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~6_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~0_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~10_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][5]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][4]~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][4]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][3]~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][3]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][0]~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~16_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][11]~10_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][11]~q\ : std_logic;
SIGNAL \U_SHIFT|reg_data~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~15_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][10]~q\ : std_logic;
SIGNAL \U_SHIFT|reg_data~12_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~6_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~9_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~10_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~14_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][9]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~13_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][8]~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][8]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][8]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~5_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~13_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~17_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][12]~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][12]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~18_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][13]~q\ : std_logic;
SIGNAL \U_SHIFT|reg_data~14_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~7_combout\ : std_logic;
SIGNAL \U_SHIFT|reg_data~15_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~20_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][15]~12_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][15]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|clave_temp~19_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[3][14]~q\ : std_logic;
SIGNAL \U_SHIFT|reg_data~16_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~10_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[2]~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[2]~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][15]~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][10]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][11]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~28_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][12]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][12]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][13]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~29_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][15]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][14]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~30_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][9]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][8]~29_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][8]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~27_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~31_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][6]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][7]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~25_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][2]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][3]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~23_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][4]~27_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][4]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][5]~28_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][5]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~24_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][1]~26_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[2][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~22_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~26_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~32_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector19~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][1]~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][3]~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux14~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][1]~19_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][0]~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][1]~15_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][0]~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux14~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector17~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector19~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector18~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector17~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux4~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux4~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector18~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector18~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector18~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector18~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][1]~10_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][0]~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][3]~14_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][3]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][3]~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][3]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux2~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux2~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][3]~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][3]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector16~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector16~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector16~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux12~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux12~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector16~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][3]~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][3]~q\ : std_logic;
SIGNAL \U_DIV|out1~clkctrl_outclk\ : std_logic;
SIGNAL \UP_DOWN~input_o\ : std_logic;
SIGNAL \U_CONTADOR|Add1~0_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~0_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int~6_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int~7_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add1~1\ : std_logic;
SIGNAL \U_CONTADOR|Add1~2_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~1\ : std_logic;
SIGNAL \U_CONTADOR|Add0~2_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~19_combout\ : std_logic;
SIGNAL \U_CONTADOR|Equal1~0_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add1~3\ : std_logic;
SIGNAL \U_CONTADOR|Add1~5\ : std_logic;
SIGNAL \U_CONTADOR|Add1~7\ : std_logic;
SIGNAL \U_CONTADOR|Add1~9\ : std_logic;
SIGNAL \U_CONTADOR|Add1~10_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~9\ : std_logic;
SIGNAL \U_CONTADOR|Add0~10_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int~2_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~11\ : std_logic;
SIGNAL \U_CONTADOR|Add0~13\ : std_logic;
SIGNAL \U_CONTADOR|Add0~14_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add1~11\ : std_logic;
SIGNAL \U_CONTADOR|Add1~13\ : std_logic;
SIGNAL \U_CONTADOR|Add1~14_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int~3_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int[1]~0_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int[1]~1_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add1~4_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~3\ : std_logic;
SIGNAL \U_CONTADOR|Add0~4_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int~5_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~5\ : std_logic;
SIGNAL \U_CONTADOR|Add0~6_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add1~6_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~18_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~7\ : std_logic;
SIGNAL \U_CONTADOR|Add0~8_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add1~8_combout\ : std_logic;
SIGNAL \U_CONTADOR|cnt_int~4_combout\ : std_logic;
SIGNAL \U_CONTADOR|Equal1~1_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~16_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~12_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add1~12_combout\ : std_logic;
SIGNAL \U_CONTADOR|Add0~17_combout\ : std_logic;
SIGNAL \U_CONTADOR|horario_id[1]~5_combout\ : std_logic;
SIGNAL \U_CONTADOR|horario_id[1]~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux52~0_combout\ : std_logic;
SIGNAL \U_CONTADOR|horario_id[0]~1_combout\ : std_logic;
SIGNAL \U_CONTADOR|horario_id[0]~0_combout\ : std_logic;
SIGNAL \U_CONTADOR|horario_id[0]~3_combout\ : std_logic;
SIGNAL \U_CONTADOR|horario_id[0]~2_combout\ : std_logic;
SIGNAL \U_CONTADOR|horario_id[0]~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][2]~13_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][2]~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux13~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][2]~17_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux13~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux3~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux3~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector17~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector17~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector17~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector17~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][2]~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][0]~18_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[3][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][0]~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[0][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][0]~16_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[2][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux15~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux15~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector19~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux5~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux5~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector19~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector19~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector19~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][0]~12_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_horas[1][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux52~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[1]~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[1]~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][15]~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][9]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][8]~23_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][8]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~16_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][11]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][10]~24_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][10]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~17_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][15]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][15]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][14]~25_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][14]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~19_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][12]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][13]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~18_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~20_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][1]~19_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][0]~18_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][4]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][5]~21_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][5]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~13_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][7]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][6]~22_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][6]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~14_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][3]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][3]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][2]~20_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[1][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~12_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~15_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~21_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux53~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux48~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|usuarios_on[0]~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][15]~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][7]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][6]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][0]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][1]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][4]~14_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][4]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][5]~15_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][5]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][3]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][3]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][2]~13_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][2]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][15]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][14]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~8_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][11]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][10]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][8]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][9]~16_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][9]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][13]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][12]~17_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ram_claves[0][12]~q\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~9_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux51~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux51~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|ok~10_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux53~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux53~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux53~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux53~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux53~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~4_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~5_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~6_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux54~7_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|acceso_ok~12_combout\ : std_logic;
SIGNAL \U_FSM|Selector16~0_combout\ : std_logic;
SIGNAL \U_FSM|intentos[0]~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector15~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector12~2_combout\ : std_logic;
SIGNAL \U_FSM|Selector12~3_combout\ : std_logic;
SIGNAL \U_FSM|Selector12~4_combout\ : std_logic;
SIGNAL \U_FSM|state.ALM~q\ : std_logic;
SIGNAL \U_FSM|intentos[0]~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector14~0_combout\ : std_logic;
SIGNAL \U_FSM|Selector14~1_combout\ : std_logic;
SIGNAL \U_FSM|Selector14~3_combout\ : std_logic;
SIGNAL \U_FSM|clear_clave~q\ : std_logic;
SIGNAL \U_SHIFT|reg_data~4_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux6~0_combout\ : std_logic;
SIGNAL \process_0~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|mostrar_editor~q\ : std_logic;
SIGNAL \process_0~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector13~2_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector13~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector12~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[3]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[3]~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector14~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector14~1_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Mux32~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector15~3_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector15~2_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux6~0_combout\ : std_logic;
SIGNAL \HEX0~8_combout\ : std_logic;
SIGNAL \HEX2~10_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux5~0_combout\ : std_logic;
SIGNAL \HEX0~9_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux5~0_combout\ : std_logic;
SIGNAL \HEX0~15_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux4~0_combout\ : std_logic;
SIGNAL \HEX0~10_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux4~0_combout\ : std_logic;
SIGNAL \HEX0~16_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux3~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux3~0_combout\ : std_logic;
SIGNAL \HEX0~11_combout\ : std_logic;
SIGNAL \HEX0~17_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux2~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux2~0_combout\ : std_logic;
SIGNAL \HEX0~12_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux1~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux1~0_combout\ : std_logic;
SIGNAL \HEX0~13_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux0~0_combout\ : std_logic;
SIGNAL \HEX0~14_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux0~0_combout\ : std_logic;
SIGNAL \HEX0~18_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector10~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector9~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[4]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[7]~feeder_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux13~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux13~0_combout\ : std_logic;
SIGNAL \HEX1~7_combout\ : std_logic;
SIGNAL \HEX1~14_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux12~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux12~0_combout\ : std_logic;
SIGNAL \HEX1~8_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux11~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux11~0_combout\ : std_logic;
SIGNAL \HEX1~9_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux10~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux10~0_combout\ : std_logic;
SIGNAL \HEX1~10_combout\ : std_logic;
SIGNAL \HEX1~15_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux9~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux9~0_combout\ : std_logic;
SIGNAL \HEX1~11_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux8~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux8~0_combout\ : std_logic;
SIGNAL \HEX1~12_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux7~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux7~0_combout\ : std_logic;
SIGNAL \HEX1~13_combout\ : std_logic;
SIGNAL \HEX1~16_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux20~0_combout\ : std_logic;
SIGNAL \HEX2~11_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[8]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector5~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[11]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector6~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux20~0_combout\ : std_logic;
SIGNAL \HEX2~18_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux19~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux19~0_combout\ : std_logic;
SIGNAL \HEX2~12_combout\ : std_logic;
SIGNAL \HEX2~19_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux18~0_combout\ : std_logic;
SIGNAL \HEX2~13_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux18~0_combout\ : std_logic;
SIGNAL \HEX2~20_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux17~0_combout\ : std_logic;
SIGNAL \HEX2~14_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux17~0_combout\ : std_logic;
SIGNAL \HEX2~21_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux16~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux16~0_combout\ : std_logic;
SIGNAL \HEX2~15_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux15~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux15~0_combout\ : std_logic;
SIGNAL \HEX2~16_combout\ : std_logic;
SIGNAL \HEX2~22_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux14~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux14~0_combout\ : std_logic;
SIGNAL \HEX2~17_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux27~0_combout\ : std_logic;
SIGNAL \HEX3~12_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector2~0_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[15]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|display_data[12]~feeder_combout\ : std_logic;
SIGNAL \U_FSM_CONFIG|Selector1~0_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux27~0_combout\ : std_logic;
SIGNAL \HEX3~19_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux26~0_combout\ : std_logic;
SIGNAL \HEX3~13_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux26~0_combout\ : std_logic;
SIGNAL \HEX3~20_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux25~0_combout\ : std_logic;
SIGNAL \HEX3~14_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux25~0_combout\ : std_logic;
SIGNAL \HEX3~21_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux24~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux24~0_combout\ : std_logic;
SIGNAL \HEX3~15_combout\ : std_logic;
SIGNAL \HEX3~22_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux23~0_combout\ : std_logic;
SIGNAL \HEX3~16_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux23~0_combout\ : std_logic;
SIGNAL \HEX3~23_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux22~0_combout\ : std_logic;
SIGNAL \HEX3~17_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux22~0_combout\ : std_logic;
SIGNAL \HEX3~24_combout\ : std_logic;
SIGNAL \U_CONFIG_DISP|Mux21~0_combout\ : std_logic;
SIGNAL \U_PASS_DISP|Mux21~0_combout\ : std_logic;
SIGNAL \HEX3~18_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~0_combout\ : std_logic;
SIGNAL \U_BUZZER|CONTADOR_NOTA~6_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~1\ : std_logic;
SIGNAL \U_BUZZER|Add0~2_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~3\ : std_logic;
SIGNAL \U_BUZZER|Add0~4_combout\ : std_logic;
SIGNAL \U_BUZZER|CONTADOR_NOTA~5_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~5\ : std_logic;
SIGNAL \U_BUZZER|Add0~6_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~7\ : std_logic;
SIGNAL \U_BUZZER|Add0~8_combout\ : std_logic;
SIGNAL \U_BUZZER|CONTADOR_NOTA~4_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~9\ : std_logic;
SIGNAL \U_BUZZER|Add0~10_combout\ : std_logic;
SIGNAL \U_BUZZER|CONTADOR_NOTA~3_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~11\ : std_logic;
SIGNAL \U_BUZZER|Add0~12_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~13\ : std_logic;
SIGNAL \U_BUZZER|Add0~14_combout\ : std_logic;
SIGNAL \U_BUZZER|Equal0~2_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~15\ : std_logic;
SIGNAL \U_BUZZER|Add0~16_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~17\ : std_logic;
SIGNAL \U_BUZZER|Add0~18_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~19\ : std_logic;
SIGNAL \U_BUZZER|Add0~20_combout\ : std_logic;
SIGNAL \U_BUZZER|CONTADOR_NOTA~2_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~21\ : std_logic;
SIGNAL \U_BUZZER|Add0~22_combout\ : std_logic;
SIGNAL \U_BUZZER|Equal0~1_combout\ : std_logic;
SIGNAL \U_BUZZER|Equal0~3_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~23\ : std_logic;
SIGNAL \U_BUZZER|Add0~24_combout\ : std_logic;
SIGNAL \U_BUZZER|CONTADOR_NOTA~1_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~25\ : std_logic;
SIGNAL \U_BUZZER|Add0~26_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~27\ : std_logic;
SIGNAL \U_BUZZER|Add0~28_combout\ : std_logic;
SIGNAL \U_BUZZER|Add0~29\ : std_logic;
SIGNAL \U_BUZZER|Add0~30_combout\ : std_logic;
SIGNAL \U_BUZZER|CONTADOR_NOTA~0_combout\ : std_logic;
SIGNAL \U_BUZZER|Equal0~0_combout\ : std_logic;
SIGNAL \U_BUZZER|Equal0~4_combout\ : std_logic;
SIGNAL \U_BUZZER|BEEP~0_combout\ : std_logic;
SIGNAL \U_BUZZER|BEEP~q\ : std_logic;
SIGNAL \U_SERVO|counter[0]~20_combout\ : std_logic;
SIGNAL \U_SERVO|counter[13]~47\ : std_logic;
SIGNAL \U_SERVO|counter[14]~48_combout\ : std_logic;
SIGNAL \U_SERVO|counter[14]~49\ : std_logic;
SIGNAL \U_SERVO|counter[15]~50_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan0~2_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan0~3_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan0~4_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan0~5_combout\ : std_logic;
SIGNAL \U_SERVO|counter[15]~51\ : std_logic;
SIGNAL \U_SERVO|counter[16]~52_combout\ : std_logic;
SIGNAL \U_SERVO|counter[16]~53\ : std_logic;
SIGNAL \U_SERVO|counter[17]~54_combout\ : std_logic;
SIGNAL \U_SERVO|counter[17]~55\ : std_logic;
SIGNAL \U_SERVO|counter[18]~56_combout\ : std_logic;
SIGNAL \U_SERVO|counter[18]~57\ : std_logic;
SIGNAL \U_SERVO|counter[19]~58_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan0~1_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan0~6_combout\ : std_logic;
SIGNAL \U_SERVO|counter[0]~21\ : std_logic;
SIGNAL \U_SERVO|counter[1]~22_combout\ : std_logic;
SIGNAL \U_SERVO|counter[1]~23\ : std_logic;
SIGNAL \U_SERVO|counter[2]~24_combout\ : std_logic;
SIGNAL \U_SERVO|counter[2]~25\ : std_logic;
SIGNAL \U_SERVO|counter[3]~26_combout\ : std_logic;
SIGNAL \U_SERVO|counter[3]~27\ : std_logic;
SIGNAL \U_SERVO|counter[4]~28_combout\ : std_logic;
SIGNAL \U_SERVO|counter[4]~29\ : std_logic;
SIGNAL \U_SERVO|counter[5]~30_combout\ : std_logic;
SIGNAL \U_SERVO|counter[5]~31\ : std_logic;
SIGNAL \U_SERVO|counter[6]~32_combout\ : std_logic;
SIGNAL \U_SERVO|counter[6]~33\ : std_logic;
SIGNAL \U_SERVO|counter[7]~34_combout\ : std_logic;
SIGNAL \U_SERVO|counter[7]~35\ : std_logic;
SIGNAL \U_SERVO|counter[8]~36_combout\ : std_logic;
SIGNAL \U_SERVO|counter[8]~37\ : std_logic;
SIGNAL \U_SERVO|counter[9]~38_combout\ : std_logic;
SIGNAL \U_SERVO|counter[9]~39\ : std_logic;
SIGNAL \U_SERVO|counter[10]~40_combout\ : std_logic;
SIGNAL \U_SERVO|counter[10]~41\ : std_logic;
SIGNAL \U_SERVO|counter[11]~42_combout\ : std_logic;
SIGNAL \U_SERVO|counter[11]~43\ : std_logic;
SIGNAL \U_SERVO|counter[12]~44_combout\ : std_logic;
SIGNAL \U_SERVO|counter[12]~45\ : std_logic;
SIGNAL \U_SERVO|counter[13]~46_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan0~0_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan1~2_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan1~3_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan1~4_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan1~5_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan1~1_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan1~0_combout\ : std_logic;
SIGNAL \U_SERVO|LessThan1~6_combout\ : std_logic;
SIGNAL \U_SERVO|servo_pwm~q\ : std_logic;
SIGNAL \U_DIV|led_int~0_combout\ : std_logic;
SIGNAL \U_DIV|led_int~q\ : std_logic;
SIGNAL \LED_ALARMA~0_combout\ : std_logic;
SIGNAL \U_DIV|cnt\ : std_logic_vector(25 DOWNTO 0);
SIGNAL \U_CONTADOR|cnt_int\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \U_TECLADO|scan_div\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_TECLADO|release_count\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \U_TECLADO|key_latched\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U_TECLADO|col_idx\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_SHIFT|reg_data\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_SHIFT|contador\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \U_FSM_CONFIG|hora_temp\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U_FSM|segundos_alarma\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U_SERVO|counter\ : std_logic_vector(19 DOWNTO 0);
SIGNAL \U_FSM_CONFIG|clave_temp\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_FSM_CONFIG|display_data\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_BUZZER|CONTADOR_NOTA\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_FSM_CONFIG|digitos\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \U_FSM_CONFIG|usuario_sel\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_FSM_CONFIG|usuarios_on\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U_FSM|intentos\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_FSM|segundos_open\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \U_SERVO|pulse_width\ : std_logic_vector(16 DOWNTO 0);
SIGNAL \ALT_INV_Reset~input_o\ : std_logic;
SIGNAL \U_TECLADO|ALT_INV_Equal1~2_combout\ : std_logic;
SIGNAL \U_FSM|ALT_INV_clear_clave~q\ : std_logic;
SIGNAL \U_FSM|ALT_INV_state.CONFIG~q\ : std_logic;
SIGNAL \U_TECLADO|ALT_INV_Mux7~0_combout\ : std_logic;

BEGIN

ww_CLOCK_50 <= CLOCK_50;
ww_Reset <= Reset;
ww_UP_DOWN <= UP_DOWN;
ww_sensor_puerta <= sensor_puerta;
ww_Fila <= Fila;
Columna <= ww_Columna;
HEX0 <= ww_HEX0;
HEX1 <= ww_HEX1;
HEX2 <= ww_HEX2;
HEX3 <= ww_HEX3;
BEEP <= ww_BEEP;
servo_pwm <= ww_servo_pwm;
LED_OPEN <= ww_LED_OPEN;
LED_ALARMA <= ww_LED_ALARMA;
LED_CONFIG <= ww_LED_CONFIG;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\U_DIV|out1~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \U_DIV|out1~q\);

\CLOCK_50~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \CLOCK_50~input_o\);
\ALT_INV_Reset~input_o\ <= NOT \Reset~input_o\;
\U_TECLADO|ALT_INV_Equal1~2_combout\ <= NOT \U_TECLADO|Equal1~2_combout\;
\U_FSM|ALT_INV_clear_clave~q\ <= NOT \U_FSM|clear_clave~q\;
\U_FSM|ALT_INV_state.CONFIG~q\ <= NOT \U_FSM|state.CONFIG~q\;
\U_TECLADO|ALT_INV_Mux7~0_combout\ <= NOT \U_TECLADO|Mux7~0_combout\;

-- Location: IOOBUF_X19_Y0_N2
\Columna[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_TECLADO|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \Columna[0]~output_o\);

-- Location: IOOBUF_X16_Y0_N30
\Columna[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_TECLADO|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \Columna[1]~output_o\);

-- Location: IOOBUF_X9_Y0_N30
\Columna[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_TECLADO|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \Columna[2]~output_o\);

-- Location: IOOBUF_X7_Y0_N2
\Columna[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_TECLADO|ALT_INV_Mux7~0_combout\,
	devoe => ww_devoe,
	o => \Columna[3]~output_o\);

-- Location: IOOBUF_X21_Y29_N23
\HEX0[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX0~8_combout\,
	devoe => ww_devoe,
	o => \HEX0[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N30
\HEX0[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX0~15_combout\,
	devoe => ww_devoe,
	o => \HEX0[1]~output_o\);

-- Location: IOOBUF_X26_Y29_N2
\HEX0[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX0~16_combout\,
	devoe => ww_devoe,
	o => \HEX0[2]~output_o\);

-- Location: IOOBUF_X28_Y29_N30
\HEX0[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX0~17_combout\,
	devoe => ww_devoe,
	o => \HEX0[3]~output_o\);

-- Location: IOOBUF_X26_Y29_N9
\HEX0[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX0~12_combout\,
	devoe => ww_devoe,
	o => \HEX0[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N23
\HEX0[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX0~13_combout\,
	devoe => ww_devoe,
	o => \HEX0[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N16
\HEX0[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX0~18_combout\,
	devoe => ww_devoe,
	o => \HEX0[6]~output_o\);

-- Location: IOOBUF_X21_Y29_N2
\HEX1[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX1~14_combout\,
	devoe => ww_devoe,
	o => \HEX1[0]~output_o\);

-- Location: IOOBUF_X21_Y29_N9
\HEX1[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX1~8_combout\,
	devoe => ww_devoe,
	o => \HEX1[1]~output_o\);

-- Location: IOOBUF_X23_Y29_N2
\HEX1[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX1~9_combout\,
	devoe => ww_devoe,
	o => \HEX1[2]~output_o\);

-- Location: IOOBUF_X23_Y29_N23
\HEX1[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX1~15_combout\,
	devoe => ww_devoe,
	o => \HEX1[3]~output_o\);

-- Location: IOOBUF_X23_Y29_N30
\HEX1[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX1~11_combout\,
	devoe => ww_devoe,
	o => \HEX1[4]~output_o\);

-- Location: IOOBUF_X28_Y29_N16
\HEX1[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX1~12_combout\,
	devoe => ww_devoe,
	o => \HEX1[5]~output_o\);

-- Location: IOOBUF_X26_Y29_N23
\HEX1[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX1~16_combout\,
	devoe => ww_devoe,
	o => \HEX1[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N30
\HEX2[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX2~18_combout\,
	devoe => ww_devoe,
	o => \HEX2[0]~output_o\);

-- Location: IOOBUF_X30_Y29_N30
\HEX2[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX2~19_combout\,
	devoe => ww_devoe,
	o => \HEX2[1]~output_o\);

-- Location: IOOBUF_X28_Y29_N2
\HEX2[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX2~20_combout\,
	devoe => ww_devoe,
	o => \HEX2[2]~output_o\);

-- Location: IOOBUF_X30_Y29_N2
\HEX2[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX2~21_combout\,
	devoe => ww_devoe,
	o => \HEX2[3]~output_o\);

-- Location: IOOBUF_X30_Y29_N16
\HEX2[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX2~15_combout\,
	devoe => ww_devoe,
	o => \HEX2[4]~output_o\);

-- Location: IOOBUF_X30_Y29_N23
\HEX2[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX2~22_combout\,
	devoe => ww_devoe,
	o => \HEX2[5]~output_o\);

-- Location: IOOBUF_X37_Y29_N2
\HEX2[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX2~17_combout\,
	devoe => ww_devoe,
	o => \HEX2[6]~output_o\);

-- Location: IOOBUF_X32_Y29_N23
\HEX3[0]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX3~19_combout\,
	devoe => ww_devoe,
	o => \HEX3[0]~output_o\);

-- Location: IOOBUF_X39_Y29_N16
\HEX3[1]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX3~20_combout\,
	devoe => ww_devoe,
	o => \HEX3[1]~output_o\);

-- Location: IOOBUF_X32_Y29_N9
\HEX3[2]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX3~21_combout\,
	devoe => ww_devoe,
	o => \HEX3[2]~output_o\);

-- Location: IOOBUF_X32_Y29_N2
\HEX3[3]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX3~22_combout\,
	devoe => ww_devoe,
	o => \HEX3[3]~output_o\);

-- Location: IOOBUF_X37_Y29_N23
\HEX3[4]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX3~23_combout\,
	devoe => ww_devoe,
	o => \HEX3[4]~output_o\);

-- Location: IOOBUF_X37_Y29_N30
\HEX3[5]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX3~24_combout\,
	devoe => ww_devoe,
	o => \HEX3[5]~output_o\);

-- Location: IOOBUF_X39_Y29_N30
\HEX3[6]~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \HEX3~18_combout\,
	devoe => ww_devoe,
	o => \HEX3[6]~output_o\);

-- Location: IOOBUF_X23_Y0_N16
\BEEP~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_BUZZER|BEEP~q\,
	devoe => ww_devoe,
	o => \BEEP~output_o\);

-- Location: IOOBUF_X28_Y0_N9
\servo_pwm~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_SERVO|servo_pwm~q\,
	devoe => ww_devoe,
	o => \servo_pwm~output_o\);

-- Location: IOOBUF_X0_Y24_N16
\LED_OPEN~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_FSM|state.D_OPEN~q\,
	devoe => ww_devoe,
	o => \LED_OPEN~output_o\);

-- Location: IOOBUF_X0_Y27_N16
\LED_ALARMA~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \LED_ALARMA~0_combout\,
	devoe => ww_devoe,
	o => \LED_ALARMA~output_o\);

-- Location: IOOBUF_X0_Y26_N16
\LED_CONFIG~output\ : cycloneiii_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_FSM|state.CONFIG~q\,
	devoe => ww_devoe,
	o => \LED_CONFIG~output_o\);

-- Location: IOIBUF_X41_Y15_N1
\CLOCK_50~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLOCK_50,
	o => \CLOCK_50~input_o\);

-- Location: CLKCTRL_G9
\CLOCK_50~inputclkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \CLOCK_50~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \CLOCK_50~inputclkctrl_outclk\);

-- Location: LCCOMB_X22_Y18_N30
\U_TECLADO|col_idx[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|col_idx[0]~0_combout\ = !\U_TECLADO|col_idx\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|col_idx\(0),
	combout => \U_TECLADO|col_idx[0]~0_combout\);

-- Location: IOIBUF_X0_Y25_N1
\Reset~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Reset,
	o => \Reset~input_o\);

-- Location: LCCOMB_X11_Y21_N0
\U_TECLADO|Add2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~0_combout\ = \U_TECLADO|scan_div\(0) $ (VCC)
-- \U_TECLADO|Add2~1\ = CARRY(\U_TECLADO|scan_div\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(0),
	datad => VCC,
	combout => \U_TECLADO|Add2~0_combout\,
	cout => \U_TECLADO|Add2~1\);

-- Location: LCCOMB_X12_Y21_N18
\U_TECLADO|scan_div~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|scan_div~6_combout\ = (!\U_TECLADO|Equal0~4_combout\ & \U_TECLADO|Add2~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|Equal0~4_combout\,
	datac => \U_TECLADO|Add2~0_combout\,
	combout => \U_TECLADO|scan_div~6_combout\);

-- Location: FF_X12_Y21_N19
\U_TECLADO|scan_div[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|scan_div~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(0));

-- Location: LCCOMB_X11_Y21_N2
\U_TECLADO|Add2~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~2_combout\ = (\U_TECLADO|scan_div\(1) & (!\U_TECLADO|Add2~1\)) # (!\U_TECLADO|scan_div\(1) & ((\U_TECLADO|Add2~1\) # (GND)))
-- \U_TECLADO|Add2~3\ = CARRY((!\U_TECLADO|Add2~1\) # (!\U_TECLADO|scan_div\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(1),
	datad => VCC,
	cin => \U_TECLADO|Add2~1\,
	combout => \U_TECLADO|Add2~2_combout\,
	cout => \U_TECLADO|Add2~3\);

-- Location: FF_X11_Y21_N3
\U_TECLADO|scan_div[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(1));

-- Location: LCCOMB_X11_Y21_N4
\U_TECLADO|Add2~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~4_combout\ = (\U_TECLADO|scan_div\(2) & (\U_TECLADO|Add2~3\ $ (GND))) # (!\U_TECLADO|scan_div\(2) & (!\U_TECLADO|Add2~3\ & VCC))
-- \U_TECLADO|Add2~5\ = CARRY((\U_TECLADO|scan_div\(2) & !\U_TECLADO|Add2~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(2),
	datad => VCC,
	cin => \U_TECLADO|Add2~3\,
	combout => \U_TECLADO|Add2~4_combout\,
	cout => \U_TECLADO|Add2~5\);

-- Location: FF_X11_Y21_N5
\U_TECLADO|scan_div[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(2));

-- Location: LCCOMB_X11_Y21_N6
\U_TECLADO|Add2~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~6_combout\ = (\U_TECLADO|scan_div\(3) & (!\U_TECLADO|Add2~5\)) # (!\U_TECLADO|scan_div\(3) & ((\U_TECLADO|Add2~5\) # (GND)))
-- \U_TECLADO|Add2~7\ = CARRY((!\U_TECLADO|Add2~5\) # (!\U_TECLADO|scan_div\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(3),
	datad => VCC,
	cin => \U_TECLADO|Add2~5\,
	combout => \U_TECLADO|Add2~6_combout\,
	cout => \U_TECLADO|Add2~7\);

-- Location: FF_X11_Y21_N7
\U_TECLADO|scan_div[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(3));

-- Location: LCCOMB_X11_Y21_N8
\U_TECLADO|Add2~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~8_combout\ = (\U_TECLADO|scan_div\(4) & (\U_TECLADO|Add2~7\ $ (GND))) # (!\U_TECLADO|scan_div\(4) & (!\U_TECLADO|Add2~7\ & VCC))
-- \U_TECLADO|Add2~9\ = CARRY((\U_TECLADO|scan_div\(4) & !\U_TECLADO|Add2~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(4),
	datad => VCC,
	cin => \U_TECLADO|Add2~7\,
	combout => \U_TECLADO|Add2~8_combout\,
	cout => \U_TECLADO|Add2~9\);

-- Location: LCCOMB_X12_Y21_N10
\U_TECLADO|scan_div~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|scan_div~5_combout\ = (!\U_TECLADO|Equal0~4_combout\ & \U_TECLADO|Add2~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|Equal0~4_combout\,
	datad => \U_TECLADO|Add2~8_combout\,
	combout => \U_TECLADO|scan_div~5_combout\);

-- Location: FF_X12_Y21_N11
\U_TECLADO|scan_div[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|scan_div~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(4));

-- Location: LCCOMB_X11_Y21_N10
\U_TECLADO|Add2~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~10_combout\ = (\U_TECLADO|scan_div\(5) & (!\U_TECLADO|Add2~9\)) # (!\U_TECLADO|scan_div\(5) & ((\U_TECLADO|Add2~9\) # (GND)))
-- \U_TECLADO|Add2~11\ = CARRY((!\U_TECLADO|Add2~9\) # (!\U_TECLADO|scan_div\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(5),
	datad => VCC,
	cin => \U_TECLADO|Add2~9\,
	combout => \U_TECLADO|Add2~10_combout\,
	cout => \U_TECLADO|Add2~11\);

-- Location: FF_X11_Y21_N11
\U_TECLADO|scan_div[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~10_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(5));

-- Location: LCCOMB_X11_Y21_N12
\U_TECLADO|Add2~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~12_combout\ = (\U_TECLADO|scan_div\(6) & (\U_TECLADO|Add2~11\ $ (GND))) # (!\U_TECLADO|scan_div\(6) & (!\U_TECLADO|Add2~11\ & VCC))
-- \U_TECLADO|Add2~13\ = CARRY((\U_TECLADO|scan_div\(6) & !\U_TECLADO|Add2~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(6),
	datad => VCC,
	cin => \U_TECLADO|Add2~11\,
	combout => \U_TECLADO|Add2~12_combout\,
	cout => \U_TECLADO|Add2~13\);

-- Location: LCCOMB_X12_Y21_N4
\U_TECLADO|scan_div~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|scan_div~4_combout\ = (!\U_TECLADO|Equal0~4_combout\ & \U_TECLADO|Add2~12_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|Equal0~4_combout\,
	datad => \U_TECLADO|Add2~12_combout\,
	combout => \U_TECLADO|scan_div~4_combout\);

-- Location: FF_X12_Y21_N5
\U_TECLADO|scan_div[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|scan_div~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(6));

-- Location: LCCOMB_X11_Y21_N14
\U_TECLADO|Add2~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~14_combout\ = (\U_TECLADO|scan_div\(7) & (!\U_TECLADO|Add2~13\)) # (!\U_TECLADO|scan_div\(7) & ((\U_TECLADO|Add2~13\) # (GND)))
-- \U_TECLADO|Add2~15\ = CARRY((!\U_TECLADO|Add2~13\) # (!\U_TECLADO|scan_div\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(7),
	datad => VCC,
	cin => \U_TECLADO|Add2~13\,
	combout => \U_TECLADO|Add2~14_combout\,
	cout => \U_TECLADO|Add2~15\);

-- Location: FF_X11_Y21_N15
\U_TECLADO|scan_div[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~14_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(7));

-- Location: LCCOMB_X11_Y21_N16
\U_TECLADO|Add2~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~16_combout\ = (\U_TECLADO|scan_div\(8) & (\U_TECLADO|Add2~15\ $ (GND))) # (!\U_TECLADO|scan_div\(8) & (!\U_TECLADO|Add2~15\ & VCC))
-- \U_TECLADO|Add2~17\ = CARRY((\U_TECLADO|scan_div\(8) & !\U_TECLADO|Add2~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(8),
	datad => VCC,
	cin => \U_TECLADO|Add2~15\,
	combout => \U_TECLADO|Add2~16_combout\,
	cout => \U_TECLADO|Add2~17\);

-- Location: LCCOMB_X12_Y21_N8
\U_TECLADO|scan_div~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|scan_div~3_combout\ = (!\U_TECLADO|Equal0~4_combout\ & \U_TECLADO|Add2~16_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|Equal0~4_combout\,
	datac => \U_TECLADO|Add2~16_combout\,
	combout => \U_TECLADO|scan_div~3_combout\);

-- Location: FF_X12_Y21_N9
\U_TECLADO|scan_div[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|scan_div~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(8));

-- Location: LCCOMB_X11_Y21_N18
\U_TECLADO|Add2~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~18_combout\ = (\U_TECLADO|scan_div\(9) & (!\U_TECLADO|Add2~17\)) # (!\U_TECLADO|scan_div\(9) & ((\U_TECLADO|Add2~17\) # (GND)))
-- \U_TECLADO|Add2~19\ = CARRY((!\U_TECLADO|Add2~17\) # (!\U_TECLADO|scan_div\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(9),
	datad => VCC,
	cin => \U_TECLADO|Add2~17\,
	combout => \U_TECLADO|Add2~18_combout\,
	cout => \U_TECLADO|Add2~19\);

-- Location: LCCOMB_X12_Y21_N6
\U_TECLADO|scan_div~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|scan_div~2_combout\ = (!\U_TECLADO|Equal0~4_combout\ & \U_TECLADO|Add2~18_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|Equal0~4_combout\,
	datad => \U_TECLADO|Add2~18_combout\,
	combout => \U_TECLADO|scan_div~2_combout\);

-- Location: FF_X12_Y21_N7
\U_TECLADO|scan_div[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|scan_div~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(9));

-- Location: LCCOMB_X11_Y21_N20
\U_TECLADO|Add2~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~20_combout\ = (\U_TECLADO|scan_div\(10) & (\U_TECLADO|Add2~19\ $ (GND))) # (!\U_TECLADO|scan_div\(10) & (!\U_TECLADO|Add2~19\ & VCC))
-- \U_TECLADO|Add2~21\ = CARRY((\U_TECLADO|scan_div\(10) & !\U_TECLADO|Add2~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(10),
	datad => VCC,
	cin => \U_TECLADO|Add2~19\,
	combout => \U_TECLADO|Add2~20_combout\,
	cout => \U_TECLADO|Add2~21\);

-- Location: FF_X11_Y21_N21
\U_TECLADO|scan_div[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~20_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(10));

-- Location: LCCOMB_X11_Y21_N22
\U_TECLADO|Add2~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~22_combout\ = (\U_TECLADO|scan_div\(11) & (!\U_TECLADO|Add2~21\)) # (!\U_TECLADO|scan_div\(11) & ((\U_TECLADO|Add2~21\) # (GND)))
-- \U_TECLADO|Add2~23\ = CARRY((!\U_TECLADO|Add2~21\) # (!\U_TECLADO|scan_div\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(11),
	datad => VCC,
	cin => \U_TECLADO|Add2~21\,
	combout => \U_TECLADO|Add2~22_combout\,
	cout => \U_TECLADO|Add2~23\);

-- Location: FF_X11_Y21_N23
\U_TECLADO|scan_div[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~22_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(11));

-- Location: LCCOMB_X11_Y21_N24
\U_TECLADO|Add2~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~24_combout\ = (\U_TECLADO|scan_div\(12) & (\U_TECLADO|Add2~23\ $ (GND))) # (!\U_TECLADO|scan_div\(12) & (!\U_TECLADO|Add2~23\ & VCC))
-- \U_TECLADO|Add2~25\ = CARRY((\U_TECLADO|scan_div\(12) & !\U_TECLADO|Add2~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|scan_div\(12),
	datad => VCC,
	cin => \U_TECLADO|Add2~23\,
	combout => \U_TECLADO|Add2~24_combout\,
	cout => \U_TECLADO|Add2~25\);

-- Location: FF_X11_Y21_N25
\U_TECLADO|scan_div[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~24_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(12));

-- Location: LCCOMB_X11_Y21_N26
\U_TECLADO|Add2~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~26_combout\ = (\U_TECLADO|scan_div\(13) & (!\U_TECLADO|Add2~25\)) # (!\U_TECLADO|scan_div\(13) & ((\U_TECLADO|Add2~25\) # (GND)))
-- \U_TECLADO|Add2~27\ = CARRY((!\U_TECLADO|Add2~25\) # (!\U_TECLADO|scan_div\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(13),
	datad => VCC,
	cin => \U_TECLADO|Add2~25\,
	combout => \U_TECLADO|Add2~26_combout\,
	cout => \U_TECLADO|Add2~27\);

-- Location: FF_X11_Y21_N27
\U_TECLADO|scan_div[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add2~26_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(13));

-- Location: LCCOMB_X11_Y21_N28
\U_TECLADO|Add2~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~28_combout\ = (\U_TECLADO|scan_div\(14) & (\U_TECLADO|Add2~27\ $ (GND))) # (!\U_TECLADO|scan_div\(14) & (!\U_TECLADO|Add2~27\ & VCC))
-- \U_TECLADO|Add2~29\ = CARRY((\U_TECLADO|scan_div\(14) & !\U_TECLADO|Add2~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(14),
	datad => VCC,
	cin => \U_TECLADO|Add2~27\,
	combout => \U_TECLADO|Add2~28_combout\,
	cout => \U_TECLADO|Add2~29\);

-- Location: LCCOMB_X12_Y21_N2
\U_TECLADO|scan_div~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|scan_div~1_combout\ = (!\U_TECLADO|Equal0~4_combout\ & \U_TECLADO|Add2~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|Equal0~4_combout\,
	datad => \U_TECLADO|Add2~28_combout\,
	combout => \U_TECLADO|scan_div~1_combout\);

-- Location: FF_X12_Y21_N3
\U_TECLADO|scan_div[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|scan_div~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(14));

-- Location: LCCOMB_X11_Y21_N30
\U_TECLADO|Add2~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add2~30_combout\ = \U_TECLADO|scan_div\(15) $ (\U_TECLADO|Add2~29\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(15),
	cin => \U_TECLADO|Add2~29\,
	combout => \U_TECLADO|Add2~30_combout\);

-- Location: LCCOMB_X12_Y21_N20
\U_TECLADO|scan_div~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|scan_div~0_combout\ = (!\U_TECLADO|Equal0~4_combout\ & \U_TECLADO|Add2~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|Equal0~4_combout\,
	datad => \U_TECLADO|Add2~30_combout\,
	combout => \U_TECLADO|scan_div~0_combout\);

-- Location: FF_X12_Y21_N21
\U_TECLADO|scan_div[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|scan_div~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|scan_div\(15));

-- Location: LCCOMB_X12_Y21_N12
\U_TECLADO|Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal0~0_combout\ = (!\U_TECLADO|scan_div\(13) & (\U_TECLADO|scan_div\(15) & (\U_TECLADO|scan_div\(14) & !\U_TECLADO|scan_div\(12))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(13),
	datab => \U_TECLADO|scan_div\(15),
	datac => \U_TECLADO|scan_div\(14),
	datad => \U_TECLADO|scan_div\(12),
	combout => \U_TECLADO|Equal0~0_combout\);

-- Location: LCCOMB_X12_Y21_N28
\U_TECLADO|Equal0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal0~3_combout\ = (!\U_TECLADO|scan_div\(1) & (!\U_TECLADO|scan_div\(3) & (!\U_TECLADO|scan_div\(2) & !\U_TECLADO|scan_div\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(1),
	datab => \U_TECLADO|scan_div\(3),
	datac => \U_TECLADO|scan_div\(2),
	datad => \U_TECLADO|scan_div\(0),
	combout => \U_TECLADO|Equal0~3_combout\);

-- Location: LCCOMB_X12_Y21_N26
\U_TECLADO|Equal0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal0~1_combout\ = (\U_TECLADO|scan_div\(9) & (!\U_TECLADO|scan_div\(11) & (\U_TECLADO|scan_div\(8) & !\U_TECLADO|scan_div\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(9),
	datab => \U_TECLADO|scan_div\(11),
	datac => \U_TECLADO|scan_div\(8),
	datad => \U_TECLADO|scan_div\(10),
	combout => \U_TECLADO|Equal0~1_combout\);

-- Location: LCCOMB_X12_Y21_N16
\U_TECLADO|Equal0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal0~2_combout\ = (!\U_TECLADO|scan_div\(7) & (\U_TECLADO|scan_div\(6) & (\U_TECLADO|scan_div\(4) & !\U_TECLADO|scan_div\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|scan_div\(7),
	datab => \U_TECLADO|scan_div\(6),
	datac => \U_TECLADO|scan_div\(4),
	datad => \U_TECLADO|scan_div\(5),
	combout => \U_TECLADO|Equal0~2_combout\);

-- Location: LCCOMB_X12_Y21_N22
\U_TECLADO|Equal0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal0~4_combout\ = (\U_TECLADO|Equal0~0_combout\ & (\U_TECLADO|Equal0~3_combout\ & (\U_TECLADO|Equal0~1_combout\ & \U_TECLADO|Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|Equal0~0_combout\,
	datab => \U_TECLADO|Equal0~3_combout\,
	datac => \U_TECLADO|Equal0~1_combout\,
	datad => \U_TECLADO|Equal0~2_combout\,
	combout => \U_TECLADO|Equal0~4_combout\);

-- Location: FF_X22_Y18_N31
\U_TECLADO|col_idx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|col_idx[0]~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_TECLADO|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|col_idx\(0));

-- Location: LCCOMB_X22_Y18_N8
\U_TECLADO|Add1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Add1~0_combout\ = \U_TECLADO|col_idx\(0) $ (\U_TECLADO|col_idx\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|col_idx\(0),
	datac => \U_TECLADO|col_idx\(1),
	combout => \U_TECLADO|Add1~0_combout\);

-- Location: FF_X22_Y18_N9
\U_TECLADO|col_idx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Add1~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_TECLADO|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|col_idx\(1));

-- Location: LCCOMB_X22_Y18_N4
\U_TECLADO|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux3~0_combout\ = (\U_TECLADO|col_idx\(1)) # (\U_TECLADO|col_idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|col_idx\(1),
	datac => \U_TECLADO|col_idx\(0),
	combout => \U_TECLADO|Mux3~0_combout\);

-- Location: LCCOMB_X22_Y18_N2
\U_TECLADO|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux2~0_combout\ = (\U_TECLADO|col_idx\(1)) # (!\U_TECLADO|col_idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|col_idx\(1),
	datac => \U_TECLADO|col_idx\(0),
	combout => \U_TECLADO|Mux2~0_combout\);

-- Location: LCCOMB_X22_Y18_N0
\U_TECLADO|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux1~0_combout\ = (\U_TECLADO|col_idx\(0)) # (!\U_TECLADO|col_idx\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|col_idx\(1),
	datac => \U_TECLADO|col_idx\(0),
	combout => \U_TECLADO|Mux1~0_combout\);

-- Location: LCCOMB_X22_Y18_N6
\U_TECLADO|Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux7~0_combout\ = (\U_TECLADO|col_idx\(1) & \U_TECLADO|col_idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|col_idx\(1),
	datac => \U_TECLADO|col_idx\(0),
	combout => \U_TECLADO|Mux7~0_combout\);

-- Location: IOIBUF_X28_Y0_N15
\Fila[0]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(0),
	o => \Fila[0]~input_o\);

-- Location: IOIBUF_X28_Y0_N22
\Fila[1]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(1),
	o => \Fila[1]~input_o\);

-- Location: LCCOMB_X26_Y18_N22
\U_TECLADO|Equal1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal1~0_combout\ = (\Fila[0]~input_o\ & \Fila[1]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[0]~input_o\,
	datad => \Fila[1]~input_o\,
	combout => \U_TECLADO|Equal1~0_combout\);

-- Location: IOIBUF_X26_Y0_N8
\Fila[2]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(2),
	o => \Fila[2]~input_o\);

-- Location: LCCOMB_X26_Y18_N24
\U_TECLADO|row_index~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|row_index~0_combout\ = (\Fila[0]~input_o\ & ((\Fila[2]~input_o\) # (!\Fila[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[0]~input_o\,
	datab => \Fila[2]~input_o\,
	datad => \Fila[1]~input_o\,
	combout => \U_TECLADO|row_index~0_combout\);

-- Location: LCCOMB_X26_Y18_N0
\U_TECLADO|Mux8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux8~0_combout\ = (\U_TECLADO|col_idx\(1) & ((\U_TECLADO|col_idx\(0) & (\U_TECLADO|Equal1~0_combout\)) # (!\U_TECLADO|col_idx\(0) & ((\U_TECLADO|row_index~0_combout\))))) # (!\U_TECLADO|col_idx\(1) & ((\U_TECLADO|Equal1~0_combout\ & 
-- (!\U_TECLADO|col_idx\(0))) # (!\U_TECLADO|Equal1~0_combout\ & ((\U_TECLADO|row_index~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011011110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|col_idx\(1),
	datab => \U_TECLADO|col_idx\(0),
	datac => \U_TECLADO|Equal1~0_combout\,
	datad => \U_TECLADO|row_index~0_combout\,
	combout => \U_TECLADO|Mux8~0_combout\);

-- Location: IOIBUF_X23_Y0_N8
\Fila[3]~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_Fila(3),
	o => \Fila[3]~input_o\);

-- Location: LCCOMB_X26_Y18_N16
\U_TECLADO|Equal1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal1~1_combout\ = (\Fila[3]~input_o\ & \Fila[2]~input_o\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \Fila[3]~input_o\,
	datad => \Fila[2]~input_o\,
	combout => \U_TECLADO|Equal1~1_combout\);

-- Location: LCCOMB_X22_Y18_N18
\U_TECLADO|release_count[0]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|release_count[0]~5_combout\ = \U_TECLADO|release_count\(0) $ (VCC)
-- \U_TECLADO|release_count[0]~6\ = CARRY(\U_TECLADO|release_count\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|release_count\(0),
	datad => VCC,
	combout => \U_TECLADO|release_count[0]~5_combout\,
	cout => \U_TECLADO|release_count[0]~6\);

-- Location: LCCOMB_X26_Y18_N12
\U_TECLADO|Equal1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Equal1~2_combout\ = (\Fila[0]~input_o\ & (\Fila[2]~input_o\ & (\Fila[3]~input_o\ & \Fila[1]~input_o\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Fila[0]~input_o\,
	datab => \Fila[2]~input_o\,
	datac => \Fila[3]~input_o\,
	datad => \Fila[1]~input_o\,
	combout => \U_TECLADO|Equal1~2_combout\);

-- Location: LCCOMB_X22_Y18_N10
\U_TECLADO|key_armed~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|key_armed~0_combout\ = (!\U_TECLADO|release_count\(0) & (!\U_TECLADO|release_count\(3) & (\U_TECLADO|release_count\(2) & !\U_TECLADO|release_count\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|release_count\(0),
	datab => \U_TECLADO|release_count\(3),
	datac => \U_TECLADO|release_count\(2),
	datad => \U_TECLADO|release_count\(1),
	combout => \U_TECLADO|key_armed~0_combout\);

-- Location: LCCOMB_X22_Y18_N16
\U_TECLADO|release_count[4]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|release_count[4]~15_combout\ = (\U_TECLADO|Equal0~4_combout\ & (((!\U_TECLADO|key_armed~0_combout\) # (!\U_TECLADO|release_count\(4))) # (!\U_TECLADO|Equal1~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|Equal1~2_combout\,
	datab => \U_TECLADO|Equal0~4_combout\,
	datac => \U_TECLADO|release_count\(4),
	datad => \U_TECLADO|key_armed~0_combout\,
	combout => \U_TECLADO|release_count[4]~15_combout\);

-- Location: FF_X22_Y18_N19
\U_TECLADO|release_count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|release_count[0]~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_TECLADO|ALT_INV_Equal1~2_combout\,
	ena => \U_TECLADO|release_count[4]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|release_count\(0));

-- Location: LCCOMB_X22_Y18_N20
\U_TECLADO|release_count[1]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|release_count[1]~7_combout\ = (\U_TECLADO|release_count\(1) & (!\U_TECLADO|release_count[0]~6\)) # (!\U_TECLADO|release_count\(1) & ((\U_TECLADO|release_count[0]~6\) # (GND)))
-- \U_TECLADO|release_count[1]~8\ = CARRY((!\U_TECLADO|release_count[0]~6\) # (!\U_TECLADO|release_count\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|release_count\(1),
	datad => VCC,
	cin => \U_TECLADO|release_count[0]~6\,
	combout => \U_TECLADO|release_count[1]~7_combout\,
	cout => \U_TECLADO|release_count[1]~8\);

-- Location: FF_X22_Y18_N21
\U_TECLADO|release_count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|release_count[1]~7_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_TECLADO|ALT_INV_Equal1~2_combout\,
	ena => \U_TECLADO|release_count[4]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|release_count\(1));

-- Location: LCCOMB_X22_Y18_N22
\U_TECLADO|release_count[2]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|release_count[2]~9_combout\ = (\U_TECLADO|release_count\(2) & (\U_TECLADO|release_count[1]~8\ $ (GND))) # (!\U_TECLADO|release_count\(2) & (!\U_TECLADO|release_count[1]~8\ & VCC))
-- \U_TECLADO|release_count[2]~10\ = CARRY((\U_TECLADO|release_count\(2) & !\U_TECLADO|release_count[1]~8\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|release_count\(2),
	datad => VCC,
	cin => \U_TECLADO|release_count[1]~8\,
	combout => \U_TECLADO|release_count[2]~9_combout\,
	cout => \U_TECLADO|release_count[2]~10\);

-- Location: FF_X22_Y18_N23
\U_TECLADO|release_count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|release_count[2]~9_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_TECLADO|ALT_INV_Equal1~2_combout\,
	ena => \U_TECLADO|release_count[4]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|release_count\(2));

-- Location: LCCOMB_X22_Y18_N24
\U_TECLADO|release_count[3]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|release_count[3]~11_combout\ = (\U_TECLADO|release_count\(3) & (!\U_TECLADO|release_count[2]~10\)) # (!\U_TECLADO|release_count\(3) & ((\U_TECLADO|release_count[2]~10\) # (GND)))
-- \U_TECLADO|release_count[3]~12\ = CARRY((!\U_TECLADO|release_count[2]~10\) # (!\U_TECLADO|release_count\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|release_count\(3),
	datad => VCC,
	cin => \U_TECLADO|release_count[2]~10\,
	combout => \U_TECLADO|release_count[3]~11_combout\,
	cout => \U_TECLADO|release_count[3]~12\);

-- Location: FF_X22_Y18_N25
\U_TECLADO|release_count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|release_count[3]~11_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_TECLADO|ALT_INV_Equal1~2_combout\,
	ena => \U_TECLADO|release_count[4]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|release_count\(3));

-- Location: LCCOMB_X22_Y18_N26
\U_TECLADO|release_count[4]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|release_count[4]~13_combout\ = \U_TECLADO|release_count\(4) $ (!\U_TECLADO|release_count[3]~12\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|release_count\(4),
	cin => \U_TECLADO|release_count[3]~12\,
	combout => \U_TECLADO|release_count[4]~13_combout\);

-- Location: FF_X22_Y18_N27
\U_TECLADO|release_count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|release_count[4]~13_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_TECLADO|ALT_INV_Equal1~2_combout\,
	ena => \U_TECLADO|release_count[4]~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|release_count\(4));

-- Location: LCCOMB_X22_Y18_N28
\U_TECLADO|key_armed~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|key_armed~1_combout\ = ((\U_TECLADO|key_armed~q\ & ((!\U_TECLADO|key_armed~0_combout\) # (!\U_TECLADO|release_count\(4))))) # (!\U_TECLADO|Equal1~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|release_count\(4),
	datab => \U_TECLADO|Equal1~2_combout\,
	datac => \U_TECLADO|key_armed~q\,
	datad => \U_TECLADO|key_armed~0_combout\,
	combout => \U_TECLADO|key_armed~1_combout\);

-- Location: FF_X22_Y18_N29
\U_TECLADO|key_armed\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|key_armed~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_TECLADO|Equal0~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|key_armed~q\);

-- Location: LCCOMB_X26_Y18_N14
\U_TECLADO|key_latched[3]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|key_latched[3]~0_combout\ = (!\U_TECLADO|key_armed~q\ & (\U_TECLADO|Equal0~4_combout\ & ((!\U_TECLADO|Equal1~1_combout\) # (!\U_TECLADO|Equal1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|Equal1~0_combout\,
	datab => \U_TECLADO|Equal1~1_combout\,
	datac => \U_TECLADO|key_armed~q\,
	datad => \U_TECLADO|Equal0~4_combout\,
	combout => \U_TECLADO|key_latched[3]~0_combout\);

-- Location: FF_X26_Y18_N1
\U_TECLADO|key_latched[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Mux8~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_TECLADO|key_latched[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|key_latched\(2));

-- Location: LCCOMB_X26_Y18_N26
\U_TECLADO|Mux9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux9~0_combout\ = (\U_TECLADO|Equal1~0_combout\ & (!\U_TECLADO|col_idx\(0) & ((\U_TECLADO|row_index~0_combout\) # (!\U_TECLADO|col_idx\(1))))) # (!\U_TECLADO|Equal1~0_combout\ & ((\U_TECLADO|col_idx\(1)) # ((\U_TECLADO|col_idx\(0) & 
-- !\U_TECLADO|row_index~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101000011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|col_idx\(1),
	datab => \U_TECLADO|col_idx\(0),
	datac => \U_TECLADO|Equal1~0_combout\,
	datad => \U_TECLADO|row_index~0_combout\,
	combout => \U_TECLADO|Mux9~0_combout\);

-- Location: FF_X26_Y18_N27
\U_TECLADO|key_latched[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Mux9~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_TECLADO|key_latched[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|key_latched\(1));

-- Location: FF_X24_Y22_N5
\U_TECLADO|tecla_valida\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_TECLADO|key_latched[3]~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|tecla_valida~q\);

-- Location: FF_X24_Y22_N15
\U_FSM_CONFIG|tecla_ant\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_TECLADO|tecla_valida~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|tecla_ant~q\);

-- Location: LCCOMB_X24_Y22_N20
\U_FSM_CONFIG|pulso_tecla~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|pulso_tecla~0_combout\ = (!\U_FSM_CONFIG|tecla_ant~q\ & \U_TECLADO|tecla_valida~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|tecla_ant~q\,
	datad => \U_TECLADO|tecla_valida~q\,
	combout => \U_FSM_CONFIG|pulso_tecla~0_combout\);

-- Location: LCCOMB_X26_Y18_N8
\U_TECLADO|Mux10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux10~0_combout\ = (\U_TECLADO|row_index~0_combout\ & ((\U_TECLADO|Equal1~0_combout\ & (\U_TECLADO|col_idx\(1))) # (!\U_TECLADO|Equal1~0_combout\ & ((\U_TECLADO|col_idx\(0)))))) # (!\U_TECLADO|row_index~0_combout\ & 
-- (((!\U_TECLADO|col_idx\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|col_idx\(1),
	datab => \U_TECLADO|col_idx\(0),
	datac => \U_TECLADO|Equal1~0_combout\,
	datad => \U_TECLADO|row_index~0_combout\,
	combout => \U_TECLADO|Mux10~0_combout\);

-- Location: FF_X26_Y18_N9
\U_TECLADO|key_latched[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Mux10~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_TECLADO|key_latched[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|key_latched\(0));

-- Location: LCCOMB_X26_Y18_N2
\U_TECLADO|Mux7~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_TECLADO|Mux7~1_combout\ = (\U_TECLADO|col_idx\(1) & ((\U_TECLADO|col_idx\(0)) # ((\U_TECLADO|Equal1~0_combout\)))) # (!\U_TECLADO|col_idx\(1) & (\U_TECLADO|Equal1~0_combout\ & (\U_TECLADO|col_idx\(0) $ (\U_TECLADO|row_index~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|col_idx\(1),
	datab => \U_TECLADO|col_idx\(0),
	datac => \U_TECLADO|Equal1~0_combout\,
	datad => \U_TECLADO|row_index~0_combout\,
	combout => \U_TECLADO|Mux7~1_combout\);

-- Location: FF_X26_Y18_N3
\U_TECLADO|key_latched[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_TECLADO|Mux7~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_TECLADO|key_latched[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_TECLADO|key_latched\(3));

-- Location: LCCOMB_X27_Y19_N0
\tecla_salir_s~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tecla_salir_s~0_combout\ = (\U_TECLADO|key_latched\(0) & (\U_TECLADO|key_latched\(2) & \U_TECLADO|key_latched\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_TECLADO|key_latched\(3),
	combout => \tecla_salir_s~0_combout\);

-- Location: LCCOMB_X26_Y21_N10
\U_FSM_CONFIG|Selector23~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector23~4_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (((\U_FSM_CONFIG|tecla_ant~q\) # (!\tecla_salir_s~0_combout\)) # (!\U_TECLADO|tecla_valida~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datab => \U_TECLADO|tecla_valida~q\,
	datac => \U_FSM_CONFIG|tecla_ant~q\,
	datad => \tecla_salir_s~0_combout\,
	combout => \U_FSM_CONFIG|Selector23~4_combout\);

-- Location: LCCOMB_X26_Y22_N8
\U_FSM_CONFIG|Selector23~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector23~3_combout\ = (\U_FSM_CONFIG|Selector23~4_combout\) # ((!\U_TECLADO|key_latched\(0) & (!\U_TECLADO|key_latched\(3) & \U_FSM_CONFIG|Selector23~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_FSM_CONFIG|Selector23~4_combout\,
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_FSM_CONFIG|Selector23~2_combout\,
	combout => \U_FSM_CONFIG|Selector23~3_combout\);

-- Location: LCCOMB_X27_Y19_N26
tecla_salir_s : cycloneiii_lcell_comb
-- Equation(s):
-- \tecla_salir_s~combout\ = (!\U_TECLADO|key_latched\(1) & (\U_TECLADO|tecla_valida~q\ & \tecla_salir_s~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datac => \U_TECLADO|tecla_valida~q\,
	datad => \tecla_salir_s~0_combout\,
	combout => \tecla_salir_s~combout\);

-- Location: LCCOMB_X28_Y23_N8
\U_FSM|salir_prev~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|salir_prev~feeder_combout\ = \tecla_salir_s~combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \tecla_salir_s~combout\,
	combout => \U_FSM|salir_prev~feeder_combout\);

-- Location: FF_X28_Y23_N9
\U_FSM|salir_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|salir_prev~feeder_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|salir_prev~q\);

-- Location: LCCOMB_X28_Y23_N2
\U_FSM|Selector9~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~6_combout\ = (!\U_FSM|salir_prev~q\ & (\U_FSM|state.CONFIG~q\ & \tecla_salir_s~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|salir_prev~q\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \tecla_salir_s~combout\,
	combout => \U_FSM|Selector9~6_combout\);

-- Location: LCCOMB_X23_Y20_N16
\U_SHIFT|contador~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|contador~2_combout\ = (\U_FSM|clear_clave~q\ & !\U_SHIFT|contador\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|clear_clave~q\,
	datac => \U_SHIFT|contador\(0),
	combout => \U_SHIFT|contador~2_combout\);

-- Location: LCCOMB_X23_Y20_N14
\U_SHIFT|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|Add0~0_combout\ = \U_SHIFT|contador\(1) $ (\U_SHIFT|contador\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_SHIFT|contador\(1),
	datad => \U_SHIFT|contador\(0),
	combout => \U_SHIFT|Add0~0_combout\);

-- Location: FF_X23_Y20_N15
\U_SHIFT|contador[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|Add0~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_clear_clave~q\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|contador\(1));

-- Location: LCCOMB_X26_Y20_N24
\U_FSM|Selector3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector3~0_combout\ = (\U_FSM|state.D_OPEN~q\ & (!\U_FSM|segundos_open\(0) & !\U_FSM|LessThan1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|state.D_OPEN~q\,
	datac => \U_FSM|segundos_open\(0),
	datad => \U_FSM|LessThan1~0_combout\,
	combout => \U_FSM|Selector3~0_combout\);

-- Location: LCCOMB_X27_Y22_N16
\tecla_admin_s~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \tecla_admin_s~0_combout\ = (\U_TECLADO|key_latched\(1) & !\U_TECLADO|key_latched\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_TECLADO|key_latched\(0),
	combout => \tecla_admin_s~0_combout\);

-- Location: LCCOMB_X24_Y22_N6
tecla_admin_s : cycloneiii_lcell_comb
-- Equation(s):
-- \tecla_admin_s~combout\ = (\U_TECLADO|tecla_valida~q\ & (\U_TECLADO|key_latched\(3) & (\U_TECLADO|key_latched\(2) & \tecla_admin_s~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|tecla_valida~q\,
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_TECLADO|key_latched\(2),
	datad => \tecla_admin_s~0_combout\,
	combout => \tecla_admin_s~combout\);

-- Location: FF_X24_Y20_N23
\U_FSM|admin_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \tecla_admin_s~combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|admin_prev~q\);

-- Location: IOIBUF_X28_Y0_N29
\sensor_puerta~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_sensor_puerta,
	o => \sensor_puerta~input_o\);

-- Location: LCCOMB_X24_Y20_N30
\U_FSM|Selector8~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector8~3_combout\ = (\U_FSM|Selector8~0_combout\ & (!\U_FSM|sensor_armado~q\ & ((\sensor_puerta~input_o\)))) # (!\U_FSM|Selector8~0_combout\ & ((\U_FSM|state.IDLE~q\ & (!\U_FSM|sensor_armado~q\)) # (!\U_FSM|state.IDLE~q\ & 
-- ((\sensor_puerta~input_o\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|sensor_armado~q\,
	datab => \U_FSM|state.IDLE~q\,
	datac => \sensor_puerta~input_o\,
	datad => \U_FSM|Selector8~0_combout\,
	combout => \U_FSM|Selector8~3_combout\);

-- Location: LCCOMB_X23_Y20_N4
\U_FSM|Selector14~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector14~2_combout\ = (\U_FSM|state.ERR~q\ & (\U_TECLADO|tecla_valida~q\ & (\tecla_salir_s~0_combout\ & \U_FSM|process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.ERR~q\,
	datab => \U_TECLADO|tecla_valida~q\,
	datac => \tecla_salir_s~0_combout\,
	datad => \U_FSM|process_0~0_combout\,
	combout => \U_FSM|Selector14~2_combout\);

-- Location: LCCOMB_X24_Y20_N22
\U_FSM|Selector8~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector8~1_combout\ = (\U_FSM|state.IDLE~q\ & ((\U_FSM|Selector14~2_combout\))) # (!\U_FSM|state.IDLE~q\ & (\U_FSM|process_0~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|process_0~1_combout\,
	datab => \U_FSM|state.IDLE~q\,
	datad => \U_FSM|Selector14~2_combout\,
	combout => \U_FSM|Selector8~1_combout\);

-- Location: LCCOMB_X24_Y20_N0
\U_FSM|Selector8~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector8~2_combout\ = (\U_FSM|Selector8~1_combout\ & ((\U_FSM|intentos\(1)) # (\U_FSM_CONFIG|acceso_ok~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|intentos\(1),
	datac => \U_FSM|Selector8~1_combout\,
	datad => \U_FSM_CONFIG|acceso_ok~12_combout\,
	combout => \U_FSM|Selector8~2_combout\);

-- Location: LCCOMB_X24_Y20_N6
\U_FSM|Selector8~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector8~4_combout\ = (!\U_FSM|Selector8~3_combout\ & ((\U_FSM|Selector8~0_combout\) # (!\U_FSM|Selector8~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector8~0_combout\,
	datac => \U_FSM|Selector8~3_combout\,
	datad => \U_FSM|Selector8~2_combout\,
	combout => \U_FSM|Selector8~4_combout\);

-- Location: FF_X24_Y20_N7
\U_FSM|sensor_armado\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector8~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|sensor_armado~q\);

-- Location: LCCOMB_X24_Y20_N14
\U_FSM|Selector9~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~5_combout\ = (\U_FSM|admin_prev~q\ & (((!\U_FSM|sensor_armado~q\) # (!\sensor_puerta~input_o\)))) # (!\U_FSM|admin_prev~q\ & (!\tecla_admin_s~combout\ & ((!\U_FSM|sensor_armado~q\) # (!\sensor_puerta~input_o\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101110111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|admin_prev~q\,
	datab => \tecla_admin_s~combout\,
	datac => \sensor_puerta~input_o\,
	datad => \U_FSM|sensor_armado~q\,
	combout => \U_FSM|Selector9~5_combout\);

-- Location: LCCOMB_X26_Y20_N22
\U_FSM|Selector7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector7~0_combout\ = (\U_FSM|state.ALM~q\ & (!\U_FSM|segundos_alarma\(0) & !\U_FSM|LessThan2~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|state.ALM~q\,
	datac => \U_FSM|segundos_alarma\(0),
	datad => \U_FSM|LessThan2~0_combout\,
	combout => \U_FSM|Selector7~0_combout\);

-- Location: LCCOMB_X23_Y16_N6
\U_DIV|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~0_combout\ = \U_DIV|cnt\(0) $ (VCC)
-- \U_DIV|Add0~1\ = CARRY(\U_DIV|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(0),
	datad => VCC,
	combout => \U_DIV|Add0~0_combout\,
	cout => \U_DIV|Add0~1\);

-- Location: FF_X23_Y16_N7
\U_DIV|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(0));

-- Location: LCCOMB_X23_Y16_N8
\U_DIV|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~2_combout\ = (\U_DIV|cnt\(1) & (!\U_DIV|Add0~1\)) # (!\U_DIV|cnt\(1) & ((\U_DIV|Add0~1\) # (GND)))
-- \U_DIV|Add0~3\ = CARRY((!\U_DIV|Add0~1\) # (!\U_DIV|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(1),
	datad => VCC,
	cin => \U_DIV|Add0~1\,
	combout => \U_DIV|Add0~2_combout\,
	cout => \U_DIV|Add0~3\);

-- Location: FF_X23_Y16_N9
\U_DIV|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(1));

-- Location: LCCOMB_X23_Y16_N10
\U_DIV|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~4_combout\ = (\U_DIV|cnt\(2) & (\U_DIV|Add0~3\ $ (GND))) # (!\U_DIV|cnt\(2) & (!\U_DIV|Add0~3\ & VCC))
-- \U_DIV|Add0~5\ = CARRY((\U_DIV|cnt\(2) & !\U_DIV|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(2),
	datad => VCC,
	cin => \U_DIV|Add0~3\,
	combout => \U_DIV|Add0~4_combout\,
	cout => \U_DIV|Add0~5\);

-- Location: FF_X23_Y16_N11
\U_DIV|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(2));

-- Location: LCCOMB_X23_Y16_N12
\U_DIV|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~6_combout\ = (\U_DIV|cnt\(3) & (!\U_DIV|Add0~5\)) # (!\U_DIV|cnt\(3) & ((\U_DIV|Add0~5\) # (GND)))
-- \U_DIV|Add0~7\ = CARRY((!\U_DIV|Add0~5\) # (!\U_DIV|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(3),
	datad => VCC,
	cin => \U_DIV|Add0~5\,
	combout => \U_DIV|Add0~6_combout\,
	cout => \U_DIV|Add0~7\);

-- Location: FF_X23_Y16_N13
\U_DIV|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(3));

-- Location: LCCOMB_X23_Y16_N14
\U_DIV|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~8_combout\ = (\U_DIV|cnt\(4) & (\U_DIV|Add0~7\ $ (GND))) # (!\U_DIV|cnt\(4) & (!\U_DIV|Add0~7\ & VCC))
-- \U_DIV|Add0~9\ = CARRY((\U_DIV|cnt\(4) & !\U_DIV|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(4),
	datad => VCC,
	cin => \U_DIV|Add0~7\,
	combout => \U_DIV|Add0~8_combout\,
	cout => \U_DIV|Add0~9\);

-- Location: FF_X23_Y16_N15
\U_DIV|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~8_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(4));

-- Location: LCCOMB_X23_Y16_N16
\U_DIV|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~10_combout\ = (\U_DIV|cnt\(5) & (!\U_DIV|Add0~9\)) # (!\U_DIV|cnt\(5) & ((\U_DIV|Add0~9\) # (GND)))
-- \U_DIV|Add0~11\ = CARRY((!\U_DIV|Add0~9\) # (!\U_DIV|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(5),
	datad => VCC,
	cin => \U_DIV|Add0~9\,
	combout => \U_DIV|Add0~10_combout\,
	cout => \U_DIV|Add0~11\);

-- Location: FF_X23_Y16_N17
\U_DIV|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~10_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(5));

-- Location: LCCOMB_X23_Y16_N18
\U_DIV|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~12_combout\ = (\U_DIV|cnt\(6) & (\U_DIV|Add0~11\ $ (GND))) # (!\U_DIV|cnt\(6) & (!\U_DIV|Add0~11\ & VCC))
-- \U_DIV|Add0~13\ = CARRY((\U_DIV|cnt\(6) & !\U_DIV|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(6),
	datad => VCC,
	cin => \U_DIV|Add0~11\,
	combout => \U_DIV|Add0~12_combout\,
	cout => \U_DIV|Add0~13\);

-- Location: FF_X23_Y16_N19
\U_DIV|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~12_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(6));

-- Location: LCCOMB_X23_Y16_N20
\U_DIV|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~14_combout\ = (\U_DIV|cnt\(7) & (!\U_DIV|Add0~13\)) # (!\U_DIV|cnt\(7) & ((\U_DIV|Add0~13\) # (GND)))
-- \U_DIV|Add0~15\ = CARRY((!\U_DIV|Add0~13\) # (!\U_DIV|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(7),
	datad => VCC,
	cin => \U_DIV|Add0~13\,
	combout => \U_DIV|Add0~14_combout\,
	cout => \U_DIV|Add0~15\);

-- Location: LCCOMB_X23_Y16_N0
\U_DIV|cnt~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~11_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~14_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~14_combout\,
	combout => \U_DIV|cnt~11_combout\);

-- Location: FF_X23_Y16_N1
\U_DIV|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~11_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(7));

-- Location: LCCOMB_X23_Y16_N22
\U_DIV|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~16_combout\ = (\U_DIV|cnt\(8) & (\U_DIV|Add0~15\ $ (GND))) # (!\U_DIV|cnt\(8) & (!\U_DIV|Add0~15\ & VCC))
-- \U_DIV|Add0~17\ = CARRY((\U_DIV|cnt\(8) & !\U_DIV|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(8),
	datad => VCC,
	cin => \U_DIV|Add0~15\,
	combout => \U_DIV|Add0~16_combout\,
	cout => \U_DIV|Add0~17\);

-- Location: FF_X23_Y16_N23
\U_DIV|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~16_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(8));

-- Location: LCCOMB_X23_Y16_N24
\U_DIV|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~18_combout\ = (\U_DIV|cnt\(9) & (!\U_DIV|Add0~17\)) # (!\U_DIV|cnt\(9) & ((\U_DIV|Add0~17\) # (GND)))
-- \U_DIV|Add0~19\ = CARRY((!\U_DIV|Add0~17\) # (!\U_DIV|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(9),
	datad => VCC,
	cin => \U_DIV|Add0~17\,
	combout => \U_DIV|Add0~18_combout\,
	cout => \U_DIV|Add0~19\);

-- Location: FF_X23_Y16_N25
\U_DIV|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~18_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(9));

-- Location: LCCOMB_X23_Y16_N2
\U_DIV|Equal0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~5_combout\ = (!\U_DIV|cnt\(9) & (!\U_DIV|cnt\(7) & (!\U_DIV|cnt\(8) & \U_DIV|cnt\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(9),
	datab => \U_DIV|cnt\(7),
	datac => \U_DIV|cnt\(8),
	datad => \U_DIV|cnt\(6),
	combout => \U_DIV|Equal0~5_combout\);

-- Location: LCCOMB_X23_Y16_N26
\U_DIV|Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~20_combout\ = (\U_DIV|cnt\(10) & (\U_DIV|Add0~19\ $ (GND))) # (!\U_DIV|cnt\(10) & (!\U_DIV|Add0~19\ & VCC))
-- \U_DIV|Add0~21\ = CARRY((\U_DIV|cnt\(10) & !\U_DIV|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(10),
	datad => VCC,
	cin => \U_DIV|Add0~19\,
	combout => \U_DIV|Add0~20_combout\,
	cout => \U_DIV|Add0~21\);

-- Location: FF_X23_Y16_N27
\U_DIV|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~20_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(10));

-- Location: LCCOMB_X23_Y16_N28
\U_DIV|Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~22_combout\ = (\U_DIV|cnt\(11) & (!\U_DIV|Add0~21\)) # (!\U_DIV|cnt\(11) & ((\U_DIV|Add0~21\) # (GND)))
-- \U_DIV|Add0~23\ = CARRY((!\U_DIV|Add0~21\) # (!\U_DIV|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(11),
	datad => VCC,
	cin => \U_DIV|Add0~21\,
	combout => \U_DIV|Add0~22_combout\,
	cout => \U_DIV|Add0~23\);

-- Location: FF_X23_Y16_N29
\U_DIV|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~22_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(11));

-- Location: LCCOMB_X23_Y16_N30
\U_DIV|Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~24_combout\ = (\U_DIV|cnt\(12) & (\U_DIV|Add0~23\ $ (GND))) # (!\U_DIV|cnt\(12) & (!\U_DIV|Add0~23\ & VCC))
-- \U_DIV|Add0~25\ = CARRY((\U_DIV|cnt\(12) & !\U_DIV|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(12),
	datad => VCC,
	cin => \U_DIV|Add0~23\,
	combout => \U_DIV|Add0~24_combout\,
	cout => \U_DIV|Add0~25\);

-- Location: LCCOMB_X24_Y15_N4
\U_DIV|cnt~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~10_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~24_combout\,
	combout => \U_DIV|cnt~10_combout\);

-- Location: FF_X24_Y15_N5
\U_DIV|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~10_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(12));

-- Location: LCCOMB_X23_Y15_N0
\U_DIV|Add0~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~26_combout\ = (\U_DIV|cnt\(13) & (!\U_DIV|Add0~25\)) # (!\U_DIV|cnt\(13) & ((\U_DIV|Add0~25\) # (GND)))
-- \U_DIV|Add0~27\ = CARRY((!\U_DIV|Add0~25\) # (!\U_DIV|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(13),
	datad => VCC,
	cin => \U_DIV|Add0~25\,
	combout => \U_DIV|Add0~26_combout\,
	cout => \U_DIV|Add0~27\);

-- Location: LCCOMB_X24_Y15_N2
\U_DIV|cnt~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~9_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~26_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|Equal0~8_combout\,
	datac => \U_DIV|Add0~26_combout\,
	combout => \U_DIV|cnt~9_combout\);

-- Location: FF_X24_Y15_N3
\U_DIV|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~9_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(13));

-- Location: LCCOMB_X23_Y15_N2
\U_DIV|Add0~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~28_combout\ = (\U_DIV|cnt\(14) & (\U_DIV|Add0~27\ $ (GND))) # (!\U_DIV|cnt\(14) & (!\U_DIV|Add0~27\ & VCC))
-- \U_DIV|Add0~29\ = CARRY((\U_DIV|cnt\(14) & !\U_DIV|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(14),
	datad => VCC,
	cin => \U_DIV|Add0~27\,
	combout => \U_DIV|Add0~28_combout\,
	cout => \U_DIV|Add0~29\);

-- Location: LCCOMB_X24_Y15_N20
\U_DIV|cnt~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~8_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~28_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~28_combout\,
	combout => \U_DIV|cnt~8_combout\);

-- Location: FF_X24_Y15_N21
\U_DIV|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~8_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(14));

-- Location: LCCOMB_X23_Y15_N4
\U_DIV|Add0~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~30_combout\ = (\U_DIV|cnt\(15) & (!\U_DIV|Add0~29\)) # (!\U_DIV|cnt\(15) & ((\U_DIV|Add0~29\) # (GND)))
-- \U_DIV|Add0~31\ = CARRY((!\U_DIV|Add0~29\) # (!\U_DIV|cnt\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(15),
	datad => VCC,
	cin => \U_DIV|Add0~29\,
	combout => \U_DIV|Add0~30_combout\,
	cout => \U_DIV|Add0~31\);

-- Location: LCCOMB_X24_Y15_N12
\U_DIV|cnt~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~7_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~30_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|Equal0~8_combout\,
	datac => \U_DIV|Add0~30_combout\,
	combout => \U_DIV|cnt~7_combout\);

-- Location: FF_X24_Y15_N13
\U_DIV|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~7_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(15));

-- Location: LCCOMB_X23_Y15_N6
\U_DIV|Add0~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~32_combout\ = (\U_DIV|cnt\(16) & (\U_DIV|Add0~31\ $ (GND))) # (!\U_DIV|cnt\(16) & (!\U_DIV|Add0~31\ & VCC))
-- \U_DIV|Add0~33\ = CARRY((\U_DIV|cnt\(16) & !\U_DIV|Add0~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(16),
	datad => VCC,
	cin => \U_DIV|Add0~31\,
	combout => \U_DIV|Add0~32_combout\,
	cout => \U_DIV|Add0~33\);

-- Location: FF_X23_Y15_N7
\U_DIV|cnt[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~32_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(16));

-- Location: LCCOMB_X23_Y15_N8
\U_DIV|Add0~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~34_combout\ = (\U_DIV|cnt\(17) & (!\U_DIV|Add0~33\)) # (!\U_DIV|cnt\(17) & ((\U_DIV|Add0~33\) # (GND)))
-- \U_DIV|Add0~35\ = CARRY((!\U_DIV|Add0~33\) # (!\U_DIV|cnt\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(17),
	datad => VCC,
	cin => \U_DIV|Add0~33\,
	combout => \U_DIV|Add0~34_combout\,
	cout => \U_DIV|Add0~35\);

-- Location: LCCOMB_X23_Y15_N26
\U_DIV|cnt~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~6_combout\ = (\U_DIV|Add0~34_combout\ & !\U_DIV|Equal0~8_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Add0~34_combout\,
	datad => \U_DIV|Equal0~8_combout\,
	combout => \U_DIV|cnt~6_combout\);

-- Location: FF_X23_Y15_N27
\U_DIV|cnt[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(17));

-- Location: LCCOMB_X23_Y15_N10
\U_DIV|Add0~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~36_combout\ = (\U_DIV|cnt\(18) & (\U_DIV|Add0~35\ $ (GND))) # (!\U_DIV|cnt\(18) & (!\U_DIV|Add0~35\ & VCC))
-- \U_DIV|Add0~37\ = CARRY((\U_DIV|cnt\(18) & !\U_DIV|Add0~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(18),
	datad => VCC,
	cin => \U_DIV|Add0~35\,
	combout => \U_DIV|Add0~36_combout\,
	cout => \U_DIV|Add0~37\);

-- Location: FF_X23_Y15_N11
\U_DIV|cnt[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~36_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(18));

-- Location: LCCOMB_X23_Y15_N12
\U_DIV|Add0~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~38_combout\ = (\U_DIV|cnt\(19) & (!\U_DIV|Add0~37\)) # (!\U_DIV|cnt\(19) & ((\U_DIV|Add0~37\) # (GND)))
-- \U_DIV|Add0~39\ = CARRY((!\U_DIV|Add0~37\) # (!\U_DIV|cnt\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(19),
	datad => VCC,
	cin => \U_DIV|Add0~37\,
	combout => \U_DIV|Add0~38_combout\,
	cout => \U_DIV|Add0~39\);

-- Location: LCCOMB_X24_Y15_N6
\U_DIV|cnt~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~5_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~38_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~38_combout\,
	combout => \U_DIV|cnt~5_combout\);

-- Location: FF_X24_Y15_N7
\U_DIV|cnt[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(19));

-- Location: LCCOMB_X23_Y15_N14
\U_DIV|Add0~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~40_combout\ = (\U_DIV|cnt\(20) & (\U_DIV|Add0~39\ $ (GND))) # (!\U_DIV|cnt\(20) & (!\U_DIV|Add0~39\ & VCC))
-- \U_DIV|Add0~41\ = CARRY((\U_DIV|cnt\(20) & !\U_DIV|Add0~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(20),
	datad => VCC,
	cin => \U_DIV|Add0~39\,
	combout => \U_DIV|Add0~40_combout\,
	cout => \U_DIV|Add0~41\);

-- Location: LCCOMB_X24_Y15_N30
\U_DIV|cnt~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~4_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~40_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~40_combout\,
	combout => \U_DIV|cnt~4_combout\);

-- Location: FF_X24_Y15_N31
\U_DIV|cnt[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(20));

-- Location: LCCOMB_X23_Y15_N16
\U_DIV|Add0~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~42_combout\ = (\U_DIV|cnt\(21) & (!\U_DIV|Add0~41\)) # (!\U_DIV|cnt\(21) & ((\U_DIV|Add0~41\) # (GND)))
-- \U_DIV|Add0~43\ = CARRY((!\U_DIV|Add0~41\) # (!\U_DIV|cnt\(21)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(21),
	datad => VCC,
	cin => \U_DIV|Add0~41\,
	combout => \U_DIV|Add0~42_combout\,
	cout => \U_DIV|Add0~43\);

-- Location: LCCOMB_X23_Y15_N28
\U_DIV|cnt~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~3_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~42_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~42_combout\,
	combout => \U_DIV|cnt~3_combout\);

-- Location: FF_X23_Y15_N29
\U_DIV|cnt[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(21));

-- Location: LCCOMB_X24_Y15_N10
\U_DIV|Equal0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~1_combout\ = (\U_DIV|cnt\(19) & (\U_DIV|cnt\(21) & (\U_DIV|cnt\(20) & !\U_DIV|cnt\(18))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(19),
	datab => \U_DIV|cnt\(21),
	datac => \U_DIV|cnt\(20),
	datad => \U_DIV|cnt\(18),
	combout => \U_DIV|Equal0~1_combout\);

-- Location: LCCOMB_X24_Y15_N14
\U_DIV|Equal0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~2_combout\ = (\U_DIV|cnt\(17) & (\U_DIV|cnt\(14) & (!\U_DIV|cnt\(16) & \U_DIV|cnt\(15))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(17),
	datab => \U_DIV|cnt\(14),
	datac => \U_DIV|cnt\(16),
	datad => \U_DIV|cnt\(15),
	combout => \U_DIV|Equal0~2_combout\);

-- Location: LCCOMB_X24_Y15_N8
\U_DIV|Equal0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~3_combout\ = (!\U_DIV|cnt\(10) & (\U_DIV|cnt\(12) & (!\U_DIV|cnt\(11) & \U_DIV|cnt\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(10),
	datab => \U_DIV|cnt\(12),
	datac => \U_DIV|cnt\(11),
	datad => \U_DIV|cnt\(13),
	combout => \U_DIV|Equal0~3_combout\);

-- Location: LCCOMB_X23_Y15_N18
\U_DIV|Add0~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~44_combout\ = (\U_DIV|cnt\(22) & (\U_DIV|Add0~43\ $ (GND))) # (!\U_DIV|cnt\(22) & (!\U_DIV|Add0~43\ & VCC))
-- \U_DIV|Add0~45\ = CARRY((\U_DIV|cnt\(22) & !\U_DIV|Add0~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(22),
	datad => VCC,
	cin => \U_DIV|Add0~43\,
	combout => \U_DIV|Add0~44_combout\,
	cout => \U_DIV|Add0~45\);

-- Location: LCCOMB_X23_Y15_N30
\U_DIV|cnt~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~2_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~44_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~44_combout\,
	combout => \U_DIV|cnt~2_combout\);

-- Location: FF_X23_Y15_N31
\U_DIV|cnt[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(22));

-- Location: LCCOMB_X23_Y15_N20
\U_DIV|Add0~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~46_combout\ = (\U_DIV|cnt\(23) & (!\U_DIV|Add0~45\)) # (!\U_DIV|cnt\(23) & ((\U_DIV|Add0~45\) # (GND)))
-- \U_DIV|Add0~47\ = CARRY((!\U_DIV|Add0~45\) # (!\U_DIV|cnt\(23)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DIV|cnt\(23),
	datad => VCC,
	cin => \U_DIV|Add0~45\,
	combout => \U_DIV|Add0~46_combout\,
	cout => \U_DIV|Add0~47\);

-- Location: LCCOMB_X24_Y15_N18
\U_DIV|cnt~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~1_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~46_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~46_combout\,
	combout => \U_DIV|cnt~1_combout\);

-- Location: FF_X24_Y15_N19
\U_DIV|cnt[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(23));

-- Location: LCCOMB_X23_Y15_N22
\U_DIV|Add0~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~48_combout\ = (\U_DIV|cnt\(24) & (\U_DIV|Add0~47\ $ (GND))) # (!\U_DIV|cnt\(24) & (!\U_DIV|Add0~47\ & VCC))
-- \U_DIV|Add0~49\ = CARRY((\U_DIV|cnt\(24) & !\U_DIV|Add0~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(24),
	datad => VCC,
	cin => \U_DIV|Add0~47\,
	combout => \U_DIV|Add0~48_combout\,
	cout => \U_DIV|Add0~49\);

-- Location: FF_X23_Y15_N23
\U_DIV|cnt[24]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|Add0~48_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(24));

-- Location: LCCOMB_X23_Y15_N24
\U_DIV|Add0~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Add0~50_combout\ = \U_DIV|Add0~49\ $ (\U_DIV|cnt\(25))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_DIV|cnt\(25),
	cin => \U_DIV|Add0~49\,
	combout => \U_DIV|Add0~50_combout\);

-- Location: LCCOMB_X24_Y15_N26
\U_DIV|cnt~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|cnt~0_combout\ = (!\U_DIV|Equal0~8_combout\ & \U_DIV|Add0~50_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	datad => \U_DIV|Add0~50_combout\,
	combout => \U_DIV|cnt~0_combout\);

-- Location: FF_X24_Y15_N27
\U_DIV|cnt[25]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|cnt~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|cnt\(25));

-- Location: LCCOMB_X24_Y15_N28
\U_DIV|Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~0_combout\ = (\U_DIV|cnt\(25) & (\U_DIV|cnt\(23) & (\U_DIV|cnt\(22) & !\U_DIV|cnt\(24))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(25),
	datab => \U_DIV|cnt\(23),
	datac => \U_DIV|cnt\(22),
	datad => \U_DIV|cnt\(24),
	combout => \U_DIV|Equal0~0_combout\);

-- Location: LCCOMB_X24_Y15_N16
\U_DIV|Equal0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~4_combout\ = (\U_DIV|Equal0~1_combout\ & (\U_DIV|Equal0~2_combout\ & (\U_DIV|Equal0~3_combout\ & \U_DIV|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|Equal0~1_combout\,
	datab => \U_DIV|Equal0~2_combout\,
	datac => \U_DIV|Equal0~3_combout\,
	datad => \U_DIV|Equal0~0_combout\,
	combout => \U_DIV|Equal0~4_combout\);

-- Location: LCCOMB_X23_Y16_N4
\U_DIV|Equal0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~6_combout\ = (\U_DIV|cnt\(4) & (\U_DIV|cnt\(2) & (\U_DIV|cnt\(3) & \U_DIV|cnt\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|cnt\(4),
	datab => \U_DIV|cnt\(2),
	datac => \U_DIV|cnt\(3),
	datad => \U_DIV|cnt\(5),
	combout => \U_DIV|Equal0~6_combout\);

-- Location: LCCOMB_X24_Y16_N28
\U_DIV|Equal0~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~7_combout\ = (\U_DIV|cnt\(0) & \U_DIV|cnt\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|cnt\(0),
	datad => \U_DIV|cnt\(1),
	combout => \U_DIV|Equal0~7_combout\);

-- Location: LCCOMB_X24_Y15_N22
\U_DIV|Equal0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|Equal0~8_combout\ = (\U_DIV|Equal0~5_combout\ & (\U_DIV|Equal0~4_combout\ & (\U_DIV|Equal0~6_combout\ & \U_DIV|Equal0~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|Equal0~5_combout\,
	datab => \U_DIV|Equal0~4_combout\,
	datac => \U_DIV|Equal0~6_combout\,
	datad => \U_DIV|Equal0~7_combout\,
	combout => \U_DIV|Equal0~8_combout\);

-- Location: LCCOMB_X24_Y15_N0
\U_DIV|out1~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|out1~feeder_combout\ = \U_DIV|Equal0~8_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|Equal0~8_combout\,
	combout => \U_DIV|out1~feeder_combout\);

-- Location: FF_X24_Y15_N1
\U_DIV|out1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|out1~feeder_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|out1~q\);

-- Location: FF_X28_Y23_N7
\U_FSM|tick_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_DIV|out1~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|tick_prev~q\);

-- Location: LCCOMB_X26_Y20_N20
\U_FSM|segundos_alarma[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|segundos_alarma[1]~0_combout\ = (\U_FSM|state.D_OPEN~q\) # ((\U_FSM|state.ALM~q\ & ((\U_FSM|tick_prev~q\) # (!\U_DIV|out1~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|tick_prev~q\,
	datab => \U_FSM|state.D_OPEN~q\,
	datac => \U_FSM|state.ALM~q\,
	datad => \U_DIV|out1~q\,
	combout => \U_FSM|segundos_alarma[1]~0_combout\);

-- Location: LCCOMB_X26_Y20_N10
\U_FSM|segundos_alarma[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|segundos_alarma[1]~1_combout\ = (\U_FSM|segundos_alarma[1]~0_combout\) # (((!\U_FSM|intentos\(1) & \U_FSM|state.ERR~q\)) # (!\U_FSM|segundos_open[1]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111111001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|intentos\(1),
	datab => \U_FSM|segundos_alarma[1]~0_combout\,
	datac => \U_FSM|segundos_open[1]~0_combout\,
	datad => \U_FSM|state.ERR~q\,
	combout => \U_FSM|segundos_alarma[1]~1_combout\);

-- Location: LCCOMB_X26_Y20_N12
\U_FSM|segundos_alarma[1]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|segundos_alarma[1]~2_combout\ = (!\U_FSM|segundos_alarma[1]~1_combout\ & ((!\U_FSM_CONFIG|acceso_ok~12_combout\) # (!\U_FSM|state.ERR~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|state.ERR~q\,
	datac => \U_FSM|segundos_alarma[1]~1_combout\,
	datad => \U_FSM_CONFIG|acceso_ok~12_combout\,
	combout => \U_FSM|segundos_alarma[1]~2_combout\);

-- Location: FF_X26_Y20_N23
\U_FSM|segundos_alarma[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector7~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_alarma[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_alarma\(0));

-- Location: LCCOMB_X26_Y20_N8
\U_FSM|Selector6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector6~0_combout\ = (!\U_FSM|LessThan2~0_combout\ & (\U_FSM|state.ALM~q\ & (\U_FSM|segundos_alarma\(0) $ (\U_FSM|segundos_alarma\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|segundos_alarma\(0),
	datab => \U_FSM|LessThan2~0_combout\,
	datac => \U_FSM|segundos_alarma\(1),
	datad => \U_FSM|state.ALM~q\,
	combout => \U_FSM|Selector6~0_combout\);

-- Location: FF_X26_Y20_N9
\U_FSM|segundos_alarma[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector6~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_alarma[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_alarma\(1));

-- Location: LCCOMB_X26_Y20_N18
\U_FSM|Add2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Add2~1_combout\ = \U_FSM|segundos_alarma\(2) $ (((\U_FSM|segundos_alarma\(1) & \U_FSM|segundos_alarma\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|segundos_alarma\(1),
	datac => \U_FSM|segundos_alarma\(0),
	datad => \U_FSM|segundos_alarma\(2),
	combout => \U_FSM|Add2~1_combout\);

-- Location: LCCOMB_X26_Y20_N2
\U_FSM|Selector5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector5~0_combout\ = (!\U_FSM|LessThan2~0_combout\ & (\U_FSM|state.ALM~q\ & \U_FSM|Add2~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|LessThan2~0_combout\,
	datac => \U_FSM|state.ALM~q\,
	datad => \U_FSM|Add2~1_combout\,
	combout => \U_FSM|Selector5~0_combout\);

-- Location: FF_X26_Y20_N3
\U_FSM|segundos_alarma[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector5~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_alarma[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_alarma\(2));

-- Location: LCCOMB_X26_Y20_N26
\U_FSM|Add2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Add2~0_combout\ = \U_FSM|segundos_alarma\(3) $ (((\U_FSM|segundos_alarma\(0) & (\U_FSM|segundos_alarma\(2) & \U_FSM|segundos_alarma\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|segundos_alarma\(0),
	datab => \U_FSM|segundos_alarma\(2),
	datac => \U_FSM|segundos_alarma\(1),
	datad => \U_FSM|segundos_alarma\(3),
	combout => \U_FSM|Add2~0_combout\);

-- Location: LCCOMB_X26_Y20_N28
\U_FSM|Selector4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector4~0_combout\ = (\U_FSM|Add2~0_combout\ & (!\U_FSM|LessThan2~0_combout\ & \U_FSM|state.ALM~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Add2~0_combout\,
	datab => \U_FSM|LessThan2~0_combout\,
	datac => \U_FSM|state.ALM~q\,
	combout => \U_FSM|Selector4~0_combout\);

-- Location: FF_X26_Y20_N29
\U_FSM|segundos_alarma[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector4~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_alarma[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_alarma\(3));

-- Location: LCCOMB_X26_Y20_N16
\U_FSM|LessThan2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|LessThan2~0_combout\ = (\U_FSM|segundos_alarma\(3) & ((\U_FSM|segundos_alarma\(0)) # ((\U_FSM|segundos_alarma\(2)) # (\U_FSM|segundos_alarma\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|segundos_alarma\(0),
	datab => \U_FSM|segundos_alarma\(2),
	datac => \U_FSM|segundos_alarma\(1),
	datad => \U_FSM|segundos_alarma\(3),
	combout => \U_FSM|LessThan2~0_combout\);

-- Location: LCCOMB_X28_Y23_N6
\U_FSM|Selector9~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~2_combout\ = (\U_DIV|out1~q\ & (!\U_FSM|tick_prev~q\ & ((\U_FSM|state.D_OPEN~q\) # (\U_FSM|state.ALM~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.D_OPEN~q\,
	datab => \U_DIV|out1~q\,
	datac => \U_FSM|tick_prev~q\,
	datad => \U_FSM|state.ALM~q\,
	combout => \U_FSM|Selector9~2_combout\);

-- Location: LCCOMB_X28_Y23_N24
\U_FSM|Selector9~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~3_combout\ = (\U_FSM|Selector9~2_combout\ & ((\U_FSM|state.ALM~q\ & ((\U_FSM|LessThan2~0_combout\))) # (!\U_FSM|state.ALM~q\ & (\U_FSM|LessThan1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.ALM~q\,
	datab => \U_FSM|LessThan1~0_combout\,
	datac => \U_FSM|LessThan2~0_combout\,
	datad => \U_FSM|Selector9~2_combout\,
	combout => \U_FSM|Selector9~3_combout\);

-- Location: LCCOMB_X28_Y23_N10
\U_FSM|Selector9~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~4_combout\ = (!\U_FSM|Selector9~3_combout\ & (((\U_FSM|salir_prev~q\) # (!\tecla_salir_s~combout\)) # (!\U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \tecla_salir_s~combout\,
	datac => \U_FSM|salir_prev~q\,
	datad => \U_FSM|Selector9~3_combout\,
	combout => \U_FSM|Selector9~4_combout\);

-- Location: LCCOMB_X28_Y23_N0
\U_FSM|Selector12~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector12~1_combout\ = (!\U_FSM|Selector9~1_combout\ & (\U_FSM|Selector9~4_combout\ & ((\U_FSM|state.IDLE~q\) # (\U_FSM|Selector9~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector9~1_combout\,
	datab => \U_FSM|state.IDLE~q\,
	datac => \U_FSM|Selector9~5_combout\,
	datad => \U_FSM|Selector9~4_combout\,
	combout => \U_FSM|Selector12~1_combout\);

-- Location: LCCOMB_X28_Y23_N14
\U_FSM|Selector10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector10~0_combout\ = (\U_FSM|state.ERR~q\ & \U_FSM|Selector12~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|state.ERR~q\,
	datad => \U_FSM|Selector12~1_combout\,
	combout => \U_FSM|Selector10~0_combout\);

-- Location: LCCOMB_X28_Y23_N4
\U_FSM|Selector12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector12~0_combout\ = (\U_FSM|Selector9~4_combout\ & (\U_FSM|Selector9~1_combout\ & ((\U_FSM|Selector9~5_combout\) # (\U_FSM|state.IDLE~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector9~5_combout\,
	datab => \U_FSM|state.IDLE~q\,
	datac => \U_FSM|Selector9~4_combout\,
	datad => \U_FSM|Selector9~1_combout\,
	combout => \U_FSM|Selector12~0_combout\);

-- Location: LCCOMB_X28_Y23_N20
\U_FSM|Selector10~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector10~1_combout\ = (\U_FSM|Selector10~0_combout\) # ((!\U_FSM_CONFIG|acceso_ok~12_combout\ & (!\U_FSM|intentos\(1) & \U_FSM|Selector12~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|acceso_ok~12_combout\,
	datab => \U_FSM|intentos\(1),
	datac => \U_FSM|Selector10~0_combout\,
	datad => \U_FSM|Selector12~0_combout\,
	combout => \U_FSM|Selector10~1_combout\);

-- Location: FF_X28_Y23_N21
\U_FSM|state.ERR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector10~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|state.ERR~q\);

-- Location: LCCOMB_X23_Y20_N30
\U_FSM|segundos_open[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|segundos_open[1]~0_combout\ = (!\U_FSM|state.CONFIG~q\ & ((\U_FSM|process_0~1_combout\) # (!\U_FSM|state.ERR~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM|state.ERR~q\,
	datad => \U_FSM|process_0~1_combout\,
	combout => \U_FSM|segundos_open[1]~0_combout\);

-- Location: LCCOMB_X26_Y20_N4
\U_FSM|segundos_open[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|segundos_open[1]~1_combout\ = (\U_FSM|state.ALM~q\) # ((\U_FSM|state.D_OPEN~q\ & ((\U_FSM|tick_prev~q\) # (!\U_DIV|out1~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|tick_prev~q\,
	datab => \U_DIV|out1~q\,
	datac => \U_FSM|state.ALM~q\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \U_FSM|segundos_open[1]~1_combout\);

-- Location: LCCOMB_X26_Y20_N14
\U_FSM|segundos_open[1]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|segundos_open[1]~2_combout\ = (\U_FSM|segundos_open[1]~0_combout\ & (!\U_FSM|segundos_open[1]~1_combout\ & ((\U_FSM_CONFIG|acceso_ok~12_combout\) # (!\U_FSM|state.ERR~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|segundos_open[1]~0_combout\,
	datab => \U_FSM|state.ERR~q\,
	datac => \U_FSM|segundos_open[1]~1_combout\,
	datad => \U_FSM_CONFIG|acceso_ok~12_combout\,
	combout => \U_FSM|segundos_open[1]~2_combout\);

-- Location: FF_X26_Y20_N25
\U_FSM|segundos_open[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector3~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_open[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_open\(0));

-- Location: LCCOMB_X26_Y20_N30
\U_FSM|Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector2~0_combout\ = (!\U_FSM|LessThan1~0_combout\ & (\U_FSM|state.D_OPEN~q\ & (\U_FSM|segundos_open\(1) $ (\U_FSM|segundos_open\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|LessThan1~0_combout\,
	datab => \U_FSM|state.D_OPEN~q\,
	datac => \U_FSM|segundos_open\(1),
	datad => \U_FSM|segundos_open\(0),
	combout => \U_FSM|Selector2~0_combout\);

-- Location: FF_X26_Y20_N31
\U_FSM|segundos_open[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector2~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_open[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_open\(1));

-- Location: LCCOMB_X26_Y19_N10
\U_FSM|Add1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Add1~1_combout\ = \U_FSM|segundos_open\(2) $ (((\U_FSM|segundos_open\(0) & \U_FSM|segundos_open\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|segundos_open\(0),
	datac => \U_FSM|segundos_open\(1),
	datad => \U_FSM|segundos_open\(2),
	combout => \U_FSM|Add1~1_combout\);

-- Location: LCCOMB_X26_Y20_N0
\U_FSM|Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector1~0_combout\ = (!\U_FSM|LessThan1~0_combout\ & (\U_FSM|state.D_OPEN~q\ & \U_FSM|Add1~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|LessThan1~0_combout\,
	datab => \U_FSM|state.D_OPEN~q\,
	datad => \U_FSM|Add1~1_combout\,
	combout => \U_FSM|Selector1~0_combout\);

-- Location: FF_X26_Y20_N1
\U_FSM|segundos_open[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector1~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_open[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_open\(2));

-- Location: LCCOMB_X26_Y19_N0
\U_FSM|Add1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Add1~0_combout\ = \U_FSM|segundos_open\(3) $ (((\U_FSM|segundos_open\(0) & (\U_FSM|segundos_open\(1) & \U_FSM|segundos_open\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|segundos_open\(3),
	datab => \U_FSM|segundos_open\(0),
	datac => \U_FSM|segundos_open\(1),
	datad => \U_FSM|segundos_open\(2),
	combout => \U_FSM|Add1~0_combout\);

-- Location: LCCOMB_X26_Y20_N6
\U_FSM|Selector0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector0~0_combout\ = (!\U_FSM|LessThan1~0_combout\ & (\U_FSM|state.D_OPEN~q\ & \U_FSM|Add1~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|LessThan1~0_combout\,
	datab => \U_FSM|state.D_OPEN~q\,
	datac => \U_FSM|Add1~0_combout\,
	combout => \U_FSM|Selector0~0_combout\);

-- Location: FF_X26_Y20_N7
\U_FSM|segundos_open[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector0~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|segundos_open[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|segundos_open\(3));

-- Location: LCCOMB_X26_Y19_N26
\U_FSM|LessThan1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|LessThan1~0_combout\ = (\U_FSM|segundos_open\(3) & ((\U_FSM|segundos_open\(0)) # ((\U_FSM|segundos_open\(1)) # (\U_FSM|segundos_open\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|segundos_open\(3),
	datab => \U_FSM|segundos_open\(0),
	datac => \U_FSM|segundos_open\(1),
	datad => \U_FSM|segundos_open\(2),
	combout => \U_FSM|LessThan1~0_combout\);

-- Location: LCCOMB_X23_Y19_N26
\U_FSM|process_0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|process_0~2_combout\ = (\U_DIV|out1~q\ & !\U_FSM|tick_prev~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DIV|out1~q\,
	datad => \U_FSM|tick_prev~q\,
	combout => \U_FSM|process_0~2_combout\);

-- Location: LCCOMB_X24_Y20_N4
\U_FSM|Selector9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~0_combout\ = (!\U_FSM|state.IDLE~q\ & ((!\sensor_puerta~input_o\) # (!\U_FSM|sensor_armado~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|sensor_armado~q\,
	datac => \sensor_puerta~input_o\,
	datad => \U_FSM|state.IDLE~q\,
	combout => \U_FSM|Selector9~0_combout\);

-- Location: LCCOMB_X24_Y20_N2
\U_FSM|Selector11~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector11~0_combout\ = (\U_FSM|state.ERR~q\) # ((\U_FSM|Selector9~0_combout\ & ((\U_FSM|admin_prev~q\) # (!\tecla_admin_s~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|admin_prev~q\,
	datab => \U_FSM|state.ERR~q\,
	datac => \U_FSM|Selector9~0_combout\,
	datad => \tecla_admin_s~combout\,
	combout => \U_FSM|Selector11~0_combout\);

-- Location: LCCOMB_X24_Y20_N18
\U_FSM|Selector11~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector11~1_combout\ = (\U_FSM|Selector11~0_combout\ & ((\U_FSM|process_0~1_combout\ & ((\U_FSM_CONFIG|acceso_ok~12_combout\))) # (!\U_FSM|process_0~1_combout\ & (\U_FSM|state.D_OPEN~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|process_0~1_combout\,
	datab => \U_FSM|Selector11~0_combout\,
	datac => \U_FSM|state.D_OPEN~q\,
	datad => \U_FSM_CONFIG|acceso_ok~12_combout\,
	combout => \U_FSM|Selector11~1_combout\);

-- Location: LCCOMB_X24_Y20_N26
\U_FSM|Selector11~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector11~2_combout\ = (\U_FSM|Selector11~1_combout\) # ((\U_FSM|state.D_OPEN~q\ & ((!\U_FSM|process_0~2_combout\) # (!\U_FSM|LessThan1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111101110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|LessThan1~0_combout\,
	datab => \U_FSM|process_0~2_combout\,
	datac => \U_FSM|state.D_OPEN~q\,
	datad => \U_FSM|Selector11~1_combout\,
	combout => \U_FSM|Selector11~2_combout\);

-- Location: FF_X24_Y20_N27
\U_FSM|state.D_OPEN\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector11~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|state.D_OPEN~q\);

-- Location: LCCOMB_X23_Y20_N12
\HEX1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~6_combout\ = (!\U_FSM|state.ALM~q\ & !\U_FSM|state.D_OPEN~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM|state.ALM~q\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX1~6_combout\);

-- Location: LCCOMB_X26_Y21_N16
\U_SHIFT|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|LessThan0~0_combout\ = (\U_TECLADO|key_latched\(3) & ((\U_TECLADO|key_latched\(1)) # (\U_TECLADO|key_latched\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|key_latched\(1),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(2),
	combout => \U_SHIFT|LessThan0~0_combout\);

-- Location: LCCOMB_X23_Y20_N28
\U_SHIFT|contador~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|contador~0_combout\ = (\HEX1~6_combout\ & (\U_TECLADO|tecla_valida~q\ & (!\U_SHIFT|LessThan0~0_combout\ & !\U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX1~6_combout\,
	datab => \U_TECLADO|tecla_valida~q\,
	datac => \U_SHIFT|LessThan0~0_combout\,
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_SHIFT|contador~0_combout\);

-- Location: LCCOMB_X23_Y20_N0
\U_SHIFT|contador~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|contador~1_combout\ = (\U_SHIFT|contador\(2)) # ((\U_SHIFT|contador\(0) & (\U_SHIFT|contador\(1) & \U_SHIFT|contador~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|contador\(0),
	datab => \U_SHIFT|contador\(1),
	datac => \U_SHIFT|contador\(2),
	datad => \U_SHIFT|contador~0_combout\,
	combout => \U_SHIFT|contador~1_combout\);

-- Location: FF_X23_Y20_N1
\U_SHIFT|contador[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|contador~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_clear_clave~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|contador\(2));

-- Location: LCCOMB_X23_Y20_N18
\U_SHIFT|reg_data[3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data[3]~1_combout\ = ((!\U_SHIFT|contador\(2) & \U_SHIFT|contador~0_combout\)) # (!\U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_SHIFT|contador\(2),
	datac => \U_FSM|clear_clave~q\,
	datad => \U_SHIFT|contador~0_combout\,
	combout => \U_SHIFT|reg_data[3]~1_combout\);

-- Location: FF_X23_Y20_N17
\U_SHIFT|contador[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|contador~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|contador\(0));

-- Location: LCCOMB_X23_Y20_N24
\U_FSM|process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|process_0~0_combout\ = (\U_TECLADO|key_latched\(1) & (!\U_SHIFT|contador\(0) & (!\U_SHIFT|contador\(1) & \U_SHIFT|contador\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_SHIFT|contador\(0),
	datac => \U_SHIFT|contador\(1),
	datad => \U_SHIFT|contador\(2),
	combout => \U_FSM|process_0~0_combout\);

-- Location: LCCOMB_X23_Y20_N2
\U_FSM|process_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|process_0~1_combout\ = (\U_TECLADO|tecla_valida~q\ & (\tecla_salir_s~0_combout\ & \U_FSM|process_0~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|tecla_valida~q\,
	datac => \tecla_salir_s~0_combout\,
	datad => \U_FSM|process_0~0_combout\,
	combout => \U_FSM|process_0~1_combout\);

-- Location: LCCOMB_X24_Y20_N16
\U_FSM|Selector9~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~1_combout\ = (\U_FSM|process_0~1_combout\ & ((\U_FSM|state.ERR~q\) # (\U_FSM|Selector9~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|process_0~1_combout\,
	datab => \U_FSM|state.ERR~q\,
	datac => \U_FSM|Selector9~0_combout\,
	combout => \U_FSM|Selector9~1_combout\);

-- Location: LCCOMB_X28_Y23_N18
\U_FSM|Selector9~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~8_combout\ = (\U_FSM|Selector9~4_combout\ & ((\U_FSM|Selector9~1_combout\) # ((\U_FSM|state.IDLE~q\) # (!\U_FSM|Selector9~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector9~1_combout\,
	datab => \U_FSM|Selector9~5_combout\,
	datac => \U_FSM|state.IDLE~q\,
	datad => \U_FSM|Selector9~4_combout\,
	combout => \U_FSM|Selector9~8_combout\);

-- Location: FF_X28_Y23_N19
\U_FSM|state.IDLE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector9~8_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|state.IDLE~q\);

-- Location: LCCOMB_X24_Y20_N10
\U_FSM|Selector8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector8~0_combout\ = (!\U_FSM|state.IDLE~q\ & (!\U_FSM|admin_prev~q\ & \tecla_admin_s~combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.IDLE~q\,
	datac => \U_FSM|admin_prev~q\,
	datad => \tecla_admin_s~combout\,
	combout => \U_FSM|Selector8~0_combout\);

-- Location: LCCOMB_X28_Y23_N30
\U_FSM|Selector9~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector9~7_combout\ = (\U_FSM|Selector9~2_combout\ & ((\U_FSM|state.ALM~q\ & (\U_FSM|LessThan2~0_combout\)) # (!\U_FSM|state.ALM~q\ & ((\U_FSM|LessThan1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector9~2_combout\,
	datab => \U_FSM|state.ALM~q\,
	datac => \U_FSM|LessThan2~0_combout\,
	datad => \U_FSM|LessThan1~0_combout\,
	combout => \U_FSM|Selector9~7_combout\);

-- Location: LCCOMB_X28_Y23_N28
\U_FSM|Selector13~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector13~0_combout\ = (!\U_FSM|Selector9~7_combout\ & (!\U_FSM|Selector9~1_combout\ & ((\U_FSM|state.IDLE~q\) # (\U_FSM|Selector9~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector9~7_combout\,
	datab => \U_FSM|state.IDLE~q\,
	datac => \U_FSM|Selector9~1_combout\,
	datad => \U_FSM|Selector9~5_combout\,
	combout => \U_FSM|Selector13~0_combout\);

-- Location: LCCOMB_X28_Y23_N26
\U_FSM|Selector13~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector13~1_combout\ = (!\U_FSM|Selector9~6_combout\ & ((\U_FSM|Selector13~0_combout\ & ((\U_FSM|state.CONFIG~q\))) # (!\U_FSM|Selector13~0_combout\ & (\U_FSM|Selector8~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector9~6_combout\,
	datab => \U_FSM|Selector8~0_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_FSM|Selector13~0_combout\,
	combout => \U_FSM|Selector13~1_combout\);

-- Location: FF_X28_Y23_N27
\U_FSM|state.CONFIG\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector13~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|state.CONFIG~q\);

-- Location: FF_X26_Y22_N9
\U_FSM_CONFIG|estado.EDIT_HORARIO\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector23~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\);

-- Location: LCCOMB_X26_Y22_N10
\U_FSM_CONFIG|Selector22~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector22~2_combout\ = (\U_TECLADO|key_latched\(0) & (\U_FSM_CONFIG|estado.ID_MODI~q\ & !\U_TECLADO|key_latched\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_TECLADO|key_latched\(2),
	combout => \U_FSM_CONFIG|Selector22~2_combout\);

-- Location: LCCOMB_X24_Y22_N4
\U_FSM_CONFIG|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux5~0_combout\ = (!\U_TECLADO|key_latched\(3) & (\U_TECLADO|tecla_valida~q\ & !\U_FSM_CONFIG|tecla_ant~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_TECLADO|tecla_valida~q\,
	datad => \U_FSM_CONFIG|tecla_ant~q\,
	combout => \U_FSM_CONFIG|Mux5~0_combout\);

-- Location: LCCOMB_X26_Y22_N6
\U_FSM_CONFIG|Mux32~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~3_combout\ = (\U_TECLADO|key_latched\(0) & (!\U_TECLADO|key_latched\(1) & (\U_TECLADO|key_latched\(3) & \U_TECLADO|key_latched\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_TECLADO|key_latched\(1),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(2),
	combout => \U_FSM_CONFIG|Mux32~3_combout\);

-- Location: LCCOMB_X26_Y22_N18
\U_FSM_CONFIG|Mux32~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~4_combout\ = (\U_TECLADO|key_latched\(0) & (\U_TECLADO|key_latched\(1) & (\U_TECLADO|key_latched\(3) & \U_TECLADO|key_latched\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_TECLADO|key_latched\(1),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(2),
	combout => \U_FSM_CONFIG|Mux32~4_combout\);

-- Location: LCCOMB_X26_Y22_N12
\U_FSM_CONFIG|Mux32~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~2_combout\ = (!\U_TECLADO|key_latched\(2) & (!\U_TECLADO|key_latched\(1) & (!\U_TECLADO|key_latched\(3) & \U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(2),
	datab => \U_TECLADO|key_latched\(1),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux32~2_combout\);

-- Location: LCCOMB_X26_Y22_N0
\U_FSM_CONFIG|Selector42~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector42~1_combout\ = (\U_FSM_CONFIG|pulso_tecla~0_combout\ & ((\U_FSM_CONFIG|estado.EDIT_CLAVE~q\) # ((\U_FSM_CONFIG|estado.ID_MODI~q\ & \U_FSM_CONFIG|Mux32~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datac => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datad => \U_FSM_CONFIG|Mux32~2_combout\,
	combout => \U_FSM_CONFIG|Selector42~1_combout\);

-- Location: LCCOMB_X27_Y19_N8
\U_FSM_CONFIG|Mux32~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~1_combout\ = (!\U_TECLADO|key_latched\(0) & (\U_TECLADO|key_latched\(3) & (\U_TECLADO|key_latched\(2) & !\U_TECLADO|key_latched\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_TECLADO|key_latched\(1),
	combout => \U_FSM_CONFIG|Mux32~1_combout\);

-- Location: LCCOMB_X30_Y22_N20
\U_FSM_CONFIG|Selector42~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector42~0_combout\ = (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM_CONFIG|estado.EDIT_CLAVE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|Mux32~1_combout\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	combout => \U_FSM_CONFIG|Selector42~0_combout\);

-- Location: LCCOMB_X30_Y22_N2
\U_FSM_CONFIG|digitos~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|digitos~1_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & (!\U_FSM_CONFIG|digitos\(0) & \U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|Mux32~1_combout\,
	datac => \U_FSM_CONFIG|digitos\(0),
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_FSM_CONFIG|digitos~1_combout\);

-- Location: LCCOMB_X26_Y22_N14
\U_FSM_CONFIG|clave_temp[15]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp[15]~21_combout\ = (\U_FSM_CONFIG|tecla_ant~q\) # (((!\U_FSM_CONFIG|Mux32~2_combout\) # (!\U_TECLADO|tecla_valida~q\)) # (!\U_FSM_CONFIG|estado.ID_MODI~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|tecla_ant~q\,
	datab => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datac => \U_TECLADO|tecla_valida~q\,
	datad => \U_FSM_CONFIG|Mux32~2_combout\,
	combout => \U_FSM_CONFIG|clave_temp[15]~21_combout\);

-- Location: LCCOMB_X27_Y22_N18
\U_FSM_CONFIG|clave_temp[15]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp[15]~3_combout\ = (\U_FSM_CONFIG|digitos\(2)) # ((\U_TECLADO|key_latched\(3) & ((\U_TECLADO|key_latched\(2)) # (\U_TECLADO|key_latched\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(3),
	datab => \U_TECLADO|key_latched\(2),
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_FSM_CONFIG|digitos\(2),
	combout => \U_FSM_CONFIG|clave_temp[15]~3_combout\);

-- Location: LCCOMB_X27_Y22_N0
\U_FSM_CONFIG|clave_temp[15]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp[15]~4_combout\ = (((!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM_CONFIG|clave_temp[15]~3_combout\)) # (!\U_FSM_CONFIG|pulso_tecla~0_combout\)) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_FSM_CONFIG|clave_temp[15]~3_combout\,
	combout => \U_FSM_CONFIG|clave_temp[15]~4_combout\);

-- Location: LCCOMB_X27_Y22_N10
\U_FSM_CONFIG|clave_temp[15]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp[15]~5_combout\ = ((!\U_FSM_CONFIG|clave_temp[15]~4_combout\) # (!\U_FSM|state.CONFIG~q\)) # (!\U_FSM_CONFIG|clave_temp[15]~21_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|clave_temp[15]~21_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_FSM_CONFIG|clave_temp[15]~4_combout\,
	combout => \U_FSM_CONFIG|clave_temp[15]~5_combout\);

-- Location: FF_X30_Y22_N3
\U_FSM_CONFIG|digitos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|digitos~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|digitos\(0));

-- Location: LCCOMB_X30_Y22_N24
\U_FSM_CONFIG|digitos~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|digitos~0_combout\ = (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|Selector42~0_combout\ & (\U_FSM_CONFIG|digitos\(0) $ (\U_FSM_CONFIG|digitos\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \U_FSM_CONFIG|digitos\(0),
	datac => \U_FSM_CONFIG|digitos\(1),
	datad => \U_FSM_CONFIG|Selector42~0_combout\,
	combout => \U_FSM_CONFIG|digitos~0_combout\);

-- Location: FF_X30_Y22_N25
\U_FSM_CONFIG|digitos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|digitos~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|digitos\(1));

-- Location: LCCOMB_X30_Y22_N18
\U_FSM_CONFIG|Selector42~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector42~2_combout\ = (\U_FSM_CONFIG|Selector42~1_combout\ & (\U_FSM_CONFIG|digitos\(1) & (!\U_SHIFT|LessThan0~0_combout\ & \U_FSM_CONFIG|digitos\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector42~1_combout\,
	datab => \U_FSM_CONFIG|digitos\(1),
	datac => \U_SHIFT|LessThan0~0_combout\,
	datad => \U_FSM_CONFIG|digitos\(0),
	combout => \U_FSM_CONFIG|Selector42~2_combout\);

-- Location: LCCOMB_X30_Y22_N28
\U_FSM_CONFIG|Selector42~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector42~3_combout\ = (\U_FSM_CONFIG|Selector42~0_combout\ & (((\U_FSM_CONFIG|digitos\(2)) # (\U_FSM_CONFIG|Selector42~2_combout\)))) # (!\U_FSM_CONFIG|Selector42~0_combout\ & (!\U_FSM_CONFIG|Selector42~1_combout\ & 
-- (\U_FSM_CONFIG|digitos\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector42~1_combout\,
	datab => \U_FSM_CONFIG|Selector42~0_combout\,
	datac => \U_FSM_CONFIG|digitos\(2),
	datad => \U_FSM_CONFIG|Selector42~2_combout\,
	combout => \U_FSM_CONFIG|Selector42~3_combout\);

-- Location: FF_X30_Y22_N29
\U_FSM_CONFIG|digitos[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector42~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|digitos\(2));

-- Location: LCCOMB_X30_Y22_N16
\U_FSM_CONFIG|Selector22~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector22~0_combout\ = (((\U_FSM_CONFIG|digitos\(0)) # (\U_FSM_CONFIG|digitos\(1))) # (!\U_FSM_CONFIG|digitos\(2))) # (!\U_FSM_CONFIG|Mux32~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~4_combout\,
	datab => \U_FSM_CONFIG|digitos\(2),
	datac => \U_FSM_CONFIG|digitos\(0),
	datad => \U_FSM_CONFIG|digitos\(1),
	combout => \U_FSM_CONFIG|Selector22~0_combout\);

-- Location: LCCOMB_X26_Y22_N20
\U_FSM_CONFIG|Selector22~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector22~1_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (((!\U_FSM_CONFIG|Mux32~3_combout\ & \U_FSM_CONFIG|Selector22~0_combout\)) # (!\U_FSM_CONFIG|pulso_tecla~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~3_combout\,
	datab => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|Selector22~0_combout\,
	combout => \U_FSM_CONFIG|Selector22~1_combout\);

-- Location: LCCOMB_X26_Y22_N22
\U_FSM_CONFIG|Selector22~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector22~3_combout\ = (\U_FSM_CONFIG|Selector22~1_combout\) # ((\U_FSM_CONFIG|Selector22~2_combout\ & (!\U_TECLADO|key_latched\(1) & \U_FSM_CONFIG|Mux5~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector22~2_combout\,
	datab => \U_TECLADO|key_latched\(1),
	datac => \U_FSM_CONFIG|Mux5~0_combout\,
	datad => \U_FSM_CONFIG|Selector22~1_combout\,
	combout => \U_FSM_CONFIG|Selector22~3_combout\);

-- Location: FF_X26_Y22_N23
\U_FSM_CONFIG|estado.EDIT_CLAVE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector22~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\);

-- Location: LCCOMB_X26_Y22_N4
\U_FSM_CONFIG|Selector21~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector21~3_combout\ = (\U_FSM_CONFIG|Mux32~3_combout\ & ((\U_FSM_CONFIG|estado.EDIT_HORARIO~q\) # (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|Mux32~3_combout\,
	combout => \U_FSM_CONFIG|Selector21~3_combout\);

-- Location: LCCOMB_X30_Y22_N30
\U_FSM_CONFIG|Selector24~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector24~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (!\U_FSM_CONFIG|digitos\(0) & (!\U_FSM_CONFIG|digitos\(1) & \U_FSM_CONFIG|digitos\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|digitos\(0),
	datac => \U_FSM_CONFIG|digitos\(1),
	datad => \U_FSM_CONFIG|digitos\(2),
	combout => \U_FSM_CONFIG|Selector24~0_combout\);

-- Location: LCCOMB_X26_Y22_N30
\U_FSM_CONFIG|Selector24~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector24~1_combout\ = (\U_FSM_CONFIG|pulso_tecla~0_combout\ & (\U_FSM_CONFIG|Mux32~4_combout\ & ((\U_FSM_CONFIG|Selector24~0_combout\) # (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector24~0_combout\,
	datab => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datac => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datad => \U_FSM_CONFIG|Mux32~4_combout\,
	combout => \U_FSM_CONFIG|Selector24~1_combout\);

-- Location: FF_X26_Y22_N31
\U_FSM_CONFIG|estado.ACTUALIZAR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector24~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|estado.ACTUALIZAR~q\);

-- Location: LCCOMB_X26_Y21_N6
\U_FSM_CONFIG|Selector12~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector12~1_combout\ = (\U_TECLADO|key_latched\(3) & \U_FSM_CONFIG|Selector23~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_FSM_CONFIG|Selector23~2_combout\,
	combout => \U_FSM_CONFIG|Selector12~1_combout\);

-- Location: LCCOMB_X26_Y22_N28
\U_FSM_CONFIG|Selector25~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector25~0_combout\ = (\U_FSM_CONFIG|estado.ACTUALIZAR~q\) # ((\U_FSM_CONFIG|Selector12~1_combout\) # ((!\U_FSM_CONFIG|pulso_tecla~0_combout\ & \U_FSM_CONFIG|estado.MOSTRAR~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.ACTUALIZAR~q\,
	datab => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datac => \U_FSM_CONFIG|estado.MOSTRAR~q\,
	datad => \U_FSM_CONFIG|Selector12~1_combout\,
	combout => \U_FSM_CONFIG|Selector25~0_combout\);

-- Location: FF_X26_Y22_N29
\U_FSM_CONFIG|estado.MOSTRAR\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector25~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|estado.MOSTRAR~q\);

-- Location: LCCOMB_X26_Y21_N26
\U_FSM_CONFIG|estado~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|estado~11_combout\ = (\U_FSM_CONFIG|estado.MOSTRAR~q\) # ((!\U_TECLADO|key_latched\(1) & (\U_FSM_CONFIG|estado.ID_MODI~q\ & \tecla_salir_s~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_FSM_CONFIG|estado.MOSTRAR~q\,
	datac => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \tecla_salir_s~0_combout\,
	combout => \U_FSM_CONFIG|estado~11_combout\);

-- Location: LCCOMB_X29_Y22_N16
\U_FSM_CONFIG|usuario_sel[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuario_sel[1]~0_combout\ = (!\U_TECLADO|key_latched\(1) & !\U_TECLADO|key_latched\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|usuario_sel[1]~0_combout\);

-- Location: LCCOMB_X24_Y22_N0
\U_FSM_CONFIG|estado~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|estado~10_combout\ = (!\U_FSM_CONFIG|estado.ID_USER~q\ & ((\U_TECLADO|key_latched\(2) $ (\U_FSM_CONFIG|usuario_sel[1]~0_combout\)) # (!\U_FSM_CONFIG|Mux5~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.ID_USER~q\,
	datab => \U_FSM_CONFIG|Mux5~0_combout\,
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	combout => \U_FSM_CONFIG|estado~10_combout\);

-- Location: LCCOMB_X24_Y22_N16
\U_FSM_CONFIG|estado~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|estado~12_combout\ = (\U_FSM|state.CONFIG~q\ & (!\U_FSM_CONFIG|estado~10_combout\ & ((!\U_FSM_CONFIG|estado~11_combout\) # (!\U_FSM_CONFIG|pulso_tecla~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datac => \U_FSM_CONFIG|estado~11_combout\,
	datad => \U_FSM_CONFIG|estado~10_combout\,
	combout => \U_FSM_CONFIG|estado~12_combout\);

-- Location: FF_X24_Y22_N17
\U_FSM_CONFIG|estado.ID_USER\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|estado~12_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|estado.ID_USER~q\);

-- Location: LCCOMB_X24_Y22_N30
\U_FSM_CONFIG|Selector21~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector21~4_combout\ = (!\U_FSM_CONFIG|estado.ID_USER~q\ & (!\U_TECLADO|key_latched\(3) & (\U_TECLADO|key_latched\(2) $ (!\U_FSM_CONFIG|usuario_sel[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.ID_USER~q\,
	datab => \U_TECLADO|key_latched\(2),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	combout => \U_FSM_CONFIG|Selector21~4_combout\);

-- Location: LCCOMB_X27_Y22_N6
\U_FSM_CONFIG|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux0~0_combout\ = (\U_TECLADO|key_latched\(1) & \U_TECLADO|key_latched\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux0~0_combout\);

-- Location: LCCOMB_X26_Y22_N26
\U_FSM_CONFIG|Selector21~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector21~0_combout\ = (!\U_TECLADO|key_latched\(3) & ((\U_TECLADO|key_latched\(2)) # ((\U_FSM_CONFIG|Mux0~0_combout\) # (!\U_FSM_CONFIG|estado.ID_USER~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(2),
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_FSM_CONFIG|estado.ID_USER~q\,
	datad => \U_FSM_CONFIG|Mux0~0_combout\,
	combout => \U_FSM_CONFIG|Selector21~0_combout\);

-- Location: LCCOMB_X27_Y19_N6
\U_FSM_CONFIG|Selector21~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector21~1_combout\ = (\U_TECLADO|key_latched\(1) & (((\U_TECLADO|key_latched\(2))))) # (!\U_TECLADO|key_latched\(1) & (((\U_TECLADO|key_latched\(3) & !\U_TECLADO|key_latched\(2))) # (!\U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_TECLADO|key_latched\(1),
	combout => \U_FSM_CONFIG|Selector21~1_combout\);

-- Location: LCCOMB_X26_Y22_N24
\U_FSM_CONFIG|Selector21~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector21~2_combout\ = (\U_FSM_CONFIG|estado.ID_MODI~q\ & ((\U_FSM_CONFIG|Selector21~0_combout\) # ((\U_FSM_CONFIG|Selector21~1_combout\) # (!\U_FSM_CONFIG|pulso_tecla~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector21~0_combout\,
	datab => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datac => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datad => \U_FSM_CONFIG|Selector21~1_combout\,
	combout => \U_FSM_CONFIG|Selector21~2_combout\);

-- Location: LCCOMB_X26_Y22_N16
\U_FSM_CONFIG|Selector21~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector21~5_combout\ = (\U_FSM_CONFIG|Selector21~2_combout\) # ((\U_FSM_CONFIG|pulso_tecla~0_combout\ & ((\U_FSM_CONFIG|Selector21~3_combout\) # (\U_FSM_CONFIG|Selector21~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datab => \U_FSM_CONFIG|Selector21~3_combout\,
	datac => \U_FSM_CONFIG|Selector21~4_combout\,
	datad => \U_FSM_CONFIG|Selector21~2_combout\,
	combout => \U_FSM_CONFIG|Selector21~5_combout\);

-- Location: FF_X26_Y22_N17
\U_FSM_CONFIG|estado.ID_MODI\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector21~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|estado.ID_MODI~q\);

-- Location: LCCOMB_X26_Y21_N2
\U_FSM_CONFIG|Selector23~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector23~2_combout\ = (!\U_TECLADO|key_latched\(2) & (\U_TECLADO|key_latched\(1) & (\U_FSM_CONFIG|estado.ID_MODI~q\ & \U_FSM_CONFIG|pulso_tecla~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(2),
	datab => \U_TECLADO|key_latched\(1),
	datac => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	combout => \U_FSM_CONFIG|Selector23~2_combout\);

-- Location: LCCOMB_X27_Y19_N10
\U_FSM_CONFIG|usuarios_on[0]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[0]~3_combout\ = (\U_FSM_CONFIG|Selector23~2_combout\ & (\U_TECLADO|key_latched\(3) & (!\Reset~input_o\ & \U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector23~2_combout\,
	datab => \U_TECLADO|key_latched\(3),
	datac => \Reset~input_o\,
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_FSM_CONFIG|usuarios_on[0]~3_combout\);

-- Location: LCCOMB_X24_Y22_N14
\U_FSM_CONFIG|usuario_sel[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuario_sel[1]~1_combout\ = (\U_TECLADO|tecla_valida~q\ & (!\U_TECLADO|key_latched\(3) & (!\U_FSM_CONFIG|tecla_ant~q\ & !\U_FSM_CONFIG|estado.ID_USER~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|tecla_valida~q\,
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_FSM_CONFIG|tecla_ant~q\,
	datad => \U_FSM_CONFIG|estado.ID_USER~q\,
	combout => \U_FSM_CONFIG|usuario_sel[1]~1_combout\);

-- Location: LCCOMB_X24_Y22_N28
\U_FSM_CONFIG|usuario_sel[1]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuario_sel[1]~2_combout\ = (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & (\U_TECLADO|key_latched\(2) $ (!\U_FSM_CONFIG|usuario_sel[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \U_FSM_CONFIG|usuario_sel[1]~1_combout\,
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	combout => \U_FSM_CONFIG|usuario_sel[1]~2_combout\);

-- Location: FF_X27_Y22_N7
\U_FSM_CONFIG|usuario_sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Mux0~0_combout\,
	asdata => VCC,
	clrn => \ALT_INV_Reset~input_o\,
	sload => \U_TECLADO|key_latched\(2),
	ena => \U_FSM_CONFIG|usuario_sel[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|usuario_sel\(1));

-- Location: LCCOMB_X27_Y22_N20
\U_FSM_CONFIG|usuario_sel[0]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuario_sel[0]~feeder_combout\ = \tecla_admin_s~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \tecla_admin_s~0_combout\,
	combout => \U_FSM_CONFIG|usuario_sel[0]~feeder_combout\);

-- Location: FF_X27_Y22_N21
\U_FSM_CONFIG|usuario_sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|usuario_sel[0]~feeder_combout\,
	asdata => VCC,
	clrn => \ALT_INV_Reset~input_o\,
	sload => \U_TECLADO|key_latched\(2),
	ena => \U_FSM_CONFIG|usuario_sel[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|usuario_sel\(0));

-- Location: LCCOMB_X26_Y21_N8
\U_FSM_CONFIG|usuarios_on[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[1]~1_combout\ = (!\Reset~input_o\ & (\U_TECLADO|key_latched\(0) & (\U_FSM|state.CONFIG~q\ & \U_FSM_CONFIG|Selector12~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Reset~input_o\,
	datab => \U_TECLADO|key_latched\(0),
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_FSM_CONFIG|Selector12~1_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[1]~1_combout\);

-- Location: LCCOMB_X28_Y19_N14
\U_FSM_CONFIG|usuarios_on[3]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[3]~2_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & ((\U_FSM_CONFIG|usuario_sel\(0) & ((\U_FSM_CONFIG|usuarios_on[1]~1_combout\))) # (!\U_FSM_CONFIG|usuario_sel\(0) & (!\U_FSM_CONFIG|usuarios_on\(3))))) # 
-- (!\U_FSM_CONFIG|usuario_sel\(1) & (((!\U_FSM_CONFIG|usuarios_on\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(1),
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_FSM_CONFIG|usuarios_on\(3),
	datad => \U_FSM_CONFIG|usuarios_on[1]~1_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[3]~2_combout\);

-- Location: LCCOMB_X27_Y19_N28
\U_FSM_CONFIG|usuarios_on[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[0]~0_combout\ = (\U_TECLADO|key_latched\(1) & (!\U_TECLADO|key_latched\(2) & \U_TECLADO|key_latched\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_TECLADO|key_latched\(3),
	combout => \U_FSM_CONFIG|usuarios_on[0]~0_combout\);

-- Location: LCCOMB_X28_Y19_N26
\U_FSM_CONFIG|usuarios_on[3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[3]~4_combout\ = (\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (((!\U_FSM_CONFIG|usuarios_on[0]~0_combout\)) # (!\U_FSM_CONFIG|usuarios_on[3]~2_combout\))) # (!\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (\U_FSM_CONFIG|usuarios_on\(3) 
-- & ((!\U_FSM_CONFIG|usuarios_on[0]~0_combout\) # (!\U_FSM_CONFIG|usuarios_on[3]~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on[0]~3_combout\,
	datab => \U_FSM_CONFIG|usuarios_on[3]~2_combout\,
	datac => \U_FSM_CONFIG|usuarios_on\(3),
	datad => \U_FSM_CONFIG|usuarios_on[0]~0_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[3]~4_combout\);

-- Location: FF_X28_Y19_N27
\U_FSM_CONFIG|usuarios_on[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|usuarios_on[3]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|usuarios_on\(3));

-- Location: LCCOMB_X32_Y20_N26
\U_SHIFT|reg_data~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~8_combout\ = (\U_FSM|clear_clave~q\ & \U_SHIFT|reg_data\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|clear_clave~q\,
	datac => \U_SHIFT|reg_data\(3),
	combout => \U_SHIFT|reg_data~8_combout\);

-- Location: FF_X32_Y20_N27
\U_SHIFT|reg_data[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~8_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(7));

-- Location: LCCOMB_X32_Y20_N16
\U_SHIFT|reg_data~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~3_combout\ = (\U_FSM|clear_clave~q\ & \U_TECLADO|key_latched\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM|clear_clave~q\,
	datad => \U_TECLADO|key_latched\(2),
	combout => \U_SHIFT|reg_data~3_combout\);

-- Location: FF_X32_Y20_N17
\U_SHIFT|reg_data[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(2));

-- Location: LCCOMB_X32_Y20_N28
\U_SHIFT|reg_data~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~7_combout\ = (\U_FSM|clear_clave~q\ & \U_SHIFT|reg_data\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM|clear_clave~q\,
	datad => \U_SHIFT|reg_data\(2),
	combout => \U_SHIFT|reg_data~7_combout\);

-- Location: FF_X32_Y20_N29
\U_SHIFT|reg_data[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~7_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(6));

-- Location: LCCOMB_X30_Y19_N18
\U_FSM_CONFIG|clave_temp~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~7_combout\ = (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_TECLADO|key_latched\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~1_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_TECLADO|key_latched\(2),
	combout => \U_FSM_CONFIG|clave_temp~7_combout\);

-- Location: FF_X30_Y19_N19
\U_FSM_CONFIG|clave_temp[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~7_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(2));

-- Location: LCCOMB_X30_Y19_N10
\U_FSM_CONFIG|clave_temp~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~11_combout\ = (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~1_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|clave_temp\(2),
	combout => \U_FSM_CONFIG|clave_temp~11_combout\);

-- Location: FF_X30_Y19_N11
\U_FSM_CONFIG|clave_temp[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~11_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(6));

-- Location: LCCOMB_X27_Y22_N4
\U_FSM_CONFIG|ram_claves[3][15]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][15]~0_combout\ = (!\Reset~input_o\ & (\U_FSM_CONFIG|pulso_tecla~0_combout\ & (\U_FSM|state.CONFIG~q\ & \U_FSM_CONFIG|Mux32~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Reset~input_o\,
	datab => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_FSM_CONFIG|Mux32~4_combout\,
	combout => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\);

-- Location: LCCOMB_X29_Y22_N30
\U_FSM_CONFIG|ram_claves[3][15]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][15]~1_combout\ = (\U_FSM_CONFIG|Selector24~0_combout\ & (\U_FSM_CONFIG|usuario_sel\(1) & (\U_FSM_CONFIG|usuario_sel\(0) & \U_FSM_CONFIG|ram_claves[3][15]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector24~0_combout\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|usuario_sel\(0),
	datad => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	combout => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\);

-- Location: FF_X29_Y19_N13
\U_FSM_CONFIG|ram_claves[3][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(6),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][6]~q\);

-- Location: LCCOMB_X30_Y22_N8
\U_FSM_CONFIG|clave_temp~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~8_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_TECLADO|key_latched\(3) & \U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|Mux32~1_combout\,
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_FSM_CONFIG|clave_temp~8_combout\);

-- Location: FF_X30_Y22_N9
\U_FSM_CONFIG|clave_temp[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~8_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(3));

-- Location: LCCOMB_X30_Y22_N4
\U_FSM_CONFIG|clave_temp~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~12_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM_CONFIG|clave_temp\(3) & (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|clave_temp\(3),
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_FSM_CONFIG|clave_temp~12_combout\);

-- Location: FF_X30_Y22_N5
\U_FSM_CONFIG|clave_temp[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~12_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(7));

-- Location: LCCOMB_X30_Y19_N2
\U_FSM_CONFIG|ram_claves[3][7]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][7]~8_combout\ = !\U_FSM_CONFIG|clave_temp\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|clave_temp\(7),
	combout => \U_FSM_CONFIG|ram_claves[3][7]~8_combout\);

-- Location: LCCOMB_X29_Y19_N10
\U_FSM_CONFIG|ram_claves[3][7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][7]~feeder_combout\ = \U_FSM_CONFIG|ram_claves[3][7]~8_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|ram_claves[3][7]~8_combout\,
	combout => \U_FSM_CONFIG|ram_claves[3][7]~feeder_combout\);

-- Location: FF_X29_Y19_N11
\U_FSM_CONFIG|ram_claves[3][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][7]~feeder_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][7]~q\);

-- Location: LCCOMB_X29_Y19_N12
\U_FSM_CONFIG|acceso_ok~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~3_combout\ = (\U_SHIFT|reg_data\(7) & (!\U_FSM_CONFIG|ram_claves[3][7]~q\ & (\U_SHIFT|reg_data\(6) $ (!\U_FSM_CONFIG|ram_claves[3][6]~q\)))) # (!\U_SHIFT|reg_data\(7) & (\U_FSM_CONFIG|ram_claves[3][7]~q\ & (\U_SHIFT|reg_data\(6) $ 
-- (!\U_FSM_CONFIG|ram_claves[3][6]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(7),
	datab => \U_SHIFT|reg_data\(6),
	datac => \U_FSM_CONFIG|ram_claves[3][6]~q\,
	datad => \U_FSM_CONFIG|ram_claves[3][7]~q\,
	combout => \U_FSM_CONFIG|acceso_ok~3_combout\);

-- Location: LCCOMB_X30_Y20_N6
\U_SHIFT|reg_data~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~2_combout\ = (\U_TECLADO|key_latched\(1) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~2_combout\);

-- Location: FF_X30_Y20_N7
\U_SHIFT|reg_data[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(1));

-- Location: LCCOMB_X30_Y20_N2
\U_SHIFT|reg_data~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~6_combout\ = (\U_SHIFT|reg_data\(1) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_SHIFT|reg_data\(1),
	datad => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~6_combout\);

-- Location: FF_X30_Y20_N3
\U_SHIFT|reg_data[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(5));

-- Location: LCCOMB_X30_Y20_N20
\U_SHIFT|reg_data~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~0_combout\ = (\U_FSM|clear_clave~q\ & \U_TECLADO|key_latched\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM|clear_clave~q\,
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_SHIFT|reg_data~0_combout\);

-- Location: FF_X30_Y20_N21
\U_SHIFT|reg_data[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(0));

-- Location: LCCOMB_X30_Y20_N12
\U_SHIFT|reg_data~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~5_combout\ = (\U_SHIFT|reg_data\(0) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(0),
	datad => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~5_combout\);

-- Location: FF_X30_Y20_N13
\U_SHIFT|reg_data[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(4));

-- Location: LCCOMB_X30_Y22_N26
\U_FSM_CONFIG|clave_temp~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~6_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_TECLADO|key_latched\(1) & \U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|Mux32~1_combout\,
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_FSM_CONFIG|clave_temp~6_combout\);

-- Location: FF_X30_Y22_N27
\U_FSM_CONFIG|clave_temp[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(1));

-- Location: LCCOMB_X30_Y22_N10
\U_FSM_CONFIG|clave_temp~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~10_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_FSM_CONFIG|clave_temp\(1) & \U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|Mux32~1_combout\,
	datac => \U_FSM_CONFIG|clave_temp\(1),
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_FSM_CONFIG|clave_temp~10_combout\);

-- Location: FF_X30_Y22_N11
\U_FSM_CONFIG|clave_temp[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~10_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(5));

-- Location: FF_X29_Y19_N1
\U_FSM_CONFIG|ram_claves[3][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(5),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][5]~q\);

-- Location: LCCOMB_X30_Y19_N4
\U_FSM_CONFIG|clave_temp~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~2_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM|state.CONFIG~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|clave_temp~2_combout\);

-- Location: FF_X30_Y19_N5
\U_FSM_CONFIG|clave_temp[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(0));

-- Location: LCCOMB_X30_Y19_N28
\U_FSM_CONFIG|clave_temp~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~9_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM|state.CONFIG~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM_CONFIG|clave_temp\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_FSM_CONFIG|clave_temp\(0),
	combout => \U_FSM_CONFIG|clave_temp~9_combout\);

-- Location: FF_X30_Y19_N29
\U_FSM_CONFIG|clave_temp[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~9_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(4));

-- Location: LCCOMB_X29_Y19_N18
\U_FSM_CONFIG|ram_claves[3][4]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][4]~7_combout\ = !\U_FSM_CONFIG|clave_temp\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(4),
	combout => \U_FSM_CONFIG|ram_claves[3][4]~7_combout\);

-- Location: FF_X29_Y19_N19
\U_FSM_CONFIG|ram_claves[3][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][4]~7_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][4]~q\);

-- Location: LCCOMB_X29_Y19_N0
\U_FSM_CONFIG|acceso_ok~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~2_combout\ = (\U_SHIFT|reg_data\(5) & (\U_FSM_CONFIG|ram_claves[3][5]~q\ & (\U_SHIFT|reg_data\(4) $ (\U_FSM_CONFIG|ram_claves[3][4]~q\)))) # (!\U_SHIFT|reg_data\(5) & (!\U_FSM_CONFIG|ram_claves[3][5]~q\ & (\U_SHIFT|reg_data\(4) $ 
-- (\U_FSM_CONFIG|ram_claves[3][4]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(5),
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_FSM_CONFIG|ram_claves[3][5]~q\,
	datad => \U_FSM_CONFIG|ram_claves[3][4]~q\,
	combout => \U_FSM_CONFIG|acceso_ok~2_combout\);

-- Location: FF_X29_Y19_N5
\U_FSM_CONFIG|ram_claves[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(2),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][2]~q\);

-- Location: LCCOMB_X29_Y19_N2
\U_FSM_CONFIG|ram_claves[3][3]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][3]~6_combout\ = !\U_FSM_CONFIG|clave_temp\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(3),
	combout => \U_FSM_CONFIG|ram_claves[3][3]~6_combout\);

-- Location: FF_X29_Y19_N3
\U_FSM_CONFIG|ram_claves[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][3]~6_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][3]~q\);

-- Location: LCCOMB_X29_Y19_N4
\U_FSM_CONFIG|acceso_ok~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~1_combout\ = (\U_SHIFT|reg_data\(2) & (\U_FSM_CONFIG|ram_claves[3][2]~q\ & (\U_SHIFT|reg_data\(3) $ (\U_FSM_CONFIG|ram_claves[3][3]~q\)))) # (!\U_SHIFT|reg_data\(2) & (!\U_FSM_CONFIG|ram_claves[3][2]~q\ & (\U_SHIFT|reg_data\(3) $ 
-- (\U_FSM_CONFIG|ram_claves[3][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(2),
	datab => \U_SHIFT|reg_data\(3),
	datac => \U_FSM_CONFIG|ram_claves[3][2]~q\,
	datad => \U_FSM_CONFIG|ram_claves[3][3]~q\,
	combout => \U_FSM_CONFIG|acceso_ok~1_combout\);

-- Location: LCCOMB_X29_Y19_N14
\U_FSM_CONFIG|ram_claves[3][0]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][0]~5_combout\ = !\U_FSM_CONFIG|clave_temp\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|clave_temp\(0),
	combout => \U_FSM_CONFIG|ram_claves[3][0]~5_combout\);

-- Location: FF_X29_Y19_N15
\U_FSM_CONFIG|ram_claves[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][0]~5_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][0]~q\);

-- Location: FF_X29_Y19_N25
\U_FSM_CONFIG|ram_claves[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(1),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][1]~q\);

-- Location: LCCOMB_X29_Y19_N24
\U_FSM_CONFIG|acceso_ok~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~0_combout\ = (\U_SHIFT|reg_data\(1) & (\U_FSM_CONFIG|ram_claves[3][1]~q\ & (\U_FSM_CONFIG|ram_claves[3][0]~q\ $ (\U_SHIFT|reg_data\(0))))) # (!\U_SHIFT|reg_data\(1) & (!\U_FSM_CONFIG|ram_claves[3][1]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[3][0]~q\ $ (\U_SHIFT|reg_data\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(1),
	datab => \U_FSM_CONFIG|ram_claves[3][0]~q\,
	datac => \U_FSM_CONFIG|ram_claves[3][1]~q\,
	datad => \U_SHIFT|reg_data\(0),
	combout => \U_FSM_CONFIG|acceso_ok~0_combout\);

-- Location: LCCOMB_X29_Y19_N8
\U_FSM_CONFIG|acceso_ok~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~4_combout\ = (\U_FSM_CONFIG|acceso_ok~3_combout\ & (\U_FSM_CONFIG|acceso_ok~2_combout\ & (\U_FSM_CONFIG|acceso_ok~1_combout\ & \U_FSM_CONFIG|acceso_ok~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|acceso_ok~3_combout\,
	datab => \U_FSM_CONFIG|acceso_ok~2_combout\,
	datac => \U_FSM_CONFIG|acceso_ok~1_combout\,
	datad => \U_FSM_CONFIG|acceso_ok~0_combout\,
	combout => \U_FSM_CONFIG|acceso_ok~4_combout\);

-- Location: LCCOMB_X30_Y19_N8
\U_FSM_CONFIG|clave_temp~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~16_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM|state.CONFIG~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM_CONFIG|clave_temp\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_FSM_CONFIG|clave_temp\(7),
	combout => \U_FSM_CONFIG|clave_temp~16_combout\);

-- Location: FF_X30_Y19_N9
\U_FSM_CONFIG|clave_temp[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~16_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(11));

-- Location: LCCOMB_X31_Y19_N28
\U_FSM_CONFIG|ram_claves[3][11]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][11]~10_combout\ = !\U_FSM_CONFIG|clave_temp\(11)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|clave_temp\(11),
	combout => \U_FSM_CONFIG|ram_claves[3][11]~10_combout\);

-- Location: FF_X31_Y19_N29
\U_FSM_CONFIG|ram_claves[3][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][11]~10_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][11]~q\);

-- Location: LCCOMB_X32_Y20_N0
\U_SHIFT|reg_data~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~11_combout\ = (\U_SHIFT|reg_data\(6) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(6),
	datac => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~11_combout\);

-- Location: FF_X32_Y20_N1
\U_SHIFT|reg_data[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~11_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(10));

-- Location: LCCOMB_X30_Y19_N6
\U_FSM_CONFIG|clave_temp~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~15_combout\ = (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~1_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|clave_temp\(6),
	combout => \U_FSM_CONFIG|clave_temp~15_combout\);

-- Location: FF_X30_Y19_N7
\U_FSM_CONFIG|clave_temp[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~15_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(10));

-- Location: FF_X31_Y19_N31
\U_FSM_CONFIG|ram_claves[3][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(10),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][10]~q\);

-- Location: LCCOMB_X32_Y20_N6
\U_SHIFT|reg_data~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~12_combout\ = (\U_FSM|clear_clave~q\ & \U_SHIFT|reg_data\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM|clear_clave~q\,
	datad => \U_SHIFT|reg_data\(7),
	combout => \U_SHIFT|reg_data~12_combout\);

-- Location: FF_X32_Y20_N7
\U_SHIFT|reg_data[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~12_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(11));

-- Location: LCCOMB_X31_Y19_N30
\U_FSM_CONFIG|acceso_ok~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~6_combout\ = (\U_FSM_CONFIG|ram_claves[3][11]~q\ & (!\U_SHIFT|reg_data\(11) & (\U_SHIFT|reg_data\(10) $ (!\U_FSM_CONFIG|ram_claves[3][10]~q\)))) # (!\U_FSM_CONFIG|ram_claves[3][11]~q\ & (\U_SHIFT|reg_data\(11) & 
-- (\U_SHIFT|reg_data\(10) $ (!\U_FSM_CONFIG|ram_claves[3][10]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[3][11]~q\,
	datab => \U_SHIFT|reg_data\(10),
	datac => \U_FSM_CONFIG|ram_claves[3][10]~q\,
	datad => \U_SHIFT|reg_data\(11),
	combout => \U_FSM_CONFIG|acceso_ok~6_combout\);

-- Location: LCCOMB_X30_Y20_N16
\U_SHIFT|reg_data~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~9_combout\ = (\U_SHIFT|reg_data\(4) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_SHIFT|reg_data\(4),
	datad => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~9_combout\);

-- Location: FF_X30_Y20_N17
\U_SHIFT|reg_data[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~9_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(8));

-- Location: LCCOMB_X30_Y20_N30
\U_SHIFT|reg_data~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~10_combout\ = (\U_SHIFT|reg_data\(5) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_SHIFT|reg_data\(5),
	datad => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~10_combout\);

-- Location: FF_X30_Y20_N31
\U_SHIFT|reg_data[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~10_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(9));

-- Location: LCCOMB_X30_Y22_N22
\U_FSM_CONFIG|clave_temp~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~14_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM_CONFIG|clave_temp\(5) & (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM|state.CONFIG~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|clave_temp\(5),
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_FSM|state.CONFIG~q\,
	combout => \U_FSM_CONFIG|clave_temp~14_combout\);

-- Location: FF_X30_Y22_N23
\U_FSM_CONFIG|clave_temp[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~14_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(9));

-- Location: FF_X31_Y19_N13
\U_FSM_CONFIG|ram_claves[3][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(9),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][9]~q\);

-- Location: LCCOMB_X30_Y19_N12
\U_FSM_CONFIG|clave_temp~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~13_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM|state.CONFIG~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM_CONFIG|clave_temp\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_FSM_CONFIG|clave_temp\(4),
	combout => \U_FSM_CONFIG|clave_temp~13_combout\);

-- Location: FF_X30_Y19_N13
\U_FSM_CONFIG|clave_temp[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~13_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(8));

-- Location: LCCOMB_X31_Y19_N8
\U_FSM_CONFIG|ram_claves[3][8]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][8]~9_combout\ = !\U_FSM_CONFIG|clave_temp\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(8),
	combout => \U_FSM_CONFIG|ram_claves[3][8]~9_combout\);

-- Location: LCCOMB_X30_Y19_N24
\U_FSM_CONFIG|ram_claves[3][8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][8]~feeder_combout\ = \U_FSM_CONFIG|ram_claves[3][8]~9_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|ram_claves[3][8]~9_combout\,
	combout => \U_FSM_CONFIG|ram_claves[3][8]~feeder_combout\);

-- Location: FF_X30_Y19_N25
\U_FSM_CONFIG|ram_claves[3][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][8]~feeder_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][8]~q\);

-- Location: LCCOMB_X31_Y19_N12
\U_FSM_CONFIG|acceso_ok~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~5_combout\ = (\U_SHIFT|reg_data\(8) & (!\U_FSM_CONFIG|ram_claves[3][8]~q\ & (\U_SHIFT|reg_data\(9) $ (!\U_FSM_CONFIG|ram_claves[3][9]~q\)))) # (!\U_SHIFT|reg_data\(8) & (\U_FSM_CONFIG|ram_claves[3][8]~q\ & (\U_SHIFT|reg_data\(9) $ 
-- (!\U_FSM_CONFIG|ram_claves[3][9]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(8),
	datab => \U_SHIFT|reg_data\(9),
	datac => \U_FSM_CONFIG|ram_claves[3][9]~q\,
	datad => \U_FSM_CONFIG|ram_claves[3][8]~q\,
	combout => \U_FSM_CONFIG|acceso_ok~5_combout\);

-- Location: LCCOMB_X30_Y20_N24
\U_SHIFT|reg_data~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~13_combout\ = (\U_SHIFT|reg_data\(8) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_SHIFT|reg_data\(8),
	datad => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~13_combout\);

-- Location: FF_X30_Y20_N25
\U_SHIFT|reg_data[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~13_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(12));

-- Location: LCCOMB_X30_Y19_N30
\U_FSM_CONFIG|clave_temp~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~17_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM|state.CONFIG~q\ & (!\U_FSM_CONFIG|Mux32~1_combout\ & \U_FSM_CONFIG|clave_temp\(8))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|Mux32~1_combout\,
	datad => \U_FSM_CONFIG|clave_temp\(8),
	combout => \U_FSM_CONFIG|clave_temp~17_combout\);

-- Location: FF_X30_Y19_N31
\U_FSM_CONFIG|clave_temp[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~17_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(12));

-- Location: LCCOMB_X31_Y19_N24
\U_FSM_CONFIG|ram_claves[3][12]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][12]~11_combout\ = !\U_FSM_CONFIG|clave_temp\(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(12),
	combout => \U_FSM_CONFIG|ram_claves[3][12]~11_combout\);

-- Location: FF_X31_Y19_N25
\U_FSM_CONFIG|ram_claves[3][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][12]~11_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][12]~q\);

-- Location: LCCOMB_X30_Y19_N16
\U_FSM_CONFIG|clave_temp~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~18_combout\ = (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~1_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|clave_temp\(9),
	combout => \U_FSM_CONFIG|clave_temp~18_combout\);

-- Location: FF_X30_Y19_N17
\U_FSM_CONFIG|clave_temp[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~18_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(13));

-- Location: FF_X31_Y19_N11
\U_FSM_CONFIG|ram_claves[3][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(13),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][13]~q\);

-- Location: LCCOMB_X30_Y20_N18
\U_SHIFT|reg_data~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~14_combout\ = (\U_SHIFT|reg_data\(9) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_SHIFT|reg_data\(9),
	datad => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~14_combout\);

-- Location: FF_X30_Y20_N19
\U_SHIFT|reg_data[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~14_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(13));

-- Location: LCCOMB_X31_Y19_N10
\U_FSM_CONFIG|acceso_ok~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~7_combout\ = (\U_SHIFT|reg_data\(12) & (!\U_FSM_CONFIG|ram_claves[3][12]~q\ & (\U_FSM_CONFIG|ram_claves[3][13]~q\ $ (!\U_SHIFT|reg_data\(13))))) # (!\U_SHIFT|reg_data\(12) & (\U_FSM_CONFIG|ram_claves[3][12]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[3][13]~q\ $ (!\U_SHIFT|reg_data\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(12),
	datab => \U_FSM_CONFIG|ram_claves[3][12]~q\,
	datac => \U_FSM_CONFIG|ram_claves[3][13]~q\,
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_FSM_CONFIG|acceso_ok~7_combout\);

-- Location: LCCOMB_X32_Y20_N12
\U_SHIFT|reg_data~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~15_combout\ = (\U_SHIFT|reg_data\(10) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(10),
	datac => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~15_combout\);

-- Location: FF_X32_Y20_N13
\U_SHIFT|reg_data[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~15_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(14));

-- Location: LCCOMB_X30_Y19_N20
\U_FSM_CONFIG|clave_temp~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~20_combout\ = (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~1_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|clave_temp\(11),
	combout => \U_FSM_CONFIG|clave_temp~20_combout\);

-- Location: FF_X30_Y19_N21
\U_FSM_CONFIG|clave_temp[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~20_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(15));

-- Location: LCCOMB_X31_Y19_N4
\U_FSM_CONFIG|ram_claves[3][15]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[3][15]~12_combout\ = !\U_FSM_CONFIG|clave_temp\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|clave_temp\(15),
	combout => \U_FSM_CONFIG|ram_claves[3][15]~12_combout\);

-- Location: FF_X31_Y19_N5
\U_FSM_CONFIG|ram_claves[3][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[3][15]~12_combout\,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][15]~q\);

-- Location: LCCOMB_X30_Y19_N14
\U_FSM_CONFIG|clave_temp~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|clave_temp~19_combout\ = (!\U_FSM_CONFIG|Mux32~1_combout\ & (\U_FSM|state.CONFIG~q\ & (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux32~1_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|clave_temp\(10),
	combout => \U_FSM_CONFIG|clave_temp~19_combout\);

-- Location: FF_X30_Y19_N15
\U_FSM_CONFIG|clave_temp[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|clave_temp~19_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|clave_temp[15]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|clave_temp\(14));

-- Location: FF_X31_Y19_N19
\U_FSM_CONFIG|ram_claves[3][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(14),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[3][15]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[3][14]~q\);

-- Location: LCCOMB_X32_Y20_N18
\U_SHIFT|reg_data~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~16_combout\ = (\U_SHIFT|reg_data\(11) & \U_FSM|clear_clave~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_SHIFT|reg_data\(11),
	datac => \U_FSM|clear_clave~q\,
	combout => \U_SHIFT|reg_data~16_combout\);

-- Location: FF_X32_Y20_N19
\U_SHIFT|reg_data[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~16_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(15));

-- Location: LCCOMB_X31_Y19_N18
\U_FSM_CONFIG|acceso_ok~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~8_combout\ = (\U_SHIFT|reg_data\(14) & (\U_FSM_CONFIG|ram_claves[3][14]~q\ & (\U_FSM_CONFIG|ram_claves[3][15]~q\ $ (\U_SHIFT|reg_data\(15))))) # (!\U_SHIFT|reg_data\(14) & (!\U_FSM_CONFIG|ram_claves[3][14]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[3][15]~q\ $ (\U_SHIFT|reg_data\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_FSM_CONFIG|ram_claves[3][15]~q\,
	datac => \U_FSM_CONFIG|ram_claves[3][14]~q\,
	datad => \U_SHIFT|reg_data\(15),
	combout => \U_FSM_CONFIG|acceso_ok~8_combout\);

-- Location: LCCOMB_X30_Y19_N26
\U_FSM_CONFIG|acceso_ok~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~9_combout\ = (\U_FSM_CONFIG|acceso_ok~6_combout\ & (\U_FSM_CONFIG|acceso_ok~5_combout\ & (\U_FSM_CONFIG|acceso_ok~7_combout\ & \U_FSM_CONFIG|acceso_ok~8_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|acceso_ok~6_combout\,
	datab => \U_FSM_CONFIG|acceso_ok~5_combout\,
	datac => \U_FSM_CONFIG|acceso_ok~7_combout\,
	datad => \U_FSM_CONFIG|acceso_ok~8_combout\,
	combout => \U_FSM_CONFIG|acceso_ok~9_combout\);

-- Location: LCCOMB_X28_Y19_N4
\U_FSM_CONFIG|acceso_ok~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~10_combout\ = (!\U_FSM_CONFIG|usuarios_on\(3) & (\U_FSM_CONFIG|acceso_ok~4_combout\ & \U_FSM_CONFIG|acceso_ok~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on\(3),
	datac => \U_FSM_CONFIG|acceso_ok~4_combout\,
	datad => \U_FSM_CONFIG|acceso_ok~9_combout\,
	combout => \U_FSM_CONFIG|acceso_ok~10_combout\);

-- Location: LCCOMB_X28_Y19_N28
\U_FSM_CONFIG|usuarios_on[2]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[2]~8_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & ((\U_FSM_CONFIG|usuario_sel\(0) & (!\U_FSM_CONFIG|usuarios_on\(2))) # (!\U_FSM_CONFIG|usuario_sel\(0) & ((\U_FSM_CONFIG|usuarios_on[1]~1_combout\))))) # 
-- (!\U_FSM_CONFIG|usuario_sel\(1) & (((!\U_FSM_CONFIG|usuarios_on\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111100001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(1),
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_FSM_CONFIG|usuarios_on\(2),
	datad => \U_FSM_CONFIG|usuarios_on[1]~1_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[2]~8_combout\);

-- Location: LCCOMB_X28_Y19_N22
\U_FSM_CONFIG|usuarios_on[2]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[2]~9_combout\ = (\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (((!\U_FSM_CONFIG|usuarios_on[2]~8_combout\)) # (!\U_FSM_CONFIG|usuarios_on[0]~0_combout\))) # (!\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (\U_FSM_CONFIG|usuarios_on\(2) 
-- & ((!\U_FSM_CONFIG|usuarios_on[2]~8_combout\) # (!\U_FSM_CONFIG|usuarios_on[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on[0]~3_combout\,
	datab => \U_FSM_CONFIG|usuarios_on[0]~0_combout\,
	datac => \U_FSM_CONFIG|usuarios_on\(2),
	datad => \U_FSM_CONFIG|usuarios_on[2]~8_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[2]~9_combout\);

-- Location: FF_X28_Y19_N23
\U_FSM_CONFIG|usuarios_on[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|usuarios_on[2]~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|usuarios_on\(2));

-- Location: LCCOMB_X28_Y21_N6
\U_FSM_CONFIG|ram_claves[2][15]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[2][15]~4_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & (!\U_FSM_CONFIG|usuario_sel\(0) & (\U_FSM_CONFIG|Selector24~0_combout\ & \U_FSM_CONFIG|ram_claves[3][15]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(1),
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_FSM_CONFIG|Selector24~0_combout\,
	datad => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	combout => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\);

-- Location: FF_X31_Y19_N9
\U_FSM_CONFIG|ram_claves[2][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(10),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][10]~q\);

-- Location: FF_X31_Y19_N7
\U_FSM_CONFIG|ram_claves[2][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(11),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][11]~q\);

-- Location: LCCOMB_X31_Y19_N6
\U_FSM_CONFIG|ok~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~28_combout\ = (\U_FSM_CONFIG|ram_claves[2][10]~q\ & (\U_SHIFT|reg_data\(10) & (\U_FSM_CONFIG|ram_claves[2][11]~q\ $ (!\U_SHIFT|reg_data\(11))))) # (!\U_FSM_CONFIG|ram_claves[2][10]~q\ & (!\U_SHIFT|reg_data\(10) & 
-- (\U_FSM_CONFIG|ram_claves[2][11]~q\ $ (!\U_SHIFT|reg_data\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[2][10]~q\,
	datab => \U_SHIFT|reg_data\(10),
	datac => \U_FSM_CONFIG|ram_claves[2][11]~q\,
	datad => \U_SHIFT|reg_data\(11),
	combout => \U_FSM_CONFIG|ok~28_combout\);

-- Location: LCCOMB_X31_Y19_N20
\U_FSM_CONFIG|ram_claves[2][12]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[2][12]~feeder_combout\ = \U_FSM_CONFIG|clave_temp\(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(12),
	combout => \U_FSM_CONFIG|ram_claves[2][12]~feeder_combout\);

-- Location: FF_X31_Y19_N21
\U_FSM_CONFIG|ram_claves[2][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[2][12]~feeder_combout\,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][12]~q\);

-- Location: FF_X31_Y19_N15
\U_FSM_CONFIG|ram_claves[2][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(13),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][13]~q\);

-- Location: LCCOMB_X31_Y19_N14
\U_FSM_CONFIG|ok~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~29_combout\ = (\U_SHIFT|reg_data\(12) & (\U_FSM_CONFIG|ram_claves[2][12]~q\ & (\U_FSM_CONFIG|ram_claves[2][13]~q\ $ (!\U_SHIFT|reg_data\(13))))) # (!\U_SHIFT|reg_data\(12) & (!\U_FSM_CONFIG|ram_claves[2][12]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[2][13]~q\ $ (!\U_SHIFT|reg_data\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(12),
	datab => \U_FSM_CONFIG|ram_claves[2][12]~q\,
	datac => \U_FSM_CONFIG|ram_claves[2][13]~q\,
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_FSM_CONFIG|ok~29_combout\);

-- Location: FF_X31_Y19_N23
\U_FSM_CONFIG|ram_claves[2][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(15),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][15]~q\);

-- Location: FF_X31_Y19_N17
\U_FSM_CONFIG|ram_claves[2][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(14),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][14]~q\);

-- Location: LCCOMB_X31_Y19_N22
\U_FSM_CONFIG|ok~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~30_combout\ = (\U_SHIFT|reg_data\(14) & (\U_FSM_CONFIG|ram_claves[2][14]~q\ & (\U_SHIFT|reg_data\(15) $ (!\U_FSM_CONFIG|ram_claves[2][15]~q\)))) # (!\U_SHIFT|reg_data\(14) & (!\U_FSM_CONFIG|ram_claves[2][14]~q\ & (\U_SHIFT|reg_data\(15) $ 
-- (!\U_FSM_CONFIG|ram_claves[2][15]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(15),
	datac => \U_FSM_CONFIG|ram_claves[2][15]~q\,
	datad => \U_FSM_CONFIG|ram_claves[2][14]~q\,
	combout => \U_FSM_CONFIG|ok~30_combout\);

-- Location: FF_X31_Y19_N3
\U_FSM_CONFIG|ram_claves[2][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(9),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][9]~q\);

-- Location: LCCOMB_X31_Y19_N0
\U_FSM_CONFIG|ram_claves[2][8]~29\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[2][8]~29_combout\ = !\U_FSM_CONFIG|clave_temp\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(8),
	combout => \U_FSM_CONFIG|ram_claves[2][8]~29_combout\);

-- Location: FF_X31_Y19_N1
\U_FSM_CONFIG|ram_claves[2][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[2][8]~29_combout\,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][8]~q\);

-- Location: LCCOMB_X31_Y19_N2
\U_FSM_CONFIG|ok~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~27_combout\ = (\U_SHIFT|reg_data\(9) & (\U_FSM_CONFIG|ram_claves[2][9]~q\ & (\U_SHIFT|reg_data\(8) $ (\U_FSM_CONFIG|ram_claves[2][8]~q\)))) # (!\U_SHIFT|reg_data\(9) & (!\U_FSM_CONFIG|ram_claves[2][9]~q\ & (\U_SHIFT|reg_data\(8) $ 
-- (\U_FSM_CONFIG|ram_claves[2][8]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(9),
	datab => \U_SHIFT|reg_data\(8),
	datac => \U_FSM_CONFIG|ram_claves[2][9]~q\,
	datad => \U_FSM_CONFIG|ram_claves[2][8]~q\,
	combout => \U_FSM_CONFIG|ok~27_combout\);

-- Location: LCCOMB_X31_Y19_N26
\U_FSM_CONFIG|ok~31\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~31_combout\ = (\U_FSM_CONFIG|ok~28_combout\ & (\U_FSM_CONFIG|ok~29_combout\ & (\U_FSM_CONFIG|ok~30_combout\ & \U_FSM_CONFIG|ok~27_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ok~28_combout\,
	datab => \U_FSM_CONFIG|ok~29_combout\,
	datac => \U_FSM_CONFIG|ok~30_combout\,
	datad => \U_FSM_CONFIG|ok~27_combout\,
	combout => \U_FSM_CONFIG|ok~31_combout\);

-- Location: FF_X29_Y19_N21
\U_FSM_CONFIG|ram_claves[2][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(6),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][6]~q\);

-- Location: FF_X28_Y19_N11
\U_FSM_CONFIG|ram_claves[2][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(7),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][7]~q\);

-- Location: LCCOMB_X28_Y19_N10
\U_FSM_CONFIG|ok~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~25_combout\ = (\U_FSM_CONFIG|ram_claves[2][6]~q\ & (\U_SHIFT|reg_data\(6) & (\U_SHIFT|reg_data\(7) $ (!\U_FSM_CONFIG|ram_claves[2][7]~q\)))) # (!\U_FSM_CONFIG|ram_claves[2][6]~q\ & (!\U_SHIFT|reg_data\(6) & (\U_SHIFT|reg_data\(7) $ 
-- (!\U_FSM_CONFIG|ram_claves[2][7]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[2][6]~q\,
	datab => \U_SHIFT|reg_data\(7),
	datac => \U_FSM_CONFIG|ram_claves[2][7]~q\,
	datad => \U_SHIFT|reg_data\(6),
	combout => \U_FSM_CONFIG|ok~25_combout\);

-- Location: LCCOMB_X28_Y19_N12
\U_FSM_CONFIG|ram_claves[2][2]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[2][2]~feeder_combout\ = \U_FSM_CONFIG|clave_temp\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(2),
	combout => \U_FSM_CONFIG|ram_claves[2][2]~feeder_combout\);

-- Location: FF_X28_Y19_N13
\U_FSM_CONFIG|ram_claves[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[2][2]~feeder_combout\,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][2]~q\);

-- Location: FF_X28_Y19_N19
\U_FSM_CONFIG|ram_claves[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(3),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][3]~q\);

-- Location: LCCOMB_X28_Y19_N18
\U_FSM_CONFIG|ok~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~23_combout\ = (\U_FSM_CONFIG|ram_claves[2][2]~q\ & (\U_SHIFT|reg_data\(2) & (\U_SHIFT|reg_data\(3) $ (!\U_FSM_CONFIG|ram_claves[2][3]~q\)))) # (!\U_FSM_CONFIG|ram_claves[2][2]~q\ & (!\U_SHIFT|reg_data\(2) & (\U_SHIFT|reg_data\(3) $ 
-- (!\U_FSM_CONFIG|ram_claves[2][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[2][2]~q\,
	datab => \U_SHIFT|reg_data\(3),
	datac => \U_FSM_CONFIG|ram_claves[2][3]~q\,
	datad => \U_SHIFT|reg_data\(2),
	combout => \U_FSM_CONFIG|ok~23_combout\);

-- Location: LCCOMB_X29_Y19_N22
\U_FSM_CONFIG|ram_claves[2][4]~27\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[2][4]~27_combout\ = !\U_FSM_CONFIG|clave_temp\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(4),
	combout => \U_FSM_CONFIG|ram_claves[2][4]~27_combout\);

-- Location: FF_X29_Y19_N23
\U_FSM_CONFIG|ram_claves[2][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[2][4]~27_combout\,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][4]~q\);

-- Location: LCCOMB_X29_Y19_N28
\U_FSM_CONFIG|ram_claves[2][5]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[2][5]~28_combout\ = !\U_FSM_CONFIG|clave_temp\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|clave_temp\(5),
	combout => \U_FSM_CONFIG|ram_claves[2][5]~28_combout\);

-- Location: FF_X29_Y19_N29
\U_FSM_CONFIG|ram_claves[2][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[2][5]~28_combout\,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][5]~q\);

-- Location: LCCOMB_X29_Y19_N30
\U_FSM_CONFIG|ok~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~24_combout\ = (\U_FSM_CONFIG|ram_claves[2][4]~q\ & (!\U_SHIFT|reg_data\(4) & (\U_FSM_CONFIG|ram_claves[2][5]~q\ $ (\U_SHIFT|reg_data\(5))))) # (!\U_FSM_CONFIG|ram_claves[2][4]~q\ & (\U_SHIFT|reg_data\(4) & 
-- (\U_FSM_CONFIG|ram_claves[2][5]~q\ $ (\U_SHIFT|reg_data\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[2][4]~q\,
	datab => \U_FSM_CONFIG|ram_claves[2][5]~q\,
	datac => \U_SHIFT|reg_data\(4),
	datad => \U_SHIFT|reg_data\(5),
	combout => \U_FSM_CONFIG|ok~24_combout\);

-- Location: LCCOMB_X29_Y19_N16
\U_FSM_CONFIG|ram_claves[2][1]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[2][1]~26_combout\ = !\U_FSM_CONFIG|clave_temp\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|clave_temp\(1),
	combout => \U_FSM_CONFIG|ram_claves[2][1]~26_combout\);

-- Location: FF_X29_Y19_N17
\U_FSM_CONFIG|ram_claves[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[2][1]~26_combout\,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][1]~q\);

-- Location: FF_X29_Y19_N7
\U_FSM_CONFIG|ram_claves[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(0),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[2][15]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[2][0]~q\);

-- Location: LCCOMB_X29_Y19_N6
\U_FSM_CONFIG|ok~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~22_combout\ = (\U_SHIFT|reg_data\(1) & (!\U_FSM_CONFIG|ram_claves[2][1]~q\ & (\U_FSM_CONFIG|ram_claves[2][0]~q\ $ (!\U_SHIFT|reg_data\(0))))) # (!\U_SHIFT|reg_data\(1) & (\U_FSM_CONFIG|ram_claves[2][1]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[2][0]~q\ $ (!\U_SHIFT|reg_data\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(1),
	datab => \U_FSM_CONFIG|ram_claves[2][1]~q\,
	datac => \U_FSM_CONFIG|ram_claves[2][0]~q\,
	datad => \U_SHIFT|reg_data\(0),
	combout => \U_FSM_CONFIG|ok~22_combout\);

-- Location: LCCOMB_X28_Y19_N20
\U_FSM_CONFIG|ok~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~26_combout\ = (\U_FSM_CONFIG|ok~25_combout\ & (\U_FSM_CONFIG|ok~23_combout\ & (\U_FSM_CONFIG|ok~24_combout\ & \U_FSM_CONFIG|ok~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ok~25_combout\,
	datab => \U_FSM_CONFIG|ok~23_combout\,
	datac => \U_FSM_CONFIG|ok~24_combout\,
	datad => \U_FSM_CONFIG|ok~22_combout\,
	combout => \U_FSM_CONFIG|ok~26_combout\);

-- Location: LCCOMB_X28_Y19_N24
\U_FSM_CONFIG|ok~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~32_combout\ = (!\U_FSM_CONFIG|usuarios_on\(2) & (\U_FSM_CONFIG|ok~31_combout\ & \U_FSM_CONFIG|ok~26_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on\(2),
	datac => \U_FSM_CONFIG|ok~31_combout\,
	datad => \U_FSM_CONFIG|ok~26_combout\,
	combout => \U_FSM_CONFIG|ok~32_combout\);

-- Location: LCCOMB_X24_Y22_N24
\U_FSM_CONFIG|Mux32~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~6_combout\ = (\U_TECLADO|key_latched\(1) & (!\U_TECLADO|key_latched\(3) & (!\U_TECLADO|key_latched\(2) & !\U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux32~6_combout\);

-- Location: LCCOMB_X24_Y22_N26
\U_FSM_CONFIG|Selector19~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector19~9_combout\ = (\U_TECLADO|tecla_valida~q\ & (!\U_FSM_CONFIG|tecla_ant~q\ & (\U_FSM_CONFIG|estado.ID_MODI~q\ & \U_FSM_CONFIG|Mux32~6_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|tecla_valida~q\,
	datab => \U_FSM_CONFIG|tecla_ant~q\,
	datac => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_FSM_CONFIG|Mux32~6_combout\,
	combout => \U_FSM_CONFIG|Selector19~9_combout\);

-- Location: LCCOMB_X28_Y20_N14
\U_FSM_CONFIG|ram_horas[0][1]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[0][1]~6_combout\ = !\U_FSM_CONFIG|hora_temp\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(1),
	combout => \U_FSM_CONFIG|ram_horas[0][1]~6_combout\);

-- Location: LCCOMB_X27_Y21_N18
\U_FSM_CONFIG|ram_horas[0][3]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[0][3]~1_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (!\U_FSM_CONFIG|usuario_sel\(1) & (\U_FSM_CONFIG|ram_claves[3][15]~0_combout\ & !\U_FSM_CONFIG|usuario_sel\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	datad => \U_FSM_CONFIG|usuario_sel\(0),
	combout => \U_FSM_CONFIG|ram_horas[0][3]~1_combout\);

-- Location: FF_X28_Y20_N15
\U_FSM_CONFIG|ram_horas[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[0][1]~6_combout\,
	ena => \U_FSM_CONFIG|ram_horas[0][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[0][1]~q\);

-- Location: LCCOMB_X28_Y21_N20
\U_FSM_CONFIG|Mux14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux14~0_combout\ = (\U_FSM_CONFIG|usuario_sel\(0) & (((\U_FSM_CONFIG|usuario_sel\(1))) # (!\U_FSM_CONFIG|ram_horas[1][1]~q\))) # (!\U_FSM_CONFIG|usuario_sel\(0) & (((!\U_FSM_CONFIG|ram_horas[0][1]~q\ & !\U_FSM_CONFIG|usuario_sel\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[1][1]~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_FSM_CONFIG|ram_horas[0][1]~q\,
	datad => \U_FSM_CONFIG|usuario_sel\(1),
	combout => \U_FSM_CONFIG|Mux14~0_combout\);

-- Location: LCCOMB_X28_Y21_N30
\U_FSM_CONFIG|ram_horas[3][1]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[3][1]~19_combout\ = !\U_FSM_CONFIG|hora_temp\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|hora_temp\(1),
	combout => \U_FSM_CONFIG|ram_horas[3][1]~19_combout\);

-- Location: LCCOMB_X27_Y21_N20
\U_FSM_CONFIG|ram_horas[3][0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[3][0]~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (\U_FSM_CONFIG|usuario_sel\(1) & (\U_FSM_CONFIG|ram_claves[3][15]~0_combout\ & \U_FSM_CONFIG|usuario_sel\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	datad => \U_FSM_CONFIG|usuario_sel\(0),
	combout => \U_FSM_CONFIG|ram_horas[3][0]~0_combout\);

-- Location: FF_X28_Y21_N31
\U_FSM_CONFIG|ram_horas[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[3][1]~19_combout\,
	ena => \U_FSM_CONFIG|ram_horas[3][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[3][1]~q\);

-- Location: LCCOMB_X27_Y21_N24
\U_FSM_CONFIG|ram_horas[2][1]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[2][1]~15_combout\ = !\U_FSM_CONFIG|hora_temp\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(1),
	combout => \U_FSM_CONFIG|ram_horas[2][1]~15_combout\);

-- Location: LCCOMB_X27_Y21_N30
\U_FSM_CONFIG|ram_horas[2][0]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[2][0]~3_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (\U_FSM_CONFIG|usuario_sel\(1) & (\U_FSM_CONFIG|ram_claves[3][15]~0_combout\ & !\U_FSM_CONFIG|usuario_sel\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	datad => \U_FSM_CONFIG|usuario_sel\(0),
	combout => \U_FSM_CONFIG|ram_horas[2][0]~3_combout\);

-- Location: FF_X27_Y20_N5
\U_FSM_CONFIG|ram_horas[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_horas[2][1]~15_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_horas[2][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[2][1]~q\);

-- Location: LCCOMB_X28_Y21_N26
\U_FSM_CONFIG|Mux14~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux14~1_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & ((\U_FSM_CONFIG|Mux14~0_combout\ & (!\U_FSM_CONFIG|ram_horas[3][1]~q\)) # (!\U_FSM_CONFIG|Mux14~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[2][1]~q\))))) # (!\U_FSM_CONFIG|usuario_sel\(1) & 
-- (\U_FSM_CONFIG|Mux14~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110001101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(1),
	datab => \U_FSM_CONFIG|Mux14~0_combout\,
	datac => \U_FSM_CONFIG|ram_horas[3][1]~q\,
	datad => \U_FSM_CONFIG|ram_horas[2][1]~q\,
	combout => \U_FSM_CONFIG|Mux14~1_combout\);

-- Location: LCCOMB_X24_Y22_N10
\U_FSM_CONFIG|Selector17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector17~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\) # ((\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & ((\U_FSM_CONFIG|tecla_ant~q\) # (!\U_TECLADO|tecla_valida~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|tecla_valida~q\,
	datab => \U_FSM_CONFIG|tecla_ant~q\,
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	combout => \U_FSM_CONFIG|Selector17~0_combout\);

-- Location: LCCOMB_X24_Y22_N8
\U_FSM_CONFIG|Selector19~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector19~8_combout\ = (\U_FSM_CONFIG|estado.ID_MODI~q\ & (((\U_FSM_CONFIG|tecla_ant~q\) # (!\U_FSM_CONFIG|Mux32~6_combout\)) # (!\U_TECLADO|tecla_valida~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|tecla_valida~q\,
	datab => \U_FSM_CONFIG|tecla_ant~q\,
	datac => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_FSM_CONFIG|Mux32~6_combout\,
	combout => \U_FSM_CONFIG|Selector19~8_combout\);

-- Location: LCCOMB_X24_Y22_N22
\U_FSM_CONFIG|Selector18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector18~0_combout\ = (!\U_FSM_CONFIG|estado.ID_USER~q\ & (((\U_TECLADO|key_latched\(2) & !\U_FSM_CONFIG|usuario_sel[1]~0_combout\)) # (!\U_FSM_CONFIG|Mux5~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000101010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.ID_USER~q\,
	datab => \U_FSM_CONFIG|Mux5~0_combout\,
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	combout => \U_FSM_CONFIG|Selector18~0_combout\);

-- Location: LCCOMB_X26_Y21_N0
\U_FSM_CONFIG|display_data~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data~1_combout\ = (!\U_FSM_CONFIG|estado.ACTUALIZAR~q\ & !\U_FSM_CONFIG|estado.MOSTRAR~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|estado.ACTUALIZAR~q\,
	datad => \U_FSM_CONFIG|estado.MOSTRAR~q\,
	combout => \U_FSM_CONFIG|display_data~1_combout\);

-- Location: LCCOMB_X24_Y22_N18
\U_FSM_CONFIG|Selector17~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector17~1_combout\ = (\U_FSM_CONFIG|Selector17~0_combout\) # ((\U_FSM_CONFIG|Selector19~8_combout\) # ((\U_FSM_CONFIG|Selector18~0_combout\) # (!\U_FSM_CONFIG|display_data~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector17~0_combout\,
	datab => \U_FSM_CONFIG|Selector19~8_combout\,
	datac => \U_FSM_CONFIG|Selector18~0_combout\,
	datad => \U_FSM_CONFIG|display_data~1_combout\,
	combout => \U_FSM_CONFIG|Selector17~1_combout\);

-- Location: LCCOMB_X28_Y21_N0
\U_FSM_CONFIG|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux4~0_combout\ = (\U_TECLADO|key_latched\(1) & (((\U_TECLADO|key_latched\(0))))) # (!\U_TECLADO|key_latched\(1) & ((\U_TECLADO|key_latched\(0) & ((!\U_FSM_CONFIG|ram_horas[0][1]~q\))) # (!\U_TECLADO|key_latched\(0) & 
-- (\U_FSM_CONFIG|hora_temp\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(1),
	datab => \U_FSM_CONFIG|ram_horas[0][1]~q\,
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux4~0_combout\);

-- Location: LCCOMB_X28_Y21_N10
\U_FSM_CONFIG|Mux4~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux4~1_combout\ = (\U_TECLADO|key_latched\(1) & ((\U_FSM_CONFIG|Mux4~0_combout\ & (!\U_FSM_CONFIG|ram_horas[2][1]~q\)) # (!\U_FSM_CONFIG|Mux4~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[1][1]~q\))))) # (!\U_TECLADO|key_latched\(1) & 
-- (((\U_FSM_CONFIG|Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][1]~q\,
	datab => \U_TECLADO|key_latched\(1),
	datac => \U_FSM_CONFIG|ram_horas[1][1]~q\,
	datad => \U_FSM_CONFIG|Mux4~0_combout\,
	combout => \U_FSM_CONFIG|Mux4~1_combout\);

-- Location: LCCOMB_X27_Y22_N8
\U_FSM_CONFIG|Selector18~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector18~2_combout\ = (\U_TECLADO|key_latched\(2) & (\U_FSM_CONFIG|usuario_sel[1]~0_combout\ & (!\U_FSM_CONFIG|ram_horas[3][1]~q\))) # (!\U_TECLADO|key_latched\(2) & (((\U_FSM_CONFIG|Mux4~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	datab => \U_FSM_CONFIG|ram_horas[3][1]~q\,
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_FSM_CONFIG|Mux4~1_combout\,
	combout => \U_FSM_CONFIG|Selector18~2_combout\);

-- Location: LCCOMB_X28_Y22_N22
\U_FSM_CONFIG|Selector18~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector18~3_combout\ = (\U_FSM_CONFIG|hora_temp\(1) & ((\U_FSM_CONFIG|Selector17~1_combout\) # ((\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & \U_FSM_CONFIG|Selector18~2_combout\)))) # (!\U_FSM_CONFIG|hora_temp\(1) & 
-- (\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & ((\U_FSM_CONFIG|Selector18~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(1),
	datab => \U_FSM_CONFIG|usuario_sel[1]~1_combout\,
	datac => \U_FSM_CONFIG|Selector17~1_combout\,
	datad => \U_FSM_CONFIG|Selector18~2_combout\,
	combout => \U_FSM_CONFIG|Selector18~3_combout\);

-- Location: LCCOMB_X27_Y22_N14
\U_FSM_CONFIG|Mux32~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~7_combout\ = (\U_TECLADO|key_latched\(1) & (\U_TECLADO|key_latched\(2) & (!\U_TECLADO|key_latched\(3) & !\U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_TECLADO|key_latched\(2),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux32~7_combout\);

-- Location: LCCOMB_X28_Y22_N16
\U_FSM_CONFIG|Selector18~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector18~1_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (\U_FSM_CONFIG|pulso_tecla~0_combout\ & (\U_FSM_CONFIG|hora_temp\(1) $ (\U_FSM_CONFIG|Mux32~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(1),
	datab => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datac => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datad => \U_FSM_CONFIG|Mux32~7_combout\,
	combout => \U_FSM_CONFIG|Selector18~1_combout\);

-- Location: LCCOMB_X28_Y22_N30
\U_FSM_CONFIG|Selector18~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector18~4_combout\ = (\U_FSM_CONFIG|Selector18~3_combout\) # ((\U_FSM_CONFIG|Selector18~1_combout\) # ((\U_FSM_CONFIG|Selector19~9_combout\ & \U_FSM_CONFIG|Mux14~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector19~9_combout\,
	datab => \U_FSM_CONFIG|Mux14~1_combout\,
	datac => \U_FSM_CONFIG|Selector18~3_combout\,
	datad => \U_FSM_CONFIG|Selector18~1_combout\,
	combout => \U_FSM_CONFIG|Selector18~4_combout\);

-- Location: FF_X28_Y22_N31
\U_FSM_CONFIG|hora_temp[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector18~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|hora_temp\(1));

-- Location: LCCOMB_X28_Y20_N20
\U_FSM_CONFIG|ram_horas[1][1]~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[1][1]~10_combout\ = !\U_FSM_CONFIG|hora_temp\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(1),
	combout => \U_FSM_CONFIG|ram_horas[1][1]~10_combout\);

-- Location: LCCOMB_X27_Y21_N16
\U_FSM_CONFIG|ram_horas[1][0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[1][0]~2_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (!\U_FSM_CONFIG|usuario_sel\(1) & (\U_FSM_CONFIG|ram_claves[3][15]~0_combout\ & \U_FSM_CONFIG|usuario_sel\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	datad => \U_FSM_CONFIG|usuario_sel\(0),
	combout => \U_FSM_CONFIG|ram_horas[1][0]~2_combout\);

-- Location: FF_X28_Y20_N21
\U_FSM_CONFIG|ram_horas[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[1][1]~10_combout\,
	ena => \U_FSM_CONFIG|ram_horas[1][0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[1][1]~q\);

-- Location: LCCOMB_X27_Y21_N28
\U_FSM_CONFIG|ram_horas[2][3]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[2][3]~14_combout\ = !\U_FSM_CONFIG|hora_temp\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(3),
	combout => \U_FSM_CONFIG|ram_horas[2][3]~14_combout\);

-- Location: FF_X27_Y21_N29
\U_FSM_CONFIG|ram_horas[2][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[2][3]~14_combout\,
	ena => \U_FSM_CONFIG|ram_horas[2][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[2][3]~q\);

-- Location: LCCOMB_X28_Y20_N16
\U_FSM_CONFIG|ram_horas[0][3]~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[0][3]~8_combout\ = !\U_FSM_CONFIG|hora_temp\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(3),
	combout => \U_FSM_CONFIG|ram_horas[0][3]~8_combout\);

-- Location: FF_X28_Y20_N17
\U_FSM_CONFIG|ram_horas[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[0][3]~8_combout\,
	ena => \U_FSM_CONFIG|ram_horas[0][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[0][3]~q\);

-- Location: LCCOMB_X29_Y22_N28
\U_FSM_CONFIG|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux2~0_combout\ = (\U_TECLADO|key_latched\(0) & (((\U_TECLADO|key_latched\(1)) # (!\U_FSM_CONFIG|ram_horas[0][3]~q\)))) # (!\U_TECLADO|key_latched\(0) & (\U_FSM_CONFIG|hora_temp\(3) & (!\U_TECLADO|key_latched\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_FSM_CONFIG|hora_temp\(3),
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_FSM_CONFIG|ram_horas[0][3]~q\,
	combout => \U_FSM_CONFIG|Mux2~0_combout\);

-- Location: LCCOMB_X29_Y22_N18
\U_FSM_CONFIG|Mux2~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux2~1_combout\ = (\U_TECLADO|key_latched\(1) & ((\U_FSM_CONFIG|Mux2~0_combout\ & (!\U_FSM_CONFIG|ram_horas[2][3]~q\)) # (!\U_FSM_CONFIG|Mux2~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[1][3]~q\))))) # (!\U_TECLADO|key_latched\(1) & 
-- (((\U_FSM_CONFIG|Mux2~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][3]~q\,
	datab => \U_FSM_CONFIG|ram_horas[1][3]~q\,
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_FSM_CONFIG|Mux2~0_combout\,
	combout => \U_FSM_CONFIG|Mux2~1_combout\);

-- Location: LCCOMB_X27_Y21_N12
\U_FSM_CONFIG|ram_horas[3][3]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[3][3]~4_combout\ = !\U_FSM_CONFIG|hora_temp\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(3),
	combout => \U_FSM_CONFIG|ram_horas[3][3]~4_combout\);

-- Location: FF_X27_Y21_N13
\U_FSM_CONFIG|ram_horas[3][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[3][3]~4_combout\,
	ena => \U_FSM_CONFIG|ram_horas[3][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[3][3]~q\);

-- Location: LCCOMB_X29_Y22_N4
\U_FSM_CONFIG|Selector16~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector16~1_combout\ = (\U_TECLADO|key_latched\(2) & (((!\U_FSM_CONFIG|ram_horas[3][3]~q\ & \U_FSM_CONFIG|usuario_sel[1]~0_combout\)))) # (!\U_TECLADO|key_latched\(2) & (\U_FSM_CONFIG|Mux2~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(2),
	datab => \U_FSM_CONFIG|Mux2~1_combout\,
	datac => \U_FSM_CONFIG|ram_horas[3][3]~q\,
	datad => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	combout => \U_FSM_CONFIG|Selector16~1_combout\);

-- Location: LCCOMB_X28_Y22_N10
\U_FSM_CONFIG|Selector16~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector16~2_combout\ = (\U_FSM_CONFIG|hora_temp\(3) & ((\U_FSM_CONFIG|Selector17~1_combout\) # ((\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & \U_FSM_CONFIG|Selector16~1_combout\)))) # (!\U_FSM_CONFIG|hora_temp\(3) & 
-- (\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & ((\U_FSM_CONFIG|Selector16~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(3),
	datab => \U_FSM_CONFIG|usuario_sel[1]~1_combout\,
	datac => \U_FSM_CONFIG|Selector17~1_combout\,
	datad => \U_FSM_CONFIG|Selector16~1_combout\,
	combout => \U_FSM_CONFIG|Selector16~2_combout\);

-- Location: LCCOMB_X27_Y22_N22
\U_FSM_CONFIG|Mux32~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~9_combout\ = (!\U_TECLADO|key_latched\(1) & (!\U_TECLADO|key_latched\(2) & (\U_TECLADO|key_latched\(3) & !\U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_TECLADO|key_latched\(2),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux32~9_combout\);

-- Location: LCCOMB_X28_Y22_N20
\U_FSM_CONFIG|Selector16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector16~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (\U_FSM_CONFIG|pulso_tecla~0_combout\ & (\U_FSM_CONFIG|hora_temp\(3) $ (\U_FSM_CONFIG|Mux32~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(3),
	datab => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datac => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datad => \U_FSM_CONFIG|Mux32~9_combout\,
	combout => \U_FSM_CONFIG|Selector16~0_combout\);

-- Location: LCCOMB_X29_Y22_N2
\U_FSM_CONFIG|Mux12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux12~0_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & (((\U_FSM_CONFIG|usuario_sel\(0))))) # (!\U_FSM_CONFIG|usuario_sel\(1) & ((\U_FSM_CONFIG|usuario_sel\(0) & ((!\U_FSM_CONFIG|ram_horas[1][3]~q\))) # (!\U_FSM_CONFIG|usuario_sel\(0) & 
-- (!\U_FSM_CONFIG|ram_horas[0][3]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000111110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[0][3]~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|usuario_sel\(0),
	datad => \U_FSM_CONFIG|ram_horas[1][3]~q\,
	combout => \U_FSM_CONFIG|Mux12~0_combout\);

-- Location: LCCOMB_X29_Y22_N24
\U_FSM_CONFIG|Mux12~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux12~1_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & ((\U_FSM_CONFIG|Mux12~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[3][3]~q\))) # (!\U_FSM_CONFIG|Mux12~0_combout\ & (!\U_FSM_CONFIG|ram_horas[2][3]~q\)))) # (!\U_FSM_CONFIG|usuario_sel\(1) & 
-- (((\U_FSM_CONFIG|Mux12~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][3]~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|ram_horas[3][3]~q\,
	datad => \U_FSM_CONFIG|Mux12~0_combout\,
	combout => \U_FSM_CONFIG|Mux12~1_combout\);

-- Location: LCCOMB_X28_Y22_N6
\U_FSM_CONFIG|Selector16~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector16~3_combout\ = (\U_FSM_CONFIG|Selector16~2_combout\) # ((\U_FSM_CONFIG|Selector16~0_combout\) # ((\U_FSM_CONFIG|Selector19~9_combout\ & \U_FSM_CONFIG|Mux12~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector16~2_combout\,
	datab => \U_FSM_CONFIG|Selector16~0_combout\,
	datac => \U_FSM_CONFIG|Selector19~9_combout\,
	datad => \U_FSM_CONFIG|Mux12~1_combout\,
	combout => \U_FSM_CONFIG|Selector16~3_combout\);

-- Location: FF_X28_Y22_N7
\U_FSM_CONFIG|hora_temp[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector16~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|hora_temp\(3));

-- Location: LCCOMB_X28_Y20_N26
\U_FSM_CONFIG|ram_horas[1][3]~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[1][3]~9_combout\ = !\U_FSM_CONFIG|hora_temp\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(3),
	combout => \U_FSM_CONFIG|ram_horas[1][3]~9_combout\);

-- Location: FF_X28_Y20_N27
\U_FSM_CONFIG|ram_horas[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[1][3]~9_combout\,
	ena => \U_FSM_CONFIG|ram_horas[1][0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[1][3]~q\);

-- Location: CLKCTRL_G8
\U_DIV|out1~clkctrl\ : cycloneiii_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \U_DIV|out1~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \U_DIV|out1~clkctrl_outclk\);

-- Location: IOIBUF_X0_Y24_N1
\UP_DOWN~input\ : cycloneiii_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_UP_DOWN,
	o => \UP_DOWN~input_o\);

-- Location: LCCOMB_X27_Y24_N8
\U_CONTADOR|Add1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~0_combout\ = \U_CONTADOR|cnt_int\(0) $ (VCC)
-- \U_CONTADOR|Add1~1\ = CARRY(\U_CONTADOR|cnt_int\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(0),
	datad => VCC,
	combout => \U_CONTADOR|Add1~0_combout\,
	cout => \U_CONTADOR|Add1~1\);

-- Location: LCCOMB_X29_Y24_N0
\U_CONTADOR|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~0_combout\ = \U_CONTADOR|cnt_int\(0) $ (VCC)
-- \U_CONTADOR|Add0~1\ = CARRY(\U_CONTADOR|cnt_int\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(0),
	datad => VCC,
	combout => \U_CONTADOR|Add0~0_combout\,
	cout => \U_CONTADOR|Add0~1\);

-- Location: LCCOMB_X28_Y24_N2
\U_CONTADOR|cnt_int~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int~6_combout\ = (!\UP_DOWN~input_o\ & \U_CONTADOR|Add0~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UP_DOWN~input_o\,
	datac => \U_CONTADOR|Add0~0_combout\,
	combout => \U_CONTADOR|cnt_int~6_combout\);

-- Location: LCCOMB_X28_Y24_N8
\U_CONTADOR|cnt_int~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int~7_combout\ = (!\U_CONTADOR|cnt_int[1]~1_combout\ & ((\U_CONTADOR|cnt_int~6_combout\) # ((\U_CONTADOR|Add1~0_combout\ & \U_CONTADOR|Add0~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|Add1~0_combout\,
	datab => \U_CONTADOR|Add0~16_combout\,
	datac => \U_CONTADOR|cnt_int~6_combout\,
	datad => \U_CONTADOR|cnt_int[1]~1_combout\,
	combout => \U_CONTADOR|cnt_int~7_combout\);

-- Location: FF_X28_Y24_N9
\U_CONTADOR|cnt_int[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|cnt_int~7_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(0));

-- Location: LCCOMB_X27_Y24_N10
\U_CONTADOR|Add1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~2_combout\ = (\U_CONTADOR|cnt_int\(1) & (\U_CONTADOR|Add1~1\ & VCC)) # (!\U_CONTADOR|cnt_int\(1) & (!\U_CONTADOR|Add1~1\))
-- \U_CONTADOR|Add1~3\ = CARRY((!\U_CONTADOR|cnt_int\(1) & !\U_CONTADOR|Add1~1\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(1),
	datad => VCC,
	cin => \U_CONTADOR|Add1~1\,
	combout => \U_CONTADOR|Add1~2_combout\,
	cout => \U_CONTADOR|Add1~3\);

-- Location: LCCOMB_X29_Y24_N2
\U_CONTADOR|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~2_combout\ = (\U_CONTADOR|cnt_int\(1) & (!\U_CONTADOR|Add0~1\)) # (!\U_CONTADOR|cnt_int\(1) & ((\U_CONTADOR|Add0~1\) # (GND)))
-- \U_CONTADOR|Add0~3\ = CARRY((!\U_CONTADOR|Add0~1\) # (!\U_CONTADOR|cnt_int\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(1),
	datad => VCC,
	cin => \U_CONTADOR|Add0~1\,
	combout => \U_CONTADOR|Add0~2_combout\,
	cout => \U_CONTADOR|Add0~3\);

-- Location: LCCOMB_X28_Y24_N22
\U_CONTADOR|Add0~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~19_combout\ = (\U_CONTADOR|Add1~2_combout\ & ((\U_CONTADOR|Add0~16_combout\) # ((!\UP_DOWN~input_o\ & \U_CONTADOR|Add0~2_combout\)))) # (!\U_CONTADOR|Add1~2_combout\ & (((!\UP_DOWN~input_o\ & \U_CONTADOR|Add0~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|Add1~2_combout\,
	datab => \U_CONTADOR|Add0~16_combout\,
	datac => \UP_DOWN~input_o\,
	datad => \U_CONTADOR|Add0~2_combout\,
	combout => \U_CONTADOR|Add0~19_combout\);

-- Location: FF_X28_Y24_N23
\U_CONTADOR|cnt_int[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|Add0~19_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(1));

-- Location: LCCOMB_X27_Y24_N30
\U_CONTADOR|Equal1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Equal1~0_combout\ = (!\U_CONTADOR|cnt_int\(1) & (!\U_CONTADOR|cnt_int\(3) & (!\U_CONTADOR|cnt_int\(0) & !\U_CONTADOR|cnt_int\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(1),
	datab => \U_CONTADOR|cnt_int\(3),
	datac => \U_CONTADOR|cnt_int\(0),
	datad => \U_CONTADOR|cnt_int\(6),
	combout => \U_CONTADOR|Equal1~0_combout\);

-- Location: LCCOMB_X27_Y24_N12
\U_CONTADOR|Add1~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~4_combout\ = (\U_CONTADOR|cnt_int\(2) & ((GND) # (!\U_CONTADOR|Add1~3\))) # (!\U_CONTADOR|cnt_int\(2) & (\U_CONTADOR|Add1~3\ $ (GND)))
-- \U_CONTADOR|Add1~5\ = CARRY((\U_CONTADOR|cnt_int\(2)) # (!\U_CONTADOR|Add1~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110011001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(2),
	datad => VCC,
	cin => \U_CONTADOR|Add1~3\,
	combout => \U_CONTADOR|Add1~4_combout\,
	cout => \U_CONTADOR|Add1~5\);

-- Location: LCCOMB_X27_Y24_N14
\U_CONTADOR|Add1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~6_combout\ = (\U_CONTADOR|cnt_int\(3) & (\U_CONTADOR|Add1~5\ & VCC)) # (!\U_CONTADOR|cnt_int\(3) & (!\U_CONTADOR|Add1~5\))
-- \U_CONTADOR|Add1~7\ = CARRY((!\U_CONTADOR|cnt_int\(3) & !\U_CONTADOR|Add1~5\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(3),
	datad => VCC,
	cin => \U_CONTADOR|Add1~5\,
	combout => \U_CONTADOR|Add1~6_combout\,
	cout => \U_CONTADOR|Add1~7\);

-- Location: LCCOMB_X27_Y24_N16
\U_CONTADOR|Add1~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~8_combout\ = (\U_CONTADOR|cnt_int\(4) & ((GND) # (!\U_CONTADOR|Add1~7\))) # (!\U_CONTADOR|cnt_int\(4) & (\U_CONTADOR|Add1~7\ $ (GND)))
-- \U_CONTADOR|Add1~9\ = CARRY((\U_CONTADOR|cnt_int\(4)) # (!\U_CONTADOR|Add1~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(4),
	datad => VCC,
	cin => \U_CONTADOR|Add1~7\,
	combout => \U_CONTADOR|Add1~8_combout\,
	cout => \U_CONTADOR|Add1~9\);

-- Location: LCCOMB_X27_Y24_N18
\U_CONTADOR|Add1~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~10_combout\ = (\U_CONTADOR|cnt_int\(5) & (\U_CONTADOR|Add1~9\ & VCC)) # (!\U_CONTADOR|cnt_int\(5) & (!\U_CONTADOR|Add1~9\))
-- \U_CONTADOR|Add1~11\ = CARRY((!\U_CONTADOR|cnt_int\(5) & !\U_CONTADOR|Add1~9\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(5),
	datad => VCC,
	cin => \U_CONTADOR|Add1~9\,
	combout => \U_CONTADOR|Add1~10_combout\,
	cout => \U_CONTADOR|Add1~11\);

-- Location: LCCOMB_X29_Y24_N8
\U_CONTADOR|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~8_combout\ = (\U_CONTADOR|cnt_int\(4) & (\U_CONTADOR|Add0~7\ $ (GND))) # (!\U_CONTADOR|cnt_int\(4) & (!\U_CONTADOR|Add0~7\ & VCC))
-- \U_CONTADOR|Add0~9\ = CARRY((\U_CONTADOR|cnt_int\(4) & !\U_CONTADOR|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(4),
	datad => VCC,
	cin => \U_CONTADOR|Add0~7\,
	combout => \U_CONTADOR|Add0~8_combout\,
	cout => \U_CONTADOR|Add0~9\);

-- Location: LCCOMB_X29_Y24_N10
\U_CONTADOR|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~10_combout\ = (\U_CONTADOR|cnt_int\(5) & (!\U_CONTADOR|Add0~9\)) # (!\U_CONTADOR|cnt_int\(5) & ((\U_CONTADOR|Add0~9\) # (GND)))
-- \U_CONTADOR|Add0~11\ = CARRY((!\U_CONTADOR|Add0~9\) # (!\U_CONTADOR|cnt_int\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(5),
	datad => VCC,
	cin => \U_CONTADOR|Add0~9\,
	combout => \U_CONTADOR|Add0~10_combout\,
	cout => \U_CONTADOR|Add0~11\);

-- Location: LCCOMB_X27_Y24_N4
\U_CONTADOR|cnt_int~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int~2_combout\ = (!\U_CONTADOR|cnt_int[1]~1_combout\ & ((\UP_DOWN~input_o\ & (\U_CONTADOR|Add1~10_combout\)) # (!\UP_DOWN~input_o\ & ((\U_CONTADOR|Add0~10_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UP_DOWN~input_o\,
	datab => \U_CONTADOR|Add1~10_combout\,
	datac => \U_CONTADOR|cnt_int[1]~1_combout\,
	datad => \U_CONTADOR|Add0~10_combout\,
	combout => \U_CONTADOR|cnt_int~2_combout\);

-- Location: FF_X27_Y24_N5
\U_CONTADOR|cnt_int[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|cnt_int~2_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(5));

-- Location: LCCOMB_X29_Y24_N12
\U_CONTADOR|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~12_combout\ = (\U_CONTADOR|cnt_int\(6) & (\U_CONTADOR|Add0~11\ $ (GND))) # (!\U_CONTADOR|cnt_int\(6) & (!\U_CONTADOR|Add0~11\ & VCC))
-- \U_CONTADOR|Add0~13\ = CARRY((\U_CONTADOR|cnt_int\(6) & !\U_CONTADOR|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(6),
	datad => VCC,
	cin => \U_CONTADOR|Add0~11\,
	combout => \U_CONTADOR|Add0~12_combout\,
	cout => \U_CONTADOR|Add0~13\);

-- Location: LCCOMB_X29_Y24_N14
\U_CONTADOR|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~14_combout\ = \U_CONTADOR|cnt_int\(7) $ (\U_CONTADOR|Add0~13\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(7),
	cin => \U_CONTADOR|Add0~13\,
	combout => \U_CONTADOR|Add0~14_combout\);

-- Location: LCCOMB_X27_Y24_N20
\U_CONTADOR|Add1~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~12_combout\ = (\U_CONTADOR|cnt_int\(6) & ((GND) # (!\U_CONTADOR|Add1~11\))) # (!\U_CONTADOR|cnt_int\(6) & (\U_CONTADOR|Add1~11\ $ (GND)))
-- \U_CONTADOR|Add1~13\ = CARRY((\U_CONTADOR|cnt_int\(6)) # (!\U_CONTADOR|Add1~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101010101111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(6),
	datad => VCC,
	cin => \U_CONTADOR|Add1~11\,
	combout => \U_CONTADOR|Add1~12_combout\,
	cout => \U_CONTADOR|Add1~13\);

-- Location: LCCOMB_X27_Y24_N22
\U_CONTADOR|Add1~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add1~14_combout\ = \U_CONTADOR|cnt_int\(7) $ (!\U_CONTADOR|Add1~13\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111000011",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(7),
	cin => \U_CONTADOR|Add1~13\,
	combout => \U_CONTADOR|Add1~14_combout\);

-- Location: LCCOMB_X28_Y24_N0
\U_CONTADOR|cnt_int~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int~3_combout\ = (!\U_CONTADOR|cnt_int[1]~1_combout\ & ((\UP_DOWN~input_o\ & ((\U_CONTADOR|Add1~14_combout\))) # (!\UP_DOWN~input_o\ & (\U_CONTADOR|Add0~14_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int[1]~1_combout\,
	datab => \UP_DOWN~input_o\,
	datac => \U_CONTADOR|Add0~14_combout\,
	datad => \U_CONTADOR|Add1~14_combout\,
	combout => \U_CONTADOR|cnt_int~3_combout\);

-- Location: FF_X28_Y24_N1
\U_CONTADOR|cnt_int[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|cnt_int~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(7));

-- Location: LCCOMB_X27_Y24_N0
\U_CONTADOR|cnt_int[1]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int[1]~0_combout\ = (!\UP_DOWN~input_o\ & (\U_CONTADOR|cnt_int\(7) & (\U_CONTADOR|cnt_int\(5) & \U_CONTADOR|cnt_int\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UP_DOWN~input_o\,
	datab => \U_CONTADOR|cnt_int\(7),
	datac => \U_CONTADOR|cnt_int\(5),
	datad => \U_CONTADOR|cnt_int\(4),
	combout => \U_CONTADOR|cnt_int[1]~0_combout\);

-- Location: LCCOMB_X27_Y24_N2
\U_CONTADOR|cnt_int[1]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int[1]~1_combout\ = (\U_CONTADOR|cnt_int\(2) & (\U_CONTADOR|Equal1~0_combout\ & \U_CONTADOR|cnt_int[1]~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(2),
	datac => \U_CONTADOR|Equal1~0_combout\,
	datad => \U_CONTADOR|cnt_int[1]~0_combout\,
	combout => \U_CONTADOR|cnt_int[1]~1_combout\);

-- Location: LCCOMB_X29_Y24_N4
\U_CONTADOR|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~4_combout\ = (\U_CONTADOR|cnt_int\(2) & (\U_CONTADOR|Add0~3\ $ (GND))) # (!\U_CONTADOR|cnt_int\(2) & (!\U_CONTADOR|Add0~3\ & VCC))
-- \U_CONTADOR|Add0~5\ = CARRY((\U_CONTADOR|cnt_int\(2) & !\U_CONTADOR|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|cnt_int\(2),
	datad => VCC,
	cin => \U_CONTADOR|Add0~3\,
	combout => \U_CONTADOR|Add0~4_combout\,
	cout => \U_CONTADOR|Add0~5\);

-- Location: LCCOMB_X28_Y24_N28
\U_CONTADOR|cnt_int~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int~5_combout\ = (!\U_CONTADOR|cnt_int[1]~1_combout\ & ((\UP_DOWN~input_o\ & (\U_CONTADOR|Add1~4_combout\)) # (!\UP_DOWN~input_o\ & ((\U_CONTADOR|Add0~4_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int[1]~1_combout\,
	datab => \U_CONTADOR|Add1~4_combout\,
	datac => \UP_DOWN~input_o\,
	datad => \U_CONTADOR|Add0~4_combout\,
	combout => \U_CONTADOR|cnt_int~5_combout\);

-- Location: FF_X28_Y24_N29
\U_CONTADOR|cnt_int[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|cnt_int~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(2));

-- Location: LCCOMB_X29_Y24_N6
\U_CONTADOR|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~6_combout\ = (\U_CONTADOR|cnt_int\(3) & (!\U_CONTADOR|Add0~5\)) # (!\U_CONTADOR|cnt_int\(3) & ((\U_CONTADOR|Add0~5\) # (GND)))
-- \U_CONTADOR|Add0~7\ = CARRY((!\U_CONTADOR|Add0~5\) # (!\U_CONTADOR|cnt_int\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(3),
	datad => VCC,
	cin => \U_CONTADOR|Add0~5\,
	combout => \U_CONTADOR|Add0~6_combout\,
	cout => \U_CONTADOR|Add0~7\);

-- Location: LCCOMB_X28_Y24_N14
\U_CONTADOR|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~18_combout\ = (\U_CONTADOR|Add0~6_combout\ & (((\U_CONTADOR|Add0~16_combout\ & \U_CONTADOR|Add1~6_combout\)) # (!\UP_DOWN~input_o\))) # (!\U_CONTADOR|Add0~6_combout\ & (\U_CONTADOR|Add0~16_combout\ & ((\U_CONTADOR|Add1~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|Add0~6_combout\,
	datab => \U_CONTADOR|Add0~16_combout\,
	datac => \UP_DOWN~input_o\,
	datad => \U_CONTADOR|Add1~6_combout\,
	combout => \U_CONTADOR|Add0~18_combout\);

-- Location: FF_X28_Y24_N15
\U_CONTADOR|cnt_int[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|Add0~18_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(3));

-- Location: LCCOMB_X28_Y24_N20
\U_CONTADOR|cnt_int~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|cnt_int~4_combout\ = (!\U_CONTADOR|cnt_int[1]~1_combout\ & ((\UP_DOWN~input_o\ & ((\U_CONTADOR|Add1~8_combout\))) # (!\UP_DOWN~input_o\ & (\U_CONTADOR|Add0~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UP_DOWN~input_o\,
	datab => \U_CONTADOR|Add0~8_combout\,
	datac => \U_CONTADOR|Add1~8_combout\,
	datad => \U_CONTADOR|cnt_int[1]~1_combout\,
	combout => \U_CONTADOR|cnt_int~4_combout\);

-- Location: FF_X28_Y24_N21
\U_CONTADOR|cnt_int[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|cnt_int~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(4));

-- Location: LCCOMB_X27_Y24_N24
\U_CONTADOR|Equal1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Equal1~1_combout\ = (!\U_CONTADOR|cnt_int\(4) & (!\U_CONTADOR|cnt_int\(7) & (!\U_CONTADOR|cnt_int\(5) & !\U_CONTADOR|cnt_int\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(4),
	datab => \U_CONTADOR|cnt_int\(7),
	datac => \U_CONTADOR|cnt_int\(5),
	datad => \U_CONTADOR|cnt_int\(2),
	combout => \U_CONTADOR|Equal1~1_combout\);

-- Location: LCCOMB_X28_Y24_N16
\U_CONTADOR|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~16_combout\ = (\UP_DOWN~input_o\ & ((!\U_CONTADOR|Equal1~0_combout\) # (!\U_CONTADOR|Equal1~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_CONTADOR|Equal1~1_combout\,
	datac => \UP_DOWN~input_o\,
	datad => \U_CONTADOR|Equal1~0_combout\,
	combout => \U_CONTADOR|Add0~16_combout\);

-- Location: LCCOMB_X28_Y24_N30
\U_CONTADOR|Add0~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|Add0~17_combout\ = (\UP_DOWN~input_o\ & (\U_CONTADOR|Add0~16_combout\ & ((\U_CONTADOR|Add1~12_combout\)))) # (!\UP_DOWN~input_o\ & ((\U_CONTADOR|Add0~12_combout\) # ((\U_CONTADOR|Add0~16_combout\ & \U_CONTADOR|Add1~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \UP_DOWN~input_o\,
	datab => \U_CONTADOR|Add0~16_combout\,
	datac => \U_CONTADOR|Add0~12_combout\,
	datad => \U_CONTADOR|Add1~12_combout\,
	combout => \U_CONTADOR|Add0~17_combout\);

-- Location: FF_X28_Y24_N31
\U_CONTADOR|cnt_int[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \U_DIV|out1~clkctrl_outclk\,
	d => \U_CONTADOR|Add0~17_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_CONTADOR|cnt_int\(6));

-- Location: LCCOMB_X28_Y24_N24
\U_CONTADOR|horario_id[1]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|horario_id[1]~5_combout\ = (\U_CONTADOR|cnt_int\(3) & (\U_CONTADOR|cnt_int\(4) & ((\U_CONTADOR|cnt_int\(1)) # (\U_CONTADOR|cnt_int\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(1),
	datab => \U_CONTADOR|cnt_int\(3),
	datac => \U_CONTADOR|cnt_int\(4),
	datad => \U_CONTADOR|cnt_int\(2),
	combout => \U_CONTADOR|horario_id[1]~5_combout\);

-- Location: LCCOMB_X28_Y24_N6
\U_CONTADOR|horario_id[1]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|horario_id[1]~6_combout\ = (\U_CONTADOR|cnt_int\(7)) # ((\U_CONTADOR|cnt_int\(6) & ((\U_CONTADOR|cnt_int\(5)) # (\U_CONTADOR|horario_id[1]~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(6),
	datab => \U_CONTADOR|cnt_int\(7),
	datac => \U_CONTADOR|cnt_int\(5),
	datad => \U_CONTADOR|horario_id[1]~5_combout\,
	combout => \U_CONTADOR|horario_id[1]~6_combout\);

-- Location: LCCOMB_X28_Y20_N30
\U_FSM_CONFIG|Mux52~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux52~0_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & ((!\U_FSM_CONFIG|ram_horas[1][3]~q\))) # (!\U_CONTADOR|horario_id[1]~6_combout\ & (!\U_FSM_CONFIG|ram_horas[1][1]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|ram_horas[1][1]~q\,
	datac => \U_FSM_CONFIG|ram_horas[1][3]~q\,
	datad => \U_CONTADOR|horario_id[1]~6_combout\,
	combout => \U_FSM_CONFIG|Mux52~0_combout\);

-- Location: LCCOMB_X28_Y24_N12
\U_CONTADOR|horario_id[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|horario_id[0]~1_combout\ = (\U_CONTADOR|cnt_int\(3) & ((\U_CONTADOR|cnt_int\(1)) # (\U_CONTADOR|cnt_int\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(1),
	datac => \U_CONTADOR|cnt_int\(3),
	datad => \U_CONTADOR|cnt_int\(2),
	combout => \U_CONTADOR|horario_id[0]~1_combout\);

-- Location: LCCOMB_X28_Y24_N10
\U_CONTADOR|horario_id[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|horario_id[0]~0_combout\ = (\U_CONTADOR|cnt_int\(0) & ((\U_CONTADOR|cnt_int\(1) & ((\U_CONTADOR|cnt_int\(2)))) # (!\U_CONTADOR|cnt_int\(1) & (\U_CONTADOR|cnt_int\(3))))) # (!\U_CONTADOR|cnt_int\(0) & (\U_CONTADOR|cnt_int\(3) & 
-- (\U_CONTADOR|cnt_int\(1) $ (!\U_CONTADOR|cnt_int\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(3),
	datab => \U_CONTADOR|cnt_int\(0),
	datac => \U_CONTADOR|cnt_int\(1),
	datad => \U_CONTADOR|cnt_int\(2),
	combout => \U_CONTADOR|horario_id[0]~0_combout\);

-- Location: LCCOMB_X28_Y24_N4
\U_CONTADOR|horario_id[0]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|horario_id[0]~3_combout\ = (\U_CONTADOR|horario_id[0]~1_combout\ & ((\U_CONTADOR|cnt_int\(4)) # ((!\U_CONTADOR|cnt_int\(6))))) # (!\U_CONTADOR|horario_id[0]~1_combout\ & (!\U_CONTADOR|cnt_int\(6) & ((\U_CONTADOR|cnt_int\(4)) # 
-- (\U_CONTADOR|horario_id[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111110001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|horario_id[0]~1_combout\,
	datab => \U_CONTADOR|cnt_int\(4),
	datac => \U_CONTADOR|cnt_int\(6),
	datad => \U_CONTADOR|horario_id[0]~0_combout\,
	combout => \U_CONTADOR|horario_id[0]~3_combout\);

-- Location: LCCOMB_X28_Y24_N18
\U_CONTADOR|horario_id[0]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|horario_id[0]~2_combout\ = (\U_CONTADOR|cnt_int\(6)) # ((!\U_CONTADOR|cnt_int\(4) & (\U_CONTADOR|horario_id[0]~1_combout\ $ (\U_CONTADOR|horario_id[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|horario_id[0]~1_combout\,
	datab => \U_CONTADOR|cnt_int\(4),
	datac => \U_CONTADOR|cnt_int\(6),
	datad => \U_CONTADOR|horario_id[0]~0_combout\,
	combout => \U_CONTADOR|horario_id[0]~2_combout\);

-- Location: LCCOMB_X28_Y24_N26
\U_CONTADOR|horario_id[0]~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONTADOR|horario_id[0]~4_combout\ = (\U_CONTADOR|cnt_int\(5) & ((\U_CONTADOR|cnt_int\(7)) # ((\U_CONTADOR|horario_id[0]~3_combout\ & !\U_CONTADOR|horario_id[0]~2_combout\)))) # (!\U_CONTADOR|cnt_int\(5) & ((\U_CONTADOR|horario_id[0]~3_combout\ & 
-- (\U_CONTADOR|cnt_int\(7))) # (!\U_CONTADOR|horario_id[0]~3_combout\ & ((\U_CONTADOR|horario_id[0]~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101111101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|cnt_int\(7),
	datab => \U_CONTADOR|cnt_int\(5),
	datac => \U_CONTADOR|horario_id[0]~3_combout\,
	datad => \U_CONTADOR|horario_id[0]~2_combout\,
	combout => \U_CONTADOR|horario_id[0]~4_combout\);

-- Location: LCCOMB_X27_Y21_N26
\U_FSM_CONFIG|ram_horas[2][2]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[2][2]~13_combout\ = !\U_FSM_CONFIG|hora_temp\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(2),
	combout => \U_FSM_CONFIG|ram_horas[2][2]~13_combout\);

-- Location: FF_X27_Y21_N27
\U_FSM_CONFIG|ram_horas[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[2][2]~13_combout\,
	ena => \U_FSM_CONFIG|ram_horas[2][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[2][2]~q\);

-- Location: LCCOMB_X28_Y20_N8
\U_FSM_CONFIG|ram_horas[0][2]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[0][2]~5_combout\ = !\U_FSM_CONFIG|hora_temp\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|hora_temp\(2),
	combout => \U_FSM_CONFIG|ram_horas[0][2]~5_combout\);

-- Location: FF_X28_Y20_N9
\U_FSM_CONFIG|ram_horas[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[0][2]~5_combout\,
	ena => \U_FSM_CONFIG|ram_horas[0][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[0][2]~q\);

-- Location: LCCOMB_X27_Y21_N0
\U_FSM_CONFIG|Mux13~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux13~0_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & (((\U_FSM_CONFIG|usuario_sel\(0))) # (!\U_FSM_CONFIG|ram_horas[2][2]~q\))) # (!\U_FSM_CONFIG|usuario_sel\(1) & (((!\U_FSM_CONFIG|ram_horas[0][2]~q\ & !\U_FSM_CONFIG|usuario_sel\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110001000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][2]~q\,
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|ram_horas[0][2]~q\,
	datad => \U_FSM_CONFIG|usuario_sel\(0),
	combout => \U_FSM_CONFIG|Mux13~0_combout\);

-- Location: LCCOMB_X27_Y21_N2
\U_FSM_CONFIG|ram_horas[3][2]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[3][2]~17_combout\ = !\U_FSM_CONFIG|hora_temp\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(2),
	combout => \U_FSM_CONFIG|ram_horas[3][2]~17_combout\);

-- Location: FF_X27_Y21_N3
\U_FSM_CONFIG|ram_horas[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[3][2]~17_combout\,
	ena => \U_FSM_CONFIG|ram_horas[3][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[3][2]~q\);

-- Location: LCCOMB_X27_Y21_N22
\U_FSM_CONFIG|Mux13~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux13~1_combout\ = (\U_FSM_CONFIG|usuario_sel\(0) & ((\U_FSM_CONFIG|Mux13~0_combout\ & (!\U_FSM_CONFIG|ram_horas[3][2]~q\)) # (!\U_FSM_CONFIG|Mux13~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[1][2]~q\))))) # (!\U_FSM_CONFIG|usuario_sel\(0) & 
-- (\U_FSM_CONFIG|Mux13~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110001101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(0),
	datab => \U_FSM_CONFIG|Mux13~0_combout\,
	datac => \U_FSM_CONFIG|ram_horas[3][2]~q\,
	datad => \U_FSM_CONFIG|ram_horas[1][2]~q\,
	combout => \U_FSM_CONFIG|Mux13~1_combout\);

-- Location: LCCOMB_X27_Y22_N12
\U_FSM_CONFIG|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux3~0_combout\ = (\U_TECLADO|key_latched\(0) & (((\U_TECLADO|key_latched\(1))))) # (!\U_TECLADO|key_latched\(0) & ((\U_TECLADO|key_latched\(1) & (!\U_FSM_CONFIG|ram_horas[1][2]~q\)) # (!\U_TECLADO|key_latched\(1) & 
-- ((\U_FSM_CONFIG|hora_temp\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_FSM_CONFIG|ram_horas[1][2]~q\,
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_FSM_CONFIG|hora_temp\(2),
	combout => \U_FSM_CONFIG|Mux3~0_combout\);

-- Location: LCCOMB_X27_Y22_N26
\U_FSM_CONFIG|Mux3~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux3~1_combout\ = (\U_TECLADO|key_latched\(0) & ((\U_FSM_CONFIG|Mux3~0_combout\ & (!\U_FSM_CONFIG|ram_horas[2][2]~q\)) # (!\U_FSM_CONFIG|Mux3~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[0][2]~q\))))) # (!\U_TECLADO|key_latched\(0) & 
-- (((\U_FSM_CONFIG|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][2]~q\,
	datab => \U_TECLADO|key_latched\(0),
	datac => \U_FSM_CONFIG|ram_horas[0][2]~q\,
	datad => \U_FSM_CONFIG|Mux3~0_combout\,
	combout => \U_FSM_CONFIG|Mux3~1_combout\);

-- Location: LCCOMB_X27_Y22_N24
\U_FSM_CONFIG|Selector17~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector17~3_combout\ = (\U_TECLADO|key_latched\(2) & (\U_FSM_CONFIG|usuario_sel[1]~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[3][2]~q\)))) # (!\U_TECLADO|key_latched\(2) & (((\U_FSM_CONFIG|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	datab => \U_TECLADO|key_latched\(2),
	datac => \U_FSM_CONFIG|Mux3~1_combout\,
	datad => \U_FSM_CONFIG|ram_horas[3][2]~q\,
	combout => \U_FSM_CONFIG|Selector17~3_combout\);

-- Location: LCCOMB_X28_Y22_N26
\U_FSM_CONFIG|Selector17~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector17~4_combout\ = (\U_FSM_CONFIG|hora_temp\(2) & ((\U_FSM_CONFIG|Selector17~1_combout\) # ((\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & \U_FSM_CONFIG|Selector17~3_combout\)))) # (!\U_FSM_CONFIG|hora_temp\(2) & 
-- (\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & ((\U_FSM_CONFIG|Selector17~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(2),
	datab => \U_FSM_CONFIG|usuario_sel[1]~1_combout\,
	datac => \U_FSM_CONFIG|Selector17~1_combout\,
	datad => \U_FSM_CONFIG|Selector17~3_combout\,
	combout => \U_FSM_CONFIG|Selector17~4_combout\);

-- Location: LCCOMB_X27_Y22_N30
\U_FSM_CONFIG|Mux32~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~8_combout\ = (\U_TECLADO|key_latched\(1) & (\U_TECLADO|key_latched\(2) & (!\U_TECLADO|key_latched\(3) & \U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_TECLADO|key_latched\(2),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux32~8_combout\);

-- Location: LCCOMB_X28_Y22_N24
\U_FSM_CONFIG|Selector17~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector17~2_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (\U_FSM_CONFIG|pulso_tecla~0_combout\ & (\U_FSM_CONFIG|hora_temp\(2) $ (\U_FSM_CONFIG|Mux32~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(2),
	datab => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datac => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datad => \U_FSM_CONFIG|Mux32~8_combout\,
	combout => \U_FSM_CONFIG|Selector17~2_combout\);

-- Location: LCCOMB_X28_Y22_N28
\U_FSM_CONFIG|Selector17~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector17~5_combout\ = (\U_FSM_CONFIG|Selector17~4_combout\) # ((\U_FSM_CONFIG|Selector17~2_combout\) # ((\U_FSM_CONFIG|Selector19~9_combout\ & \U_FSM_CONFIG|Mux13~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector19~9_combout\,
	datab => \U_FSM_CONFIG|Mux13~1_combout\,
	datac => \U_FSM_CONFIG|Selector17~4_combout\,
	datad => \U_FSM_CONFIG|Selector17~2_combout\,
	combout => \U_FSM_CONFIG|Selector17~5_combout\);

-- Location: FF_X28_Y22_N29
\U_FSM_CONFIG|hora_temp[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector17~5_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|hora_temp\(2));

-- Location: LCCOMB_X28_Y20_N12
\U_FSM_CONFIG|ram_horas[1][2]~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[1][2]~11_combout\ = !\U_FSM_CONFIG|hora_temp\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|hora_temp\(2),
	combout => \U_FSM_CONFIG|ram_horas[1][2]~11_combout\);

-- Location: FF_X28_Y20_N13
\U_FSM_CONFIG|ram_horas[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[1][2]~11_combout\,
	ena => \U_FSM_CONFIG|ram_horas[1][0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[1][2]~q\);

-- Location: LCCOMB_X28_Y21_N8
\U_FSM_CONFIG|ram_horas[3][0]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[3][0]~18_combout\ = !\U_FSM_CONFIG|hora_temp\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|hora_temp\(0),
	combout => \U_FSM_CONFIG|ram_horas[3][0]~18_combout\);

-- Location: FF_X28_Y21_N9
\U_FSM_CONFIG|ram_horas[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[3][0]~18_combout\,
	ena => \U_FSM_CONFIG|ram_horas[3][0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[3][0]~q\);

-- Location: LCCOMB_X28_Y20_N24
\U_FSM_CONFIG|ram_horas[0][0]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[0][0]~7_combout\ = !\U_FSM_CONFIG|hora_temp\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(0),
	combout => \U_FSM_CONFIG|ram_horas[0][0]~7_combout\);

-- Location: FF_X28_Y20_N25
\U_FSM_CONFIG|ram_horas[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[0][0]~7_combout\,
	ena => \U_FSM_CONFIG|ram_horas[0][3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[0][0]~q\);

-- Location: LCCOMB_X28_Y21_N4
\U_FSM_CONFIG|ram_horas[2][0]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[2][0]~16_combout\ = !\U_FSM_CONFIG|hora_temp\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|hora_temp\(0),
	combout => \U_FSM_CONFIG|ram_horas[2][0]~16_combout\);

-- Location: FF_X27_Y20_N11
\U_FSM_CONFIG|ram_horas[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_horas[2][0]~16_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_horas[2][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[2][0]~q\);

-- Location: LCCOMB_X29_Y22_N20
\U_FSM_CONFIG|Mux15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux15~0_combout\ = (\U_FSM_CONFIG|usuario_sel\(0) & (\U_FSM_CONFIG|usuario_sel\(1))) # (!\U_FSM_CONFIG|usuario_sel\(0) & ((\U_FSM_CONFIG|usuario_sel\(1) & ((!\U_FSM_CONFIG|ram_horas[2][0]~q\))) # (!\U_FSM_CONFIG|usuario_sel\(1) & 
-- (!\U_FSM_CONFIG|ram_horas[0][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100111001101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(0),
	datab => \U_FSM_CONFIG|usuario_sel\(1),
	datac => \U_FSM_CONFIG|ram_horas[0][0]~q\,
	datad => \U_FSM_CONFIG|ram_horas[2][0]~q\,
	combout => \U_FSM_CONFIG|Mux15~0_combout\);

-- Location: LCCOMB_X29_Y22_N22
\U_FSM_CONFIG|Mux15~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux15~1_combout\ = (\U_FSM_CONFIG|usuario_sel\(0) & ((\U_FSM_CONFIG|Mux15~0_combout\ & (!\U_FSM_CONFIG|ram_horas[3][0]~q\)) # (!\U_FSM_CONFIG|Mux15~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[1][0]~q\))))) # (!\U_FSM_CONFIG|usuario_sel\(0) & 
-- (((\U_FSM_CONFIG|Mux15~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[3][0]~q\,
	datab => \U_FSM_CONFIG|ram_horas[1][0]~q\,
	datac => \U_FSM_CONFIG|usuario_sel\(0),
	datad => \U_FSM_CONFIG|Mux15~0_combout\,
	combout => \U_FSM_CONFIG|Mux15~1_combout\);

-- Location: LCCOMB_X27_Y22_N28
\U_FSM_CONFIG|Mux32~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~5_combout\ = (!\U_TECLADO|key_latched\(1) & (\U_TECLADO|key_latched\(2) & (!\U_TECLADO|key_latched\(3) & \U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_TECLADO|key_latched\(2),
	datac => \U_TECLADO|key_latched\(3),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux32~5_combout\);

-- Location: LCCOMB_X28_Y22_N4
\U_FSM_CONFIG|Selector19~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector19~4_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & (\U_FSM_CONFIG|pulso_tecla~0_combout\ & (\U_FSM_CONFIG|hora_temp\(0) $ (\U_FSM_CONFIG|Mux32~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(0),
	datab => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datac => \U_FSM_CONFIG|pulso_tecla~0_combout\,
	datad => \U_FSM_CONFIG|Mux32~5_combout\,
	combout => \U_FSM_CONFIG|Selector19~4_combout\);

-- Location: LCCOMB_X29_Y22_N10
\U_FSM_CONFIG|Mux5~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux5~1_combout\ = (\U_TECLADO|key_latched\(0) & (((\U_TECLADO|key_latched\(1))))) # (!\U_TECLADO|key_latched\(0) & ((\U_TECLADO|key_latched\(1) & (!\U_FSM_CONFIG|ram_horas[1][0]~q\)) # (!\U_TECLADO|key_latched\(1) & 
-- ((\U_FSM_CONFIG|hora_temp\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010110110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_FSM_CONFIG|ram_horas[1][0]~q\,
	datac => \U_TECLADO|key_latched\(1),
	datad => \U_FSM_CONFIG|hora_temp\(0),
	combout => \U_FSM_CONFIG|Mux5~1_combout\);

-- Location: LCCOMB_X29_Y22_N12
\U_FSM_CONFIG|Mux5~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux5~2_combout\ = (\U_TECLADO|key_latched\(0) & ((\U_FSM_CONFIG|Mux5~1_combout\ & (!\U_FSM_CONFIG|ram_horas[2][0]~q\)) # (!\U_FSM_CONFIG|Mux5~1_combout\ & ((!\U_FSM_CONFIG|ram_horas[0][0]~q\))))) # (!\U_TECLADO|key_latched\(0) & 
-- (((\U_FSM_CONFIG|Mux5~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(0),
	datab => \U_FSM_CONFIG|ram_horas[2][0]~q\,
	datac => \U_FSM_CONFIG|ram_horas[0][0]~q\,
	datad => \U_FSM_CONFIG|Mux5~1_combout\,
	combout => \U_FSM_CONFIG|Mux5~2_combout\);

-- Location: LCCOMB_X29_Y22_N6
\U_FSM_CONFIG|Selector19~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector19~5_combout\ = (\U_TECLADO|key_latched\(2) & (!\U_FSM_CONFIG|ram_horas[3][0]~q\ & (\U_FSM_CONFIG|usuario_sel[1]~0_combout\))) # (!\U_TECLADO|key_latched\(2) & (((\U_FSM_CONFIG|Mux5~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[3][0]~q\,
	datab => \U_FSM_CONFIG|usuario_sel[1]~0_combout\,
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_FSM_CONFIG|Mux5~2_combout\,
	combout => \U_FSM_CONFIG|Selector19~5_combout\);

-- Location: LCCOMB_X28_Y22_N2
\U_FSM_CONFIG|Selector19~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector19~6_combout\ = (\U_FSM_CONFIG|hora_temp\(0) & ((\U_FSM_CONFIG|Selector17~1_combout\) # ((\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & \U_FSM_CONFIG|Selector19~5_combout\)))) # (!\U_FSM_CONFIG|hora_temp\(0) & 
-- (\U_FSM_CONFIG|usuario_sel[1]~1_combout\ & ((\U_FSM_CONFIG|Selector19~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|hora_temp\(0),
	datab => \U_FSM_CONFIG|usuario_sel[1]~1_combout\,
	datac => \U_FSM_CONFIG|Selector17~1_combout\,
	datad => \U_FSM_CONFIG|Selector19~5_combout\,
	combout => \U_FSM_CONFIG|Selector19~6_combout\);

-- Location: LCCOMB_X28_Y22_N12
\U_FSM_CONFIG|Selector19~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector19~7_combout\ = (\U_FSM_CONFIG|Selector19~4_combout\) # ((\U_FSM_CONFIG|Selector19~6_combout\) # ((\U_FSM_CONFIG|Selector19~9_combout\ & \U_FSM_CONFIG|Mux15~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector19~9_combout\,
	datab => \U_FSM_CONFIG|Mux15~1_combout\,
	datac => \U_FSM_CONFIG|Selector19~4_combout\,
	datad => \U_FSM_CONFIG|Selector19~6_combout\,
	combout => \U_FSM_CONFIG|Selector19~7_combout\);

-- Location: FF_X28_Y22_N13
\U_FSM_CONFIG|hora_temp[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector19~7_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM|ALT_INV_state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|hora_temp\(0));

-- Location: LCCOMB_X28_Y20_N22
\U_FSM_CONFIG|ram_horas[1][0]~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_horas[1][0]~12_combout\ = !\U_FSM_CONFIG|hora_temp\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|hora_temp\(0),
	combout => \U_FSM_CONFIG|ram_horas[1][0]~12_combout\);

-- Location: FF_X28_Y20_N23
\U_FSM_CONFIG|ram_horas[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_horas[1][0]~12_combout\,
	ena => \U_FSM_CONFIG|ram_horas[1][0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_horas[1][0]~q\);

-- Location: LCCOMB_X28_Y20_N0
\U_FSM_CONFIG|Mux52~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux52~1_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & (!\U_FSM_CONFIG|ram_horas[1][2]~q\)) # (!\U_CONTADOR|horario_id[1]~6_combout\ & ((!\U_FSM_CONFIG|ram_horas[1][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[1][2]~q\,
	datac => \U_FSM_CONFIG|ram_horas[1][0]~q\,
	datad => \U_CONTADOR|horario_id[1]~6_combout\,
	combout => \U_FSM_CONFIG|Mux52~1_combout\);

-- Location: LCCOMB_X28_Y19_N6
\U_FSM_CONFIG|usuarios_on[1]~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[1]~6_combout\ = (\U_FSM_CONFIG|usuario_sel\(1) & (((!\U_FSM_CONFIG|usuarios_on\(1))))) # (!\U_FSM_CONFIG|usuario_sel\(1) & ((\U_FSM_CONFIG|usuario_sel\(0) & ((\U_FSM_CONFIG|usuarios_on[1]~1_combout\))) # 
-- (!\U_FSM_CONFIG|usuario_sel\(0) & (!\U_FSM_CONFIG|usuarios_on\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111100001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(1),
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_FSM_CONFIG|usuarios_on\(1),
	datad => \U_FSM_CONFIG|usuarios_on[1]~1_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[1]~6_combout\);

-- Location: LCCOMB_X28_Y19_N0
\U_FSM_CONFIG|usuarios_on[1]~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[1]~7_combout\ = (\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (((!\U_FSM_CONFIG|usuarios_on[1]~6_combout\)) # (!\U_FSM_CONFIG|usuarios_on[0]~0_combout\))) # (!\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (\U_FSM_CONFIG|usuarios_on\(1) 
-- & ((!\U_FSM_CONFIG|usuarios_on[1]~6_combout\) # (!\U_FSM_CONFIG|usuarios_on[0]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on[0]~3_combout\,
	datab => \U_FSM_CONFIG|usuarios_on[0]~0_combout\,
	datac => \U_FSM_CONFIG|usuarios_on\(1),
	datad => \U_FSM_CONFIG|usuarios_on[1]~6_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[1]~7_combout\);

-- Location: FF_X28_Y19_N1
\U_FSM_CONFIG|usuarios_on[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|usuarios_on[1]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|usuarios_on\(1));

-- Location: LCCOMB_X29_Y20_N22
\U_FSM_CONFIG|ram_claves[1][15]~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][15]~3_combout\ = (\U_FSM_CONFIG|Selector24~0_combout\ & (\U_FSM_CONFIG|usuario_sel\(0) & (\U_FSM_CONFIG|ram_claves[3][15]~0_combout\ & !\U_FSM_CONFIG|usuario_sel\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector24~0_combout\,
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	datad => \U_FSM_CONFIG|usuario_sel\(1),
	combout => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\);

-- Location: FF_X30_Y20_N1
\U_FSM_CONFIG|ram_claves[1][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(9),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][9]~q\);

-- Location: LCCOMB_X30_Y20_N10
\U_FSM_CONFIG|ram_claves[1][8]~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][8]~23_combout\ = !\U_FSM_CONFIG|clave_temp\(8)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(8),
	combout => \U_FSM_CONFIG|ram_claves[1][8]~23_combout\);

-- Location: FF_X30_Y20_N23
\U_FSM_CONFIG|ram_claves[1][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[1][8]~23_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][8]~q\);

-- Location: LCCOMB_X30_Y20_N22
\U_FSM_CONFIG|ok~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~16_combout\ = (\U_SHIFT|reg_data\(9) & (\U_FSM_CONFIG|ram_claves[1][9]~q\ & (\U_FSM_CONFIG|ram_claves[1][8]~q\ $ (\U_SHIFT|reg_data\(8))))) # (!\U_SHIFT|reg_data\(9) & (!\U_FSM_CONFIG|ram_claves[1][9]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[1][8]~q\ $ (\U_SHIFT|reg_data\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(9),
	datab => \U_FSM_CONFIG|ram_claves[1][9]~q\,
	datac => \U_FSM_CONFIG|ram_claves[1][8]~q\,
	datad => \U_SHIFT|reg_data\(8),
	combout => \U_FSM_CONFIG|ok~16_combout\);

-- Location: FF_X32_Y20_N5
\U_FSM_CONFIG|ram_claves[1][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(11),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][11]~q\);

-- Location: LCCOMB_X32_Y20_N20
\U_FSM_CONFIG|ram_claves[1][10]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][10]~24_combout\ = !\U_FSM_CONFIG|clave_temp\(10)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(10),
	combout => \U_FSM_CONFIG|ram_claves[1][10]~24_combout\);

-- Location: FF_X32_Y20_N11
\U_FSM_CONFIG|ram_claves[1][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[1][10]~24_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][10]~q\);

-- Location: LCCOMB_X32_Y20_N10
\U_FSM_CONFIG|ok~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~17_combout\ = (\U_SHIFT|reg_data\(11) & (\U_FSM_CONFIG|ram_claves[1][11]~q\ & (\U_FSM_CONFIG|ram_claves[1][10]~q\ $ (\U_SHIFT|reg_data\(10))))) # (!\U_SHIFT|reg_data\(11) & (!\U_FSM_CONFIG|ram_claves[1][11]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[1][10]~q\ $ (\U_SHIFT|reg_data\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(11),
	datab => \U_FSM_CONFIG|ram_claves[1][11]~q\,
	datac => \U_FSM_CONFIG|ram_claves[1][10]~q\,
	datad => \U_SHIFT|reg_data\(10),
	combout => \U_FSM_CONFIG|ok~17_combout\);

-- Location: LCCOMB_X32_Y20_N8
\U_FSM_CONFIG|ram_claves[1][15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][15]~feeder_combout\ = \U_FSM_CONFIG|clave_temp\(15)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(15),
	combout => \U_FSM_CONFIG|ram_claves[1][15]~feeder_combout\);

-- Location: FF_X32_Y20_N9
\U_FSM_CONFIG|ram_claves[1][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[1][15]~feeder_combout\,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][15]~q\);

-- Location: LCCOMB_X32_Y20_N4
\U_FSM_CONFIG|ram_claves[1][14]~25\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][14]~25_combout\ = !\U_FSM_CONFIG|clave_temp\(14)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(14),
	combout => \U_FSM_CONFIG|ram_claves[1][14]~25_combout\);

-- Location: FF_X32_Y20_N15
\U_FSM_CONFIG|ram_claves[1][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[1][14]~25_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][14]~q\);

-- Location: LCCOMB_X32_Y20_N14
\U_FSM_CONFIG|ok~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~19_combout\ = (\U_FSM_CONFIG|ram_claves[1][15]~q\ & (\U_SHIFT|reg_data\(15) & (\U_FSM_CONFIG|ram_claves[1][14]~q\ $ (\U_SHIFT|reg_data\(14))))) # (!\U_FSM_CONFIG|ram_claves[1][15]~q\ & (!\U_SHIFT|reg_data\(15) & 
-- (\U_FSM_CONFIG|ram_claves[1][14]~q\ $ (\U_SHIFT|reg_data\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[1][15]~q\,
	datab => \U_SHIFT|reg_data\(15),
	datac => \U_FSM_CONFIG|ram_claves[1][14]~q\,
	datad => \U_SHIFT|reg_data\(14),
	combout => \U_FSM_CONFIG|ok~19_combout\);

-- Location: FF_X30_Y20_N11
\U_FSM_CONFIG|ram_claves[1][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(12),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][12]~q\);

-- Location: FF_X30_Y20_N5
\U_FSM_CONFIG|ram_claves[1][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(13),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][13]~q\);

-- Location: LCCOMB_X30_Y20_N4
\U_FSM_CONFIG|ok~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~18_combout\ = (\U_FSM_CONFIG|ram_claves[1][12]~q\ & (\U_SHIFT|reg_data\(12) & (\U_FSM_CONFIG|ram_claves[1][13]~q\ $ (!\U_SHIFT|reg_data\(13))))) # (!\U_FSM_CONFIG|ram_claves[1][12]~q\ & (!\U_SHIFT|reg_data\(12) & 
-- (\U_FSM_CONFIG|ram_claves[1][13]~q\ $ (!\U_SHIFT|reg_data\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[1][12]~q\,
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_FSM_CONFIG|ram_claves[1][13]~q\,
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_FSM_CONFIG|ok~18_combout\);

-- Location: LCCOMB_X27_Y20_N30
\U_FSM_CONFIG|ok~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~20_combout\ = (\U_FSM_CONFIG|ok~16_combout\ & (\U_FSM_CONFIG|ok~17_combout\ & (\U_FSM_CONFIG|ok~19_combout\ & \U_FSM_CONFIG|ok~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ok~16_combout\,
	datab => \U_FSM_CONFIG|ok~17_combout\,
	datac => \U_FSM_CONFIG|ok~19_combout\,
	datad => \U_FSM_CONFIG|ok~18_combout\,
	combout => \U_FSM_CONFIG|ok~20_combout\);

-- Location: LCCOMB_X30_Y20_N26
\U_FSM_CONFIG|ram_claves[1][1]~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][1]~19_combout\ = !\U_FSM_CONFIG|clave_temp\(1)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(1),
	combout => \U_FSM_CONFIG|ram_claves[1][1]~19_combout\);

-- Location: FF_X30_Y20_N27
\U_FSM_CONFIG|ram_claves[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[1][1]~19_combout\,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][1]~q\);

-- Location: LCCOMB_X30_Y20_N28
\U_FSM_CONFIG|ram_claves[1][0]~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][0]~18_combout\ = !\U_FSM_CONFIG|clave_temp\(0)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(0),
	combout => \U_FSM_CONFIG|ram_claves[1][0]~18_combout\);

-- Location: FF_X30_Y20_N9
\U_FSM_CONFIG|ram_claves[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[1][0]~18_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][0]~q\);

-- Location: LCCOMB_X30_Y20_N8
\U_FSM_CONFIG|ok~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~11_combout\ = (\U_FSM_CONFIG|ram_claves[1][1]~q\ & (!\U_SHIFT|reg_data\(1) & (\U_SHIFT|reg_data\(0) $ (\U_FSM_CONFIG|ram_claves[1][0]~q\)))) # (!\U_FSM_CONFIG|ram_claves[1][1]~q\ & (\U_SHIFT|reg_data\(1) & (\U_SHIFT|reg_data\(0) $ 
-- (\U_FSM_CONFIG|ram_claves[1][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[1][1]~q\,
	datab => \U_SHIFT|reg_data\(0),
	datac => \U_FSM_CONFIG|ram_claves[1][0]~q\,
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_FSM_CONFIG|ok~11_combout\);

-- Location: FF_X30_Y20_N29
\U_FSM_CONFIG|ram_claves[1][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(4),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][4]~q\);

-- Location: LCCOMB_X30_Y20_N0
\U_FSM_CONFIG|ram_claves[1][5]~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][5]~21_combout\ = !\U_FSM_CONFIG|clave_temp\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|clave_temp\(5),
	combout => \U_FSM_CONFIG|ram_claves[1][5]~21_combout\);

-- Location: FF_X30_Y20_N15
\U_FSM_CONFIG|ram_claves[1][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[1][5]~21_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][5]~q\);

-- Location: LCCOMB_X30_Y20_N14
\U_FSM_CONFIG|ok~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~13_combout\ = (\U_SHIFT|reg_data\(4) & (\U_FSM_CONFIG|ram_claves[1][4]~q\ & (\U_FSM_CONFIG|ram_claves[1][5]~q\ $ (\U_SHIFT|reg_data\(5))))) # (!\U_SHIFT|reg_data\(4) & (!\U_FSM_CONFIG|ram_claves[1][4]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[1][5]~q\ $ (\U_SHIFT|reg_data\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(4),
	datab => \U_FSM_CONFIG|ram_claves[1][4]~q\,
	datac => \U_FSM_CONFIG|ram_claves[1][5]~q\,
	datad => \U_SHIFT|reg_data\(5),
	combout => \U_FSM_CONFIG|ok~13_combout\);

-- Location: FF_X32_Y20_N21
\U_FSM_CONFIG|ram_claves[1][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(7),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][7]~q\);

-- Location: LCCOMB_X31_Y20_N2
\U_FSM_CONFIG|ram_claves[1][6]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][6]~22_combout\ = !\U_FSM_CONFIG|clave_temp\(6)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(6),
	combout => \U_FSM_CONFIG|ram_claves[1][6]~22_combout\);

-- Location: FF_X32_Y20_N23
\U_FSM_CONFIG|ram_claves[1][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[1][6]~22_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][6]~q\);

-- Location: LCCOMB_X32_Y20_N22
\U_FSM_CONFIG|ok~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~14_combout\ = (\U_SHIFT|reg_data\(7) & (\U_FSM_CONFIG|ram_claves[1][7]~q\ & (\U_FSM_CONFIG|ram_claves[1][6]~q\ $ (\U_SHIFT|reg_data\(6))))) # (!\U_SHIFT|reg_data\(7) & (!\U_FSM_CONFIG|ram_claves[1][7]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[1][6]~q\ $ (\U_SHIFT|reg_data\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(7),
	datab => \U_FSM_CONFIG|ram_claves[1][7]~q\,
	datac => \U_FSM_CONFIG|ram_claves[1][6]~q\,
	datad => \U_SHIFT|reg_data\(6),
	combout => \U_FSM_CONFIG|ok~14_combout\);

-- Location: LCCOMB_X32_Y20_N24
\U_FSM_CONFIG|ram_claves[1][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][3]~feeder_combout\ = \U_FSM_CONFIG|clave_temp\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(3),
	combout => \U_FSM_CONFIG|ram_claves[1][3]~feeder_combout\);

-- Location: FF_X32_Y20_N25
\U_FSM_CONFIG|ram_claves[1][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[1][3]~feeder_combout\,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][3]~q\);

-- Location: LCCOMB_X31_Y20_N18
\U_FSM_CONFIG|ram_claves[1][2]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[1][2]~20_combout\ = !\U_FSM_CONFIG|clave_temp\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(2),
	combout => \U_FSM_CONFIG|ram_claves[1][2]~20_combout\);

-- Location: FF_X32_Y20_N31
\U_FSM_CONFIG|ram_claves[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[1][2]~20_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[1][15]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[1][2]~q\);

-- Location: LCCOMB_X32_Y20_N30
\U_FSM_CONFIG|ok~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~12_combout\ = (\U_FSM_CONFIG|ram_claves[1][3]~q\ & (\U_SHIFT|reg_data\(3) & (\U_FSM_CONFIG|ram_claves[1][2]~q\ $ (\U_SHIFT|reg_data\(2))))) # (!\U_FSM_CONFIG|ram_claves[1][3]~q\ & (!\U_SHIFT|reg_data\(3) & 
-- (\U_FSM_CONFIG|ram_claves[1][2]~q\ $ (\U_SHIFT|reg_data\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[1][3]~q\,
	datab => \U_SHIFT|reg_data\(3),
	datac => \U_FSM_CONFIG|ram_claves[1][2]~q\,
	datad => \U_SHIFT|reg_data\(2),
	combout => \U_FSM_CONFIG|ok~12_combout\);

-- Location: LCCOMB_X27_Y20_N28
\U_FSM_CONFIG|ok~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~15_combout\ = (\U_FSM_CONFIG|ok~11_combout\ & (\U_FSM_CONFIG|ok~13_combout\ & (\U_FSM_CONFIG|ok~14_combout\ & \U_FSM_CONFIG|ok~12_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ok~11_combout\,
	datab => \U_FSM_CONFIG|ok~13_combout\,
	datac => \U_FSM_CONFIG|ok~14_combout\,
	datad => \U_FSM_CONFIG|ok~12_combout\,
	combout => \U_FSM_CONFIG|ok~15_combout\);

-- Location: LCCOMB_X27_Y20_N16
\U_FSM_CONFIG|ok~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~21_combout\ = (!\U_FSM_CONFIG|usuarios_on\(1) & (\U_FSM_CONFIG|ok~20_combout\ & \U_FSM_CONFIG|ok~15_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|usuarios_on\(1),
	datac => \U_FSM_CONFIG|ok~20_combout\,
	datad => \U_FSM_CONFIG|ok~15_combout\,
	combout => \U_FSM_CONFIG|ok~21_combout\);

-- Location: LCCOMB_X27_Y20_N26
\U_FSM_CONFIG|Mux53~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux53~0_combout\ = (\U_FSM_CONFIG|ok~21_combout\ & ((\U_CONTADOR|horario_id[0]~4_combout\ & (\U_FSM_CONFIG|Mux52~0_combout\)) # (!\U_CONTADOR|horario_id[0]~4_combout\ & ((\U_FSM_CONFIG|Mux52~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux52~0_combout\,
	datab => \U_CONTADOR|horario_id[0]~4_combout\,
	datac => \U_FSM_CONFIG|Mux52~1_combout\,
	datad => \U_FSM_CONFIG|ok~21_combout\,
	combout => \U_FSM_CONFIG|Mux53~0_combout\);

-- Location: LCCOMB_X28_Y19_N16
\U_FSM_CONFIG|Mux48~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux48~0_combout\ = (\U_FSM_CONFIG|usuario_sel\(0) & (!\U_FSM_CONFIG|usuarios_on\(0))) # (!\U_FSM_CONFIG|usuario_sel\(0) & ((\U_FSM_CONFIG|usuario_sel\(1) & (!\U_FSM_CONFIG|usuarios_on\(0))) # (!\U_FSM_CONFIG|usuario_sel\(1) & 
-- ((\U_TECLADO|key_latched\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on\(0),
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_TECLADO|key_latched\(0),
	datad => \U_FSM_CONFIG|usuario_sel\(1),
	combout => \U_FSM_CONFIG|Mux48~0_combout\);

-- Location: LCCOMB_X28_Y19_N30
\U_FSM_CONFIG|usuarios_on[0]~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|usuarios_on[0]~5_combout\ = (\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (((!\U_FSM_CONFIG|usuarios_on[0]~0_combout\)) # (!\U_FSM_CONFIG|Mux48~0_combout\))) # (!\U_FSM_CONFIG|usuarios_on[0]~3_combout\ & (((\U_FSM_CONFIG|usuarios_on\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111001011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on[0]~3_combout\,
	datab => \U_FSM_CONFIG|Mux48~0_combout\,
	datac => \U_FSM_CONFIG|usuarios_on\(0),
	datad => \U_FSM_CONFIG|usuarios_on[0]~0_combout\,
	combout => \U_FSM_CONFIG|usuarios_on[0]~5_combout\);

-- Location: FF_X28_Y19_N31
\U_FSM_CONFIG|usuarios_on[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|usuarios_on[0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|usuarios_on\(0));

-- Location: LCCOMB_X28_Y21_N12
\U_FSM_CONFIG|ram_claves[0][15]~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[0][15]~2_combout\ = (!\U_FSM_CONFIG|usuario_sel\(1) & (!\U_FSM_CONFIG|usuario_sel\(0) & (\U_FSM_CONFIG|Selector24~0_combout\ & \U_FSM_CONFIG|ram_claves[3][15]~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuario_sel\(1),
	datab => \U_FSM_CONFIG|usuario_sel\(0),
	datac => \U_FSM_CONFIG|Selector24~0_combout\,
	datad => \U_FSM_CONFIG|ram_claves[3][15]~0_combout\,
	combout => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\);

-- Location: FF_X29_Y20_N17
\U_FSM_CONFIG|ram_claves[0][7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(7),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][7]~q\);

-- Location: FF_X29_Y20_N7
\U_FSM_CONFIG|ram_claves[0][6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(6),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][6]~q\);

-- Location: LCCOMB_X29_Y20_N6
\U_FSM_CONFIG|ok~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~3_combout\ = (\U_SHIFT|reg_data\(7) & (\U_FSM_CONFIG|ram_claves[0][7]~q\ & (\U_FSM_CONFIG|ram_claves[0][6]~q\ $ (!\U_SHIFT|reg_data\(6))))) # (!\U_SHIFT|reg_data\(7) & (!\U_FSM_CONFIG|ram_claves[0][7]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[0][6]~q\ $ (!\U_SHIFT|reg_data\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(7),
	datab => \U_FSM_CONFIG|ram_claves[0][7]~q\,
	datac => \U_FSM_CONFIG|ram_claves[0][6]~q\,
	datad => \U_SHIFT|reg_data\(6),
	combout => \U_FSM_CONFIG|ok~3_combout\);

-- Location: FF_X29_Y20_N3
\U_FSM_CONFIG|ram_claves[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(0),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][0]~q\);

-- Location: FF_X29_Y20_N5
\U_FSM_CONFIG|ram_claves[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(1),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][1]~q\);

-- Location: LCCOMB_X29_Y20_N4
\U_FSM_CONFIG|ok~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~0_combout\ = (\U_SHIFT|reg_data\(0) & (\U_FSM_CONFIG|ram_claves[0][0]~q\ & (\U_FSM_CONFIG|ram_claves[0][1]~q\ $ (!\U_SHIFT|reg_data\(1))))) # (!\U_SHIFT|reg_data\(0) & (!\U_FSM_CONFIG|ram_claves[0][0]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[0][1]~q\ $ (!\U_SHIFT|reg_data\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(0),
	datab => \U_FSM_CONFIG|ram_claves[0][0]~q\,
	datac => \U_FSM_CONFIG|ram_claves[0][1]~q\,
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_FSM_CONFIG|ok~0_combout\);

-- Location: LCCOMB_X29_Y20_N12
\U_FSM_CONFIG|ram_claves[0][4]~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[0][4]~14_combout\ = !\U_FSM_CONFIG|clave_temp\(4)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(4),
	combout => \U_FSM_CONFIG|ram_claves[0][4]~14_combout\);

-- Location: FF_X29_Y20_N13
\U_FSM_CONFIG|ram_claves[0][4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[0][4]~14_combout\,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][4]~q\);

-- Location: LCCOMB_X29_Y20_N26
\U_FSM_CONFIG|ram_claves[0][5]~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[0][5]~15_combout\ = !\U_FSM_CONFIG|clave_temp\(5)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(5),
	combout => \U_FSM_CONFIG|ram_claves[0][5]~15_combout\);

-- Location: FF_X29_Y20_N15
\U_FSM_CONFIG|ram_claves[0][5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[0][5]~15_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][5]~q\);

-- Location: LCCOMB_X29_Y20_N14
\U_FSM_CONFIG|ok~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~2_combout\ = (\U_FSM_CONFIG|ram_claves[0][4]~q\ & (!\U_SHIFT|reg_data\(4) & (\U_FSM_CONFIG|ram_claves[0][5]~q\ $ (\U_SHIFT|reg_data\(5))))) # (!\U_FSM_CONFIG|ram_claves[0][4]~q\ & (\U_SHIFT|reg_data\(4) & 
-- (\U_FSM_CONFIG|ram_claves[0][5]~q\ $ (\U_SHIFT|reg_data\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000011001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[0][4]~q\,
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_FSM_CONFIG|ram_claves[0][5]~q\,
	datad => \U_SHIFT|reg_data\(5),
	combout => \U_FSM_CONFIG|ok~2_combout\);

-- Location: LCCOMB_X29_Y20_N20
\U_FSM_CONFIG|ram_claves[0][3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[0][3]~feeder_combout\ = \U_FSM_CONFIG|clave_temp\(3)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(3),
	combout => \U_FSM_CONFIG|ram_claves[0][3]~feeder_combout\);

-- Location: FF_X29_Y20_N21
\U_FSM_CONFIG|ram_claves[0][3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|ram_claves[0][3]~feeder_combout\,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][3]~q\);

-- Location: LCCOMB_X29_Y20_N8
\U_FSM_CONFIG|ram_claves[0][2]~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[0][2]~13_combout\ = !\U_FSM_CONFIG|clave_temp\(2)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM_CONFIG|clave_temp\(2),
	combout => \U_FSM_CONFIG|ram_claves[0][2]~13_combout\);

-- Location: FF_X29_Y20_N19
\U_FSM_CONFIG|ram_claves[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[0][2]~13_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][2]~q\);

-- Location: LCCOMB_X29_Y20_N18
\U_FSM_CONFIG|ok~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~1_combout\ = (\U_SHIFT|reg_data\(2) & (!\U_FSM_CONFIG|ram_claves[0][2]~q\ & (\U_FSM_CONFIG|ram_claves[0][3]~q\ $ (!\U_SHIFT|reg_data\(3))))) # (!\U_SHIFT|reg_data\(2) & (\U_FSM_CONFIG|ram_claves[0][2]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[0][3]~q\ $ (!\U_SHIFT|reg_data\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(2),
	datab => \U_FSM_CONFIG|ram_claves[0][3]~q\,
	datac => \U_FSM_CONFIG|ram_claves[0][2]~q\,
	datad => \U_SHIFT|reg_data\(3),
	combout => \U_FSM_CONFIG|ok~1_combout\);

-- Location: LCCOMB_X29_Y20_N0
\U_FSM_CONFIG|ok~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~4_combout\ = (\U_FSM_CONFIG|ok~3_combout\ & (\U_FSM_CONFIG|ok~0_combout\ & (\U_FSM_CONFIG|ok~2_combout\ & \U_FSM_CONFIG|ok~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ok~3_combout\,
	datab => \U_FSM_CONFIG|ok~0_combout\,
	datac => \U_FSM_CONFIG|ok~2_combout\,
	datad => \U_FSM_CONFIG|ok~1_combout\,
	combout => \U_FSM_CONFIG|ok~4_combout\);

-- Location: FF_X31_Y20_N23
\U_FSM_CONFIG|ram_claves[0][15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(15),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][15]~q\);

-- Location: FF_X31_Y20_N13
\U_FSM_CONFIG|ram_claves[0][14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(14),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][14]~q\);

-- Location: LCCOMB_X31_Y20_N12
\U_FSM_CONFIG|ok~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~8_combout\ = (\U_FSM_CONFIG|ram_claves[0][15]~q\ & (\U_SHIFT|reg_data\(15) & (\U_FSM_CONFIG|ram_claves[0][14]~q\ $ (!\U_SHIFT|reg_data\(14))))) # (!\U_FSM_CONFIG|ram_claves[0][15]~q\ & (!\U_SHIFT|reg_data\(15) & 
-- (\U_FSM_CONFIG|ram_claves[0][14]~q\ $ (!\U_SHIFT|reg_data\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001000000001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[0][15]~q\,
	datab => \U_SHIFT|reg_data\(15),
	datac => \U_FSM_CONFIG|ram_claves[0][14]~q\,
	datad => \U_SHIFT|reg_data\(14),
	combout => \U_FSM_CONFIG|ok~8_combout\);

-- Location: FF_X31_Y20_N31
\U_FSM_CONFIG|ram_claves[0][11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(11),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][11]~q\);

-- Location: FF_X31_Y20_N5
\U_FSM_CONFIG|ram_claves[0][10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(10),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][10]~q\);

-- Location: LCCOMB_X31_Y20_N4
\U_FSM_CONFIG|ok~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~6_combout\ = (\U_FSM_CONFIG|ram_claves[0][11]~q\ & (\U_SHIFT|reg_data\(11) & (\U_SHIFT|reg_data\(10) $ (!\U_FSM_CONFIG|ram_claves[0][10]~q\)))) # (!\U_FSM_CONFIG|ram_claves[0][11]~q\ & (!\U_SHIFT|reg_data\(11) & (\U_SHIFT|reg_data\(10) $ 
-- (!\U_FSM_CONFIG|ram_claves[0][10]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[0][11]~q\,
	datab => \U_SHIFT|reg_data\(10),
	datac => \U_FSM_CONFIG|ram_claves[0][10]~q\,
	datad => \U_SHIFT|reg_data\(11),
	combout => \U_FSM_CONFIG|ok~6_combout\);

-- Location: FF_X31_Y20_N3
\U_FSM_CONFIG|ram_claves[0][8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(8),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][8]~q\);

-- Location: LCCOMB_X31_Y20_N22
\U_FSM_CONFIG|ram_claves[0][9]~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[0][9]~16_combout\ = !\U_FSM_CONFIG|clave_temp\(9)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|clave_temp\(9),
	combout => \U_FSM_CONFIG|ram_claves[0][9]~16_combout\);

-- Location: FF_X31_Y20_N9
\U_FSM_CONFIG|ram_claves[0][9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[0][9]~16_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][9]~q\);

-- Location: LCCOMB_X31_Y20_N8
\U_FSM_CONFIG|ok~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~5_combout\ = (\U_SHIFT|reg_data\(8) & (\U_FSM_CONFIG|ram_claves[0][8]~q\ & (\U_FSM_CONFIG|ram_claves[0][9]~q\ $ (\U_SHIFT|reg_data\(9))))) # (!\U_SHIFT|reg_data\(8) & (!\U_FSM_CONFIG|ram_claves[0][8]~q\ & 
-- (\U_FSM_CONFIG|ram_claves[0][9]~q\ $ (\U_SHIFT|reg_data\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(8),
	datab => \U_FSM_CONFIG|ram_claves[0][8]~q\,
	datac => \U_FSM_CONFIG|ram_claves[0][9]~q\,
	datad => \U_SHIFT|reg_data\(9),
	combout => \U_FSM_CONFIG|ok~5_combout\);

-- Location: FF_X31_Y20_N19
\U_FSM_CONFIG|ram_claves[0][13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|clave_temp\(13),
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][13]~q\);

-- Location: LCCOMB_X31_Y20_N30
\U_FSM_CONFIG|ram_claves[0][12]~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ram_claves[0][12]~17_combout\ = !\U_FSM_CONFIG|clave_temp\(12)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|clave_temp\(12),
	combout => \U_FSM_CONFIG|ram_claves[0][12]~17_combout\);

-- Location: FF_X31_Y20_N21
\U_FSM_CONFIG|ram_claves[0][12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM_CONFIG|ram_claves[0][12]~17_combout\,
	sload => VCC,
	ena => \U_FSM_CONFIG|ram_claves[0][15]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|ram_claves[0][12]~q\);

-- Location: LCCOMB_X31_Y20_N20
\U_FSM_CONFIG|ok~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~7_combout\ = (\U_FSM_CONFIG|ram_claves[0][13]~q\ & (\U_SHIFT|reg_data\(13) & (\U_FSM_CONFIG|ram_claves[0][12]~q\ $ (\U_SHIFT|reg_data\(12))))) # (!\U_FSM_CONFIG|ram_claves[0][13]~q\ & (!\U_SHIFT|reg_data\(13) & 
-- (\U_FSM_CONFIG|ram_claves[0][12]~q\ $ (\U_SHIFT|reg_data\(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_claves[0][13]~q\,
	datab => \U_SHIFT|reg_data\(13),
	datac => \U_FSM_CONFIG|ram_claves[0][12]~q\,
	datad => \U_SHIFT|reg_data\(12),
	combout => \U_FSM_CONFIG|ok~7_combout\);

-- Location: LCCOMB_X31_Y20_N6
\U_FSM_CONFIG|ok~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~9_combout\ = (\U_FSM_CONFIG|ok~8_combout\ & (\U_FSM_CONFIG|ok~6_combout\ & (\U_FSM_CONFIG|ok~5_combout\ & \U_FSM_CONFIG|ok~7_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ok~8_combout\,
	datab => \U_FSM_CONFIG|ok~6_combout\,
	datac => \U_FSM_CONFIG|ok~5_combout\,
	datad => \U_FSM_CONFIG|ok~7_combout\,
	combout => \U_FSM_CONFIG|ok~9_combout\);

-- Location: LCCOMB_X28_Y20_N18
\U_FSM_CONFIG|Mux51~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux51~0_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & (((\U_CONTADOR|horario_id[0]~4_combout\)))) # (!\U_CONTADOR|horario_id[1]~6_combout\ & ((\U_CONTADOR|horario_id[0]~4_combout\ & ((!\U_FSM_CONFIG|ram_horas[0][1]~q\))) # 
-- (!\U_CONTADOR|horario_id[0]~4_combout\ & (!\U_FSM_CONFIG|ram_horas[0][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001100000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[0][0]~q\,
	datab => \U_FSM_CONFIG|ram_horas[0][1]~q\,
	datac => \U_CONTADOR|horario_id[1]~6_combout\,
	datad => \U_CONTADOR|horario_id[0]~4_combout\,
	combout => \U_FSM_CONFIG|Mux51~0_combout\);

-- Location: LCCOMB_X28_Y20_N10
\U_FSM_CONFIG|Mux51~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux51~1_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & ((\U_FSM_CONFIG|Mux51~0_combout\ & ((!\U_FSM_CONFIG|ram_horas[0][3]~q\))) # (!\U_FSM_CONFIG|Mux51~0_combout\ & (!\U_FSM_CONFIG|ram_horas[0][2]~q\)))) # 
-- (!\U_CONTADOR|horario_id[1]~6_combout\ & (((\U_FSM_CONFIG|Mux51~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[0][2]~q\,
	datab => \U_FSM_CONFIG|ram_horas[0][3]~q\,
	datac => \U_CONTADOR|horario_id[1]~6_combout\,
	datad => \U_FSM_CONFIG|Mux51~0_combout\,
	combout => \U_FSM_CONFIG|Mux51~1_combout\);

-- Location: LCCOMB_X28_Y20_N28
\U_FSM_CONFIG|ok~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|ok~10_combout\ = (!\U_FSM_CONFIG|usuarios_on\(0) & (\U_FSM_CONFIG|ok~4_combout\ & (\U_FSM_CONFIG|ok~9_combout\ & \U_FSM_CONFIG|Mux51~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|usuarios_on\(0),
	datab => \U_FSM_CONFIG|ok~4_combout\,
	datac => \U_FSM_CONFIG|ok~9_combout\,
	datad => \U_FSM_CONFIG|Mux51~1_combout\,
	combout => \U_FSM_CONFIG|ok~10_combout\);

-- Location: LCCOMB_X27_Y20_N0
\U_FSM_CONFIG|Mux53~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux53~1_combout\ = (\U_CONTADOR|horario_id[0]~4_combout\ & (((\U_FSM_CONFIG|ok~21_combout\)))) # (!\U_CONTADOR|horario_id[0]~4_combout\ & (\U_FSM_CONFIG|ram_horas[2][0]~q\ & ((!\U_FSM_CONFIG|ok~21_combout\) # 
-- (!\U_FSM_CONFIG|Mux52~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][0]~q\,
	datab => \U_CONTADOR|horario_id[0]~4_combout\,
	datac => \U_FSM_CONFIG|Mux52~1_combout\,
	datad => \U_FSM_CONFIG|ok~21_combout\,
	combout => \U_FSM_CONFIG|Mux53~1_combout\);

-- Location: LCCOMB_X27_Y20_N14
\U_FSM_CONFIG|Mux53~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux53~2_combout\ = (\U_CONTADOR|horario_id[0]~4_combout\ & (\U_FSM_CONFIG|ram_horas[2][1]~q\ & ((!\U_FSM_CONFIG|Mux53~1_combout\) # (!\U_FSM_CONFIG|Mux52~0_combout\)))) # (!\U_CONTADOR|horario_id[0]~4_combout\ & 
-- (((\U_FSM_CONFIG|Mux53~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011101110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][1]~q\,
	datab => \U_CONTADOR|horario_id[0]~4_combout\,
	datac => \U_FSM_CONFIG|Mux52~0_combout\,
	datad => \U_FSM_CONFIG|Mux53~1_combout\,
	combout => \U_FSM_CONFIG|Mux53~2_combout\);

-- Location: LCCOMB_X27_Y20_N24
\U_FSM_CONFIG|Mux53~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux53~3_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & (\U_CONTADOR|horario_id[0]~4_combout\)) # (!\U_CONTADOR|horario_id[1]~6_combout\ & (((\U_FSM_CONFIG|ok~10_combout\) # (!\U_FSM_CONFIG|Mux53~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110001011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONTADOR|horario_id[0]~4_combout\,
	datab => \U_CONTADOR|horario_id[1]~6_combout\,
	datac => \U_FSM_CONFIG|Mux53~2_combout\,
	datad => \U_FSM_CONFIG|ok~10_combout\,
	combout => \U_FSM_CONFIG|Mux53~3_combout\);

-- Location: LCCOMB_X27_Y20_N18
\U_FSM_CONFIG|Mux53~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux53~4_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & ((\U_FSM_CONFIG|Mux53~3_combout\ & (\U_FSM_CONFIG|ram_horas[2][3]~q\)) # (!\U_FSM_CONFIG|Mux53~3_combout\ & ((\U_FSM_CONFIG|ram_horas[2][2]~q\))))) # 
-- (!\U_CONTADOR|horario_id[1]~6_combout\ & (((\U_FSM_CONFIG|Mux53~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[2][3]~q\,
	datab => \U_CONTADOR|horario_id[1]~6_combout\,
	datac => \U_FSM_CONFIG|ram_horas[2][2]~q\,
	datad => \U_FSM_CONFIG|Mux53~3_combout\,
	combout => \U_FSM_CONFIG|Mux53~4_combout\);

-- Location: LCCOMB_X27_Y20_N20
\U_FSM_CONFIG|Mux53~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux53~5_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & ((\U_FSM_CONFIG|Mux53~0_combout\) # ((\U_FSM_CONFIG|ok~10_combout\) # (!\U_FSM_CONFIG|Mux53~4_combout\)))) # (!\U_CONTADOR|horario_id[1]~6_combout\ & 
-- (((\U_FSM_CONFIG|Mux53~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux53~0_combout\,
	datab => \U_FSM_CONFIG|ok~10_combout\,
	datac => \U_CONTADOR|horario_id[1]~6_combout\,
	datad => \U_FSM_CONFIG|Mux53~4_combout\,
	combout => \U_FSM_CONFIG|Mux53~5_combout\);

-- Location: LCCOMB_X27_Y20_N8
\U_FSM_CONFIG|acceso_ok~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~11_combout\ = (\U_FSM_CONFIG|ok~32_combout\ & (\U_FSM_CONFIG|Mux53~5_combout\)) # (!\U_FSM_CONFIG|ok~32_combout\ & (((\U_FSM_CONFIG|Mux53~0_combout\) # (\U_FSM_CONFIG|ok~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ok~32_combout\,
	datab => \U_FSM_CONFIG|Mux53~5_combout\,
	datac => \U_FSM_CONFIG|Mux53~0_combout\,
	datad => \U_FSM_CONFIG|ok~10_combout\,
	combout => \U_FSM_CONFIG|acceso_ok~11_combout\);

-- Location: LCCOMB_X28_Y20_N4
\U_FSM_CONFIG|Mux54~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~2_combout\ = (\U_CONTADOR|horario_id[1]~6_combout\ & (\U_FSM_CONFIG|ram_horas[3][2]~q\)) # (!\U_CONTADOR|horario_id[1]~6_combout\ & ((\U_FSM_CONFIG|ram_horas[3][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[3][2]~q\,
	datac => \U_CONTADOR|horario_id[1]~6_combout\,
	datad => \U_FSM_CONFIG|ram_horas[3][0]~q\,
	combout => \U_FSM_CONFIG|Mux54~2_combout\);

-- Location: LCCOMB_X28_Y20_N2
\U_FSM_CONFIG|Mux54~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~0_combout\ = (\U_FSM_CONFIG|ok~10_combout\) # ((\U_FSM_CONFIG|Mux52~1_combout\ & \U_FSM_CONFIG|ok~21_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|Mux52~1_combout\,
	datac => \U_FSM_CONFIG|ok~21_combout\,
	datad => \U_FSM_CONFIG|ok~10_combout\,
	combout => \U_FSM_CONFIG|Mux54~0_combout\);

-- Location: LCCOMB_X27_Y20_N10
\U_FSM_CONFIG|Mux54~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~1_combout\ = (\U_FSM_CONFIG|ok~32_combout\ & ((\U_FSM_CONFIG|Mux53~5_combout\))) # (!\U_FSM_CONFIG|ok~32_combout\ & (\U_FSM_CONFIG|Mux54~0_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux54~0_combout\,
	datab => \U_FSM_CONFIG|ok~32_combout\,
	datad => \U_FSM_CONFIG|Mux53~5_combout\,
	combout => \U_FSM_CONFIG|Mux54~1_combout\);

-- Location: LCCOMB_X27_Y20_N2
\U_FSM_CONFIG|Mux54~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~3_combout\ = (\U_CONTADOR|horario_id[0]~4_combout\ & (((\U_CONTADOR|horario_id[1]~6_combout\)))) # (!\U_CONTADOR|horario_id[0]~4_combout\ & (((\U_FSM_CONFIG|Mux54~1_combout\)) # (!\U_FSM_CONFIG|Mux54~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux54~2_combout\,
	datab => \U_CONTADOR|horario_id[0]~4_combout\,
	datac => \U_CONTADOR|horario_id[1]~6_combout\,
	datad => \U_FSM_CONFIG|Mux54~1_combout\,
	combout => \U_FSM_CONFIG|Mux54~3_combout\);

-- Location: LCCOMB_X28_Y20_N6
\U_FSM_CONFIG|Mux54~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~4_combout\ = (\U_FSM_CONFIG|ok~10_combout\) # ((\U_FSM_CONFIG|Mux52~0_combout\ & \U_FSM_CONFIG|ok~21_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux52~0_combout\,
	datac => \U_FSM_CONFIG|ok~21_combout\,
	datad => \U_FSM_CONFIG|ok~10_combout\,
	combout => \U_FSM_CONFIG|Mux54~4_combout\);

-- Location: LCCOMB_X27_Y20_N4
\U_FSM_CONFIG|Mux54~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~5_combout\ = (\U_FSM_CONFIG|ok~32_combout\ & ((\U_FSM_CONFIG|Mux53~5_combout\))) # (!\U_FSM_CONFIG|ok~32_combout\ & (\U_FSM_CONFIG|Mux54~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Mux54~4_combout\,
	datab => \U_FSM_CONFIG|ok~32_combout\,
	datad => \U_FSM_CONFIG|Mux53~5_combout\,
	combout => \U_FSM_CONFIG|Mux54~5_combout\);

-- Location: LCCOMB_X27_Y20_N12
\U_FSM_CONFIG|Mux54~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~6_combout\ = (\U_FSM_CONFIG|Mux54~5_combout\ & ((\U_FSM_CONFIG|Mux54~3_combout\))) # (!\U_FSM_CONFIG|Mux54~5_combout\ & (\U_FSM_CONFIG|ram_horas[3][1]~q\ & !\U_FSM_CONFIG|Mux54~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|ram_horas[3][1]~q\,
	datac => \U_FSM_CONFIG|Mux54~5_combout\,
	datad => \U_FSM_CONFIG|Mux54~3_combout\,
	combout => \U_FSM_CONFIG|Mux54~6_combout\);

-- Location: LCCOMB_X27_Y20_N6
\U_FSM_CONFIG|Mux54~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux54~7_combout\ = (\U_CONTADOR|horario_id[0]~4_combout\ & ((\U_FSM_CONFIG|Mux54~3_combout\ & ((\U_FSM_CONFIG|Mux54~6_combout\) # (!\U_FSM_CONFIG|ram_horas[3][3]~q\))) # (!\U_FSM_CONFIG|Mux54~3_combout\ & 
-- ((!\U_FSM_CONFIG|Mux54~6_combout\))))) # (!\U_CONTADOR|horario_id[0]~4_combout\ & (((\U_FSM_CONFIG|Mux54~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000001111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|ram_horas[3][3]~q\,
	datab => \U_CONTADOR|horario_id[0]~4_combout\,
	datac => \U_FSM_CONFIG|Mux54~3_combout\,
	datad => \U_FSM_CONFIG|Mux54~6_combout\,
	combout => \U_FSM_CONFIG|Mux54~7_combout\);

-- Location: LCCOMB_X27_Y20_N22
\U_FSM_CONFIG|acceso_ok~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|acceso_ok~12_combout\ = (\U_FSM_CONFIG|acceso_ok~10_combout\ & ((\U_FSM_CONFIG|Mux54~7_combout\))) # (!\U_FSM_CONFIG|acceso_ok~10_combout\ & (\U_FSM_CONFIG|acceso_ok~11_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|acceso_ok~10_combout\,
	datac => \U_FSM_CONFIG|acceso_ok~11_combout\,
	datad => \U_FSM_CONFIG|Mux54~7_combout\,
	combout => \U_FSM_CONFIG|acceso_ok~12_combout\);

-- Location: LCCOMB_X24_Y20_N12
\U_FSM|Selector16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector16~0_combout\ = (!\U_FSM|state.ALM~q\ & (!\U_FSM_CONFIG|acceso_ok~12_combout\ & ((\U_FSM|intentos\(1)) # (!\U_FSM|intentos\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.ALM~q\,
	datab => \U_FSM|intentos\(1),
	datac => \U_FSM|intentos\(0),
	datad => \U_FSM_CONFIG|acceso_ok~12_combout\,
	combout => \U_FSM|Selector16~0_combout\);

-- Location: LCCOMB_X24_Y20_N24
\U_FSM|intentos[0]~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|intentos[0]~1_combout\ = ((\U_FSM|process_0~1_combout\ & \U_FSM|Selector9~0_combout\)) # (!\U_FSM|intentos[0]~0_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111110001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|process_0~1_combout\,
	datab => \U_FSM|Selector9~0_combout\,
	datac => \U_FSM|intentos[0]~0_combout\,
	combout => \U_FSM|intentos[0]~1_combout\);

-- Location: FF_X24_Y20_N13
\U_FSM|intentos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector16~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|intentos[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|intentos\(0));

-- Location: LCCOMB_X24_Y20_N20
\U_FSM|Selector15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector15~0_combout\ = (!\U_FSM|state.ALM~q\ & (!\U_FSM_CONFIG|acceso_ok~12_combout\ & ((\U_FSM|intentos\(0)) # (\U_FSM|intentos\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|intentos\(0),
	datab => \U_FSM|state.ALM~q\,
	datac => \U_FSM|intentos\(1),
	datad => \U_FSM_CONFIG|acceso_ok~12_combout\,
	combout => \U_FSM|Selector15~0_combout\);

-- Location: FF_X24_Y20_N21
\U_FSM|intentos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector15~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|intentos[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|intentos\(1));

-- Location: LCCOMB_X28_Y23_N22
\U_FSM|Selector12~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector12~2_combout\ = (\U_FSM|state.IDLE~q\) # ((\U_FSM|Selector9~5_combout\) # ((\tecla_admin_s~combout\ & !\U_FSM|admin_prev~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \tecla_admin_s~combout\,
	datab => \U_FSM|state.IDLE~q\,
	datac => \U_FSM|Selector9~5_combout\,
	datad => \U_FSM|admin_prev~q\,
	combout => \U_FSM|Selector12~2_combout\);

-- Location: LCCOMB_X28_Y23_N16
\U_FSM|Selector12~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector12~3_combout\ = (\U_FSM|Selector12~2_combout\ & (((!\U_FSM|Selector12~1_combout\)) # (!\U_FSM|state.ALM~q\))) # (!\U_FSM|Selector12~2_combout\ & (\U_FSM|Selector9~6_combout\ & ((!\U_FSM|Selector12~1_combout\) # (!\U_FSM|state.ALM~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|Selector12~2_combout\,
	datab => \U_FSM|state.ALM~q\,
	datac => \U_FSM|Selector9~6_combout\,
	datad => \U_FSM|Selector12~1_combout\,
	combout => \U_FSM|Selector12~3_combout\);

-- Location: LCCOMB_X28_Y23_N12
\U_FSM|Selector12~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector12~4_combout\ = ((\U_FSM|intentos\(1) & (\U_FSM|Selector12~0_combout\ & !\U_FSM_CONFIG|acceso_ok~12_combout\))) # (!\U_FSM|Selector12~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|intentos\(1),
	datab => \U_FSM|Selector12~0_combout\,
	datac => \U_FSM_CONFIG|acceso_ok~12_combout\,
	datad => \U_FSM|Selector12~3_combout\,
	combout => \U_FSM|Selector12~4_combout\);

-- Location: FF_X28_Y23_N13
\U_FSM|state.ALM\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector12~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|state.ALM~q\);

-- Location: LCCOMB_X23_Y19_N30
\U_FSM|intentos[0]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|intentos[0]~0_combout\ = (!\U_FSM|Selector14~2_combout\ & (((!\U_FSM|process_0~2_combout\) # (!\U_FSM|LessThan2~0_combout\)) # (!\U_FSM|state.ALM~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000001111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.ALM~q\,
	datab => \U_FSM|LessThan2~0_combout\,
	datac => \U_FSM|process_0~2_combout\,
	datad => \U_FSM|Selector14~2_combout\,
	combout => \U_FSM|intentos[0]~0_combout\);

-- Location: LCCOMB_X23_Y19_N28
\U_FSM|Selector14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector14~0_combout\ = (!\U_FSM|tick_prev~q\ & (\U_DIV|out1~q\ & (\U_FSM|LessThan1~0_combout\ & \U_FSM|state.D_OPEN~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|tick_prev~q\,
	datab => \U_DIV|out1~q\,
	datac => \U_FSM|LessThan1~0_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \U_FSM|Selector14~0_combout\);

-- Location: LCCOMB_X24_Y20_N28
\U_FSM|Selector14~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector14~1_combout\ = (!\U_FSM|state.IDLE~q\ & ((\U_FSM|process_0~1_combout\) # (!\U_FSM|Selector9~5_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|process_0~1_combout\,
	datab => \U_FSM|state.IDLE~q\,
	datac => \U_FSM|Selector9~5_combout\,
	combout => \U_FSM|Selector14~1_combout\);

-- Location: LCCOMB_X24_Y20_N8
\U_FSM|Selector14~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM|Selector14~3_combout\ = (\U_FSM|intentos[0]~0_combout\ & (!\U_FSM|Selector14~0_combout\ & (!\U_FSM|Selector9~6_combout\ & !\U_FSM|Selector14~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|intentos[0]~0_combout\,
	datab => \U_FSM|Selector14~0_combout\,
	datac => \U_FSM|Selector9~6_combout\,
	datad => \U_FSM|Selector14~1_combout\,
	combout => \U_FSM|Selector14~3_combout\);

-- Location: FF_X24_Y20_N9
\U_FSM|clear_clave\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM|Selector14~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM|clear_clave~q\);

-- Location: LCCOMB_X32_Y20_N2
\U_SHIFT|reg_data~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SHIFT|reg_data~4_combout\ = (\U_FSM|clear_clave~q\ & \U_TECLADO|key_latched\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM|clear_clave~q\,
	datad => \U_TECLADO|key_latched\(3),
	combout => \U_SHIFT|reg_data~4_combout\);

-- Location: FF_X32_Y20_N3
\U_SHIFT|reg_data[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SHIFT|reg_data~4_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_SHIFT|reg_data[3]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SHIFT|reg_data\(3));

-- Location: LCCOMB_X24_Y21_N30
\U_PASS_DISP|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux6~0_combout\ = (\U_SHIFT|reg_data\(3) & (\U_SHIFT|reg_data\(0) & (\U_SHIFT|reg_data\(2) $ (\U_SHIFT|reg_data\(1))))) # (!\U_SHIFT|reg_data\(3) & (!\U_SHIFT|reg_data\(1) & (\U_SHIFT|reg_data\(2) $ (\U_SHIFT|reg_data\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(3),
	datab => \U_SHIFT|reg_data\(2),
	datac => \U_SHIFT|reg_data\(0),
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_PASS_DISP|Mux6~0_combout\);

-- Location: LCCOMB_X23_Y20_N6
\process_0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~0_combout\ = (!\U_FSM|state.ALM~q\ & ((\U_SHIFT|contador\(0)) # ((\U_SHIFT|contador\(1)) # (\U_SHIFT|contador\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010101010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.ALM~q\,
	datab => \U_SHIFT|contador\(0),
	datac => \U_SHIFT|contador\(1),
	datad => \U_SHIFT|contador\(2),
	combout => \process_0~0_combout\);

-- Location: FF_X29_Y21_N25
\U_FSM_CONFIG|mostrar_editor\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM|state.CONFIG~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|mostrar_editor~q\);

-- Location: LCCOMB_X26_Y24_N16
\process_0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \process_0~1_combout\ = (\U_FSM|state.CONFIG~q\ & \U_FSM_CONFIG|mostrar_editor~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datad => \U_FSM_CONFIG|mostrar_editor~q\,
	combout => \process_0~1_combout\);

-- Location: LCCOMB_X27_Y21_N10
\U_FSM_CONFIG|Selector13~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector13~2_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & ((\U_FSM_CONFIG|hora_temp\(2)) # ((\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(2))))) # (!\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & 
-- (((\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datab => \U_FSM_CONFIG|hora_temp\(2),
	datac => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datad => \U_FSM_CONFIG|clave_temp\(2),
	combout => \U_FSM_CONFIG|Selector13~2_combout\);

-- Location: LCCOMB_X26_Y22_N2
\U_FSM_CONFIG|Selector13~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector13~3_combout\ = (\U_FSM_CONFIG|Selector13~2_combout\) # ((\U_FSM_CONFIG|display_data\(2) & ((\U_FSM_CONFIG|estado.ACTUALIZAR~q\) # (\U_FSM_CONFIG|estado.MOSTRAR~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.ACTUALIZAR~q\,
	datab => \U_FSM_CONFIG|estado.MOSTRAR~q\,
	datac => \U_FSM_CONFIG|display_data\(2),
	datad => \U_FSM_CONFIG|Selector13~2_combout\,
	combout => \U_FSM_CONFIG|Selector13~3_combout\);

-- Location: FF_X26_Y22_N3
\U_FSM_CONFIG|display_data[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector13~3_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(2));

-- Location: LCCOMB_X27_Y19_N30
\U_FSM_CONFIG|Selector12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector12~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (((\U_FSM_CONFIG|clave_temp\(3))))) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_TECLADO|key_latched\(3) & ((\U_FSM_CONFIG|Selector23~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_FSM_CONFIG|clave_temp\(3),
	datad => \U_FSM_CONFIG|Selector23~2_combout\,
	combout => \U_FSM_CONFIG|Selector12~0_combout\);

-- Location: LCCOMB_X23_Y22_N14
\U_FSM_CONFIG|display_data[3]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[3]~feeder_combout\ = \U_FSM_CONFIG|Selector12~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|Selector12~0_combout\,
	combout => \U_FSM_CONFIG|display_data[3]~feeder_combout\);

-- Location: LCCOMB_X26_Y21_N22
\U_FSM_CONFIG|display_data[3]~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[3]~0_combout\ = (\U_FSM|state.CONFIG~q\ & (!\U_FSM_CONFIG|estado.ACTUALIZAR~q\ & !\U_FSM_CONFIG|estado.MOSTRAR~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|estado.ACTUALIZAR~q\,
	datad => \U_FSM_CONFIG|estado.MOSTRAR~q\,
	combout => \U_FSM_CONFIG|display_data[3]~0_combout\);

-- Location: FF_X23_Y22_N15
\U_FSM_CONFIG|display_data[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|display_data[3]~feeder_combout\,
	asdata => \U_FSM_CONFIG|hora_temp\(3),
	clrn => \ALT_INV_Reset~input_o\,
	sload => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(3));

-- Location: LCCOMB_X27_Y21_N8
\U_FSM_CONFIG|Selector14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector14~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & ((\U_FSM_CONFIG|hora_temp\(1)) # ((\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & \U_FSM_CONFIG|clave_temp\(1))))) # (!\U_FSM_CONFIG|estado.EDIT_HORARIO~q\ & 
-- (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM_CONFIG|clave_temp\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	datab => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datac => \U_FSM_CONFIG|clave_temp\(1),
	datad => \U_FSM_CONFIG|hora_temp\(1),
	combout => \U_FSM_CONFIG|Selector14~0_combout\);

-- Location: LCCOMB_X26_Y21_N14
\U_FSM_CONFIG|Selector14~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector14~1_combout\ = (\U_FSM_CONFIG|Selector14~0_combout\) # ((\U_FSM_CONFIG|estado.ID_MODI~q\) # ((\U_FSM_CONFIG|display_data\(1) & !\U_FSM_CONFIG|display_data~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector14~0_combout\,
	datab => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data~1_combout\,
	combout => \U_FSM_CONFIG|Selector14~1_combout\);

-- Location: FF_X26_Y21_N15
\U_FSM_CONFIG|display_data[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector14~1_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(1));

-- Location: LCCOMB_X24_Y22_N12
\U_FSM_CONFIG|Mux32~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Mux32~0_combout\ = (\U_TECLADO|key_latched\(1) & (\U_TECLADO|key_latched\(3) & (!\U_TECLADO|key_latched\(2) & \U_TECLADO|key_latched\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|key_latched\(1),
	datab => \U_TECLADO|key_latched\(3),
	datac => \U_TECLADO|key_latched\(2),
	datad => \U_TECLADO|key_latched\(0),
	combout => \U_FSM_CONFIG|Mux32~0_combout\);

-- Location: LCCOMB_X24_Y22_N2
\U_FSM_CONFIG|Selector15~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector15~3_combout\ = ((\U_TECLADO|tecla_valida~q\ & (!\U_FSM_CONFIG|tecla_ant~q\ & \U_FSM_CONFIG|Mux32~0_combout\))) # (!\U_FSM_CONFIG|estado.ID_MODI~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_TECLADO|tecla_valida~q\,
	datab => \U_FSM_CONFIG|tecla_ant~q\,
	datac => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_FSM_CONFIG|Mux32~0_combout\,
	combout => \U_FSM_CONFIG|Selector15~3_combout\);

-- Location: LCCOMB_X23_Y22_N0
\U_FSM_CONFIG|Selector15~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector15~2_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & ((\U_FSM_CONFIG|clave_temp\(0)))) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM_CONFIG|Selector15~3_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector15~3_combout\,
	datab => \U_FSM_CONFIG|clave_temp\(0),
	datad => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	combout => \U_FSM_CONFIG|Selector15~2_combout\);

-- Location: FF_X23_Y22_N1
\U_FSM_CONFIG|display_data[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector15~2_combout\,
	asdata => \U_FSM_CONFIG|hora_temp\(0),
	clrn => \ALT_INV_Reset~input_o\,
	sload => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(0));

-- Location: LCCOMB_X23_Y22_N20
\U_CONFIG_DISP|Mux6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux6~0_combout\ = (\U_FSM_CONFIG|display_data\(2) & (!\U_FSM_CONFIG|display_data\(1) & (\U_FSM_CONFIG|display_data\(3) $ (!\U_FSM_CONFIG|display_data\(0))))) # (!\U_FSM_CONFIG|display_data\(2) & (\U_FSM_CONFIG|display_data\(0) & 
-- (\U_FSM_CONFIG|display_data\(3) $ (!\U_FSM_CONFIG|display_data\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(2),
	datab => \U_FSM_CONFIG|display_data\(3),
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data\(0),
	combout => \U_CONFIG_DISP|Mux6~0_combout\);

-- Location: LCCOMB_X23_Y22_N26
\HEX0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~8_combout\ = (\process_0~1_combout\ & (((\U_CONFIG_DISP|Mux6~0_combout\)))) # (!\process_0~1_combout\ & (\U_PASS_DISP|Mux6~0_combout\ & (\process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux6~0_combout\,
	datab => \process_0~0_combout\,
	datac => \process_0~1_combout\,
	datad => \U_CONFIG_DISP|Mux6~0_combout\,
	combout => \HEX0~8_combout\);

-- Location: LCCOMB_X23_Y19_N10
\HEX2~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~10_combout\ = (!\U_FSM|state.ALM~q\ & !\U_FSM|state.ERR~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_FSM|state.ALM~q\,
	datad => \U_FSM|state.ERR~q\,
	combout => \HEX2~10_combout\);

-- Location: LCCOMB_X23_Y19_N8
\U_PASS_DISP|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux5~0_combout\ = (\U_SHIFT|reg_data\(3) & ((\U_SHIFT|reg_data\(0) & ((\U_SHIFT|reg_data\(1)))) # (!\U_SHIFT|reg_data\(0) & (\U_SHIFT|reg_data\(2))))) # (!\U_SHIFT|reg_data\(3) & (\U_SHIFT|reg_data\(2) & (\U_SHIFT|reg_data\(0) $ 
-- (\U_SHIFT|reg_data\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(3),
	datab => \U_SHIFT|reg_data\(0),
	datac => \U_SHIFT|reg_data\(2),
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_PASS_DISP|Mux5~0_combout\);

-- Location: LCCOMB_X23_Y19_N20
\HEX0~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~9_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux5~0_combout\)))) # (!\process_0~0_combout\ & (((!\U_FSM|state.D_OPEN~q\)) # (!\HEX2~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX2~10_combout\,
	datab => \process_0~0_combout\,
	datac => \U_PASS_DISP|Mux5~0_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX0~9_combout\);

-- Location: LCCOMB_X23_Y22_N16
\U_CONFIG_DISP|Mux5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux5~0_combout\ = (\U_FSM_CONFIG|display_data\(3) & ((\U_FSM_CONFIG|display_data\(0) & ((\U_FSM_CONFIG|display_data\(1)))) # (!\U_FSM_CONFIG|display_data\(0) & (\U_FSM_CONFIG|display_data\(2))))) # (!\U_FSM_CONFIG|display_data\(3) & 
-- (\U_FSM_CONFIG|display_data\(2) & (\U_FSM_CONFIG|display_data\(1) $ (\U_FSM_CONFIG|display_data\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001010101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(2),
	datab => \U_FSM_CONFIG|display_data\(3),
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data\(0),
	combout => \U_CONFIG_DISP|Mux5~0_combout\);

-- Location: LCCOMB_X23_Y22_N28
\HEX0~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~15_combout\ = (\U_FSM|state.CONFIG~q\ & ((\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_CONFIG_DISP|Mux5~0_combout\))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX0~9_combout\)))) # (!\U_FSM|state.CONFIG~q\ & (\HEX0~9_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \HEX0~9_combout\,
	datac => \U_FSM_CONFIG|mostrar_editor~q\,
	datad => \U_CONFIG_DISP|Mux5~0_combout\,
	combout => \HEX0~15_combout\);

-- Location: LCCOMB_X23_Y19_N14
\U_PASS_DISP|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux4~0_combout\ = (\U_SHIFT|reg_data\(3) & (\U_SHIFT|reg_data\(2) & ((\U_SHIFT|reg_data\(1)) # (!\U_SHIFT|reg_data\(0))))) # (!\U_SHIFT|reg_data\(3) & (!\U_SHIFT|reg_data\(0) & (!\U_SHIFT|reg_data\(2) & \U_SHIFT|reg_data\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(3),
	datab => \U_SHIFT|reg_data\(0),
	datac => \U_SHIFT|reg_data\(2),
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_PASS_DISP|Mux4~0_combout\);

-- Location: LCCOMB_X23_Y19_N12
\HEX0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~10_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux4~0_combout\)))) # (!\process_0~0_combout\ & (((!\U_FSM|state.D_OPEN~q\)) # (!\HEX2~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000111110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX2~10_combout\,
	datab => \process_0~0_combout\,
	datac => \U_PASS_DISP|Mux4~0_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX0~10_combout\);

-- Location: LCCOMB_X23_Y22_N18
\U_CONFIG_DISP|Mux4~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux4~0_combout\ = (\U_FSM_CONFIG|display_data\(2) & (\U_FSM_CONFIG|display_data\(3) & ((\U_FSM_CONFIG|display_data\(1)) # (!\U_FSM_CONFIG|display_data\(0))))) # (!\U_FSM_CONFIG|display_data\(2) & (!\U_FSM_CONFIG|display_data\(3) & 
-- (\U_FSM_CONFIG|display_data\(1) & !\U_FSM_CONFIG|display_data\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(2),
	datab => \U_FSM_CONFIG|display_data\(3),
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data\(0),
	combout => \U_CONFIG_DISP|Mux4~0_combout\);

-- Location: LCCOMB_X23_Y22_N22
\HEX0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~16_combout\ = (\U_FSM|state.CONFIG~q\ & ((\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_CONFIG_DISP|Mux4~0_combout\))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX0~10_combout\)))) # (!\U_FSM|state.CONFIG~q\ & (\HEX0~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \HEX0~10_combout\,
	datac => \U_FSM_CONFIG|mostrar_editor~q\,
	datad => \U_CONFIG_DISP|Mux4~0_combout\,
	combout => \HEX0~16_combout\);

-- Location: LCCOMB_X23_Y22_N24
\U_CONFIG_DISP|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux3~0_combout\ = (\U_FSM_CONFIG|display_data\(1) & ((\U_FSM_CONFIG|display_data\(2) & ((\U_FSM_CONFIG|display_data\(0)))) # (!\U_FSM_CONFIG|display_data\(2) & (\U_FSM_CONFIG|display_data\(3) & !\U_FSM_CONFIG|display_data\(0))))) # 
-- (!\U_FSM_CONFIG|display_data\(1) & (!\U_FSM_CONFIG|display_data\(3) & (\U_FSM_CONFIG|display_data\(2) $ (\U_FSM_CONFIG|display_data\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000101000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(2),
	datab => \U_FSM_CONFIG|display_data\(3),
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data\(0),
	combout => \U_CONFIG_DISP|Mux3~0_combout\);

-- Location: LCCOMB_X23_Y19_N18
\U_PASS_DISP|Mux3~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux3~0_combout\ = (\U_SHIFT|reg_data\(1) & ((\U_SHIFT|reg_data\(0) & ((\U_SHIFT|reg_data\(2)))) # (!\U_SHIFT|reg_data\(0) & (\U_SHIFT|reg_data\(3) & !\U_SHIFT|reg_data\(2))))) # (!\U_SHIFT|reg_data\(1) & (!\U_SHIFT|reg_data\(3) & 
-- (\U_SHIFT|reg_data\(0) $ (\U_SHIFT|reg_data\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(3),
	datab => \U_SHIFT|reg_data\(0),
	datac => \U_SHIFT|reg_data\(2),
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_PASS_DISP|Mux3~0_combout\);

-- Location: LCCOMB_X27_Y19_N4
\HEX0~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~11_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux3~0_combout\)))) # (!\process_0~0_combout\ & (((\U_FSM|state.D_OPEN~q\)) # (!\HEX2~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110110001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \HEX2~10_combout\,
	datac => \U_PASS_DISP|Mux3~0_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX0~11_combout\);

-- Location: LCCOMB_X27_Y22_N2
\HEX0~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~17_combout\ = (\U_FSM|state.CONFIG~q\ & ((\U_FSM_CONFIG|mostrar_editor~q\ & (\U_CONFIG_DISP|Mux3~0_combout\)) # (!\U_FSM_CONFIG|mostrar_editor~q\ & ((\HEX0~11_combout\))))) # (!\U_FSM|state.CONFIG~q\ & (((\HEX0~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONFIG_DISP|Mux3~0_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|mostrar_editor~q\,
	datad => \HEX0~11_combout\,
	combout => \HEX0~17_combout\);

-- Location: LCCOMB_X23_Y19_N16
\U_PASS_DISP|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux2~0_combout\ = (\U_SHIFT|reg_data\(1) & (!\U_SHIFT|reg_data\(3) & (\U_SHIFT|reg_data\(0)))) # (!\U_SHIFT|reg_data\(1) & ((\U_SHIFT|reg_data\(2) & (!\U_SHIFT|reg_data\(3))) # (!\U_SHIFT|reg_data\(2) & ((\U_SHIFT|reg_data\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(3),
	datab => \U_SHIFT|reg_data\(0),
	datac => \U_SHIFT|reg_data\(2),
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_PASS_DISP|Mux2~0_combout\);

-- Location: LCCOMB_X23_Y22_N2
\U_CONFIG_DISP|Mux2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux2~0_combout\ = (\U_FSM_CONFIG|display_data\(1) & (((!\U_FSM_CONFIG|display_data\(3) & \U_FSM_CONFIG|display_data\(0))))) # (!\U_FSM_CONFIG|display_data\(1) & ((\U_FSM_CONFIG|display_data\(2) & (!\U_FSM_CONFIG|display_data\(3))) # 
-- (!\U_FSM_CONFIG|display_data\(2) & ((\U_FSM_CONFIG|display_data\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(2),
	datab => \U_FSM_CONFIG|display_data\(3),
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data\(0),
	combout => \U_CONFIG_DISP|Mux2~0_combout\);

-- Location: LCCOMB_X23_Y22_N4
\HEX0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~12_combout\ = (\process_0~1_combout\ & (((\U_CONFIG_DISP|Mux2~0_combout\)))) # (!\process_0~1_combout\ & (\U_PASS_DISP|Mux2~0_combout\ & (\process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux2~0_combout\,
	datab => \process_0~0_combout\,
	datac => \process_0~1_combout\,
	datad => \U_CONFIG_DISP|Mux2~0_combout\,
	combout => \HEX0~12_combout\);

-- Location: LCCOMB_X23_Y19_N2
\U_PASS_DISP|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux1~0_combout\ = (\U_SHIFT|reg_data\(0) & (\U_SHIFT|reg_data\(3) $ (((\U_SHIFT|reg_data\(1)) # (!\U_SHIFT|reg_data\(2)))))) # (!\U_SHIFT|reg_data\(0) & (!\U_SHIFT|reg_data\(3) & (!\U_SHIFT|reg_data\(2) & \U_SHIFT|reg_data\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(3),
	datab => \U_SHIFT|reg_data\(0),
	datac => \U_SHIFT|reg_data\(2),
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_PASS_DISP|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y22_N6
\U_CONFIG_DISP|Mux1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux1~0_combout\ = (\U_FSM_CONFIG|display_data\(2) & (\U_FSM_CONFIG|display_data\(0) & (\U_FSM_CONFIG|display_data\(3) $ (\U_FSM_CONFIG|display_data\(1))))) # (!\U_FSM_CONFIG|display_data\(2) & (!\U_FSM_CONFIG|display_data\(3) & 
-- ((\U_FSM_CONFIG|display_data\(1)) # (\U_FSM_CONFIG|display_data\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011100100010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(2),
	datab => \U_FSM_CONFIG|display_data\(3),
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data\(0),
	combout => \U_CONFIG_DISP|Mux1~0_combout\);

-- Location: LCCOMB_X23_Y22_N12
\HEX0~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~13_combout\ = (\process_0~1_combout\ & (((\U_CONFIG_DISP|Mux1~0_combout\)))) # (!\process_0~1_combout\ & (\U_PASS_DISP|Mux1~0_combout\ & (\process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux1~0_combout\,
	datab => \process_0~0_combout\,
	datac => \process_0~1_combout\,
	datad => \U_CONFIG_DISP|Mux1~0_combout\,
	combout => \HEX0~13_combout\);

-- Location: LCCOMB_X23_Y19_N4
\U_PASS_DISP|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux0~0_combout\ = (\U_SHIFT|reg_data\(0) & ((\U_SHIFT|reg_data\(3)) # (\U_SHIFT|reg_data\(2) $ (\U_SHIFT|reg_data\(1))))) # (!\U_SHIFT|reg_data\(0) & ((\U_SHIFT|reg_data\(1)) # (\U_SHIFT|reg_data\(3) $ (\U_SHIFT|reg_data\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(3),
	datab => \U_SHIFT|reg_data\(0),
	datac => \U_SHIFT|reg_data\(2),
	datad => \U_SHIFT|reg_data\(1),
	combout => \U_PASS_DISP|Mux0~0_combout\);

-- Location: LCCOMB_X23_Y19_N22
\HEX0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~14_combout\ = (\process_0~0_combout\ & (((!\U_PASS_DISP|Mux0~0_combout\)))) # (!\process_0~0_combout\ & (((\U_FSM|state.D_OPEN~q\)) # (!\HEX2~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111100011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX2~10_combout\,
	datab => \process_0~0_combout\,
	datac => \U_PASS_DISP|Mux0~0_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX0~14_combout\);

-- Location: LCCOMB_X23_Y22_N10
\U_CONFIG_DISP|Mux0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux0~0_combout\ = (\U_FSM_CONFIG|display_data\(0) & ((\U_FSM_CONFIG|display_data\(3)) # (\U_FSM_CONFIG|display_data\(2) $ (\U_FSM_CONFIG|display_data\(1))))) # (!\U_FSM_CONFIG|display_data\(0) & ((\U_FSM_CONFIG|display_data\(1)) # 
-- (\U_FSM_CONFIG|display_data\(2) $ (\U_FSM_CONFIG|display_data\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111011110110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(2),
	datab => \U_FSM_CONFIG|display_data\(3),
	datac => \U_FSM_CONFIG|display_data\(1),
	datad => \U_FSM_CONFIG|display_data\(0),
	combout => \U_CONFIG_DISP|Mux0~0_combout\);

-- Location: LCCOMB_X23_Y22_N8
\HEX0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX0~18_combout\ = (\U_FSM|state.CONFIG~q\ & ((\U_FSM_CONFIG|mostrar_editor~q\ & ((!\U_CONFIG_DISP|Mux0~0_combout\))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX0~14_combout\)))) # (!\U_FSM|state.CONFIG~q\ & (\HEX0~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \HEX0~14_combout\,
	datac => \U_FSM_CONFIG|mostrar_editor~q\,
	datad => \U_CONFIG_DISP|Mux0~0_combout\,
	combout => \HEX0~18_combout\);

-- Location: LCCOMB_X26_Y21_N12
\U_FSM_CONFIG|Selector10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector10~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & ((\U_FSM_CONFIG|clave_temp\(5)))) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM_CONFIG|estado.ID_MODI~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datac => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_FSM_CONFIG|clave_temp\(5),
	combout => \U_FSM_CONFIG|Selector10~0_combout\);

-- Location: FF_X26_Y21_N13
\U_FSM_CONFIG|display_data[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector10~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(5));

-- Location: LCCOMB_X29_Y21_N14
\U_FSM_CONFIG|Selector9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector9~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & ((\U_FSM_CONFIG|clave_temp\(6)) # ((!\U_FSM_CONFIG|display_data~1_combout\ & \U_FSM_CONFIG|display_data\(6))))) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & 
-- (!\U_FSM_CONFIG|display_data~1_combout\ & (\U_FSM_CONFIG|display_data\(6))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|display_data~1_combout\,
	datac => \U_FSM_CONFIG|display_data\(6),
	datad => \U_FSM_CONFIG|clave_temp\(6),
	combout => \U_FSM_CONFIG|Selector9~0_combout\);

-- Location: FF_X29_Y21_N15
\U_FSM_CONFIG|display_data[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector9~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(6));

-- Location: LCCOMB_X24_Y21_N4
\U_FSM_CONFIG|display_data[4]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[4]~feeder_combout\ = \U_FSM_CONFIG|Selector15~3_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector15~3_combout\,
	combout => \U_FSM_CONFIG|display_data[4]~feeder_combout\);

-- Location: FF_X24_Y21_N5
\U_FSM_CONFIG|display_data[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|display_data[4]~feeder_combout\,
	asdata => \U_FSM_CONFIG|clave_temp\(4),
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	sload => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(4));

-- Location: LCCOMB_X26_Y21_N20
\U_FSM_CONFIG|display_data[7]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[7]~feeder_combout\ = \U_FSM_CONFIG|Selector12~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|Selector12~1_combout\,
	combout => \U_FSM_CONFIG|display_data[7]~feeder_combout\);

-- Location: FF_X26_Y21_N21
\U_FSM_CONFIG|display_data[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|display_data[7]~feeder_combout\,
	asdata => \U_FSM_CONFIG|clave_temp\(7),
	clrn => \ALT_INV_Reset~input_o\,
	sload => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(7));

-- Location: LCCOMB_X26_Y24_N10
\U_CONFIG_DISP|Mux13~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux13~0_combout\ = (\U_FSM_CONFIG|display_data\(6) & (!\U_FSM_CONFIG|display_data\(5) & (\U_FSM_CONFIG|display_data\(4) $ (!\U_FSM_CONFIG|display_data\(7))))) # (!\U_FSM_CONFIG|display_data\(6) & (\U_FSM_CONFIG|display_data\(4) & 
-- (\U_FSM_CONFIG|display_data\(5) $ (!\U_FSM_CONFIG|display_data\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(5),
	datab => \U_FSM_CONFIG|display_data\(6),
	datac => \U_FSM_CONFIG|display_data\(4),
	datad => \U_FSM_CONFIG|display_data\(7),
	combout => \U_CONFIG_DISP|Mux13~0_combout\);

-- Location: LCCOMB_X28_Y18_N20
\U_PASS_DISP|Mux13~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux13~0_combout\ = (\U_SHIFT|reg_data\(6) & (!\U_SHIFT|reg_data\(5) & (\U_SHIFT|reg_data\(4) $ (!\U_SHIFT|reg_data\(7))))) # (!\U_SHIFT|reg_data\(6) & (\U_SHIFT|reg_data\(4) & (\U_SHIFT|reg_data\(5) $ (!\U_SHIFT|reg_data\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(5),
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_SHIFT|reg_data\(6),
	datad => \U_SHIFT|reg_data\(7),
	combout => \U_PASS_DISP|Mux13~0_combout\);

-- Location: LCCOMB_X23_Y20_N22
\HEX1~7\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~7_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux13~0_combout\)))) # (!\process_0~0_combout\ & (\HEX1~6_combout\ $ ((!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101101000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \HEX1~6_combout\,
	datac => \HEX2~10_combout\,
	datad => \U_PASS_DISP|Mux13~0_combout\,
	combout => \HEX1~7_combout\);

-- Location: LCCOMB_X26_Y24_N0
\HEX1~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~14_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & (\U_CONFIG_DISP|Mux13~0_combout\)) # (!\U_FSM|state.CONFIG~q\ & ((\HEX1~7_combout\))))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (((\HEX1~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONFIG_DISP|Mux13~0_combout\,
	datab => \U_FSM_CONFIG|mostrar_editor~q\,
	datac => \HEX1~7_combout\,
	datad => \U_FSM|state.CONFIG~q\,
	combout => \HEX1~14_combout\);

-- Location: LCCOMB_X29_Y20_N28
\U_PASS_DISP|Mux12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux12~0_combout\ = (\U_SHIFT|reg_data\(5) & ((\U_SHIFT|reg_data\(4) & ((\U_SHIFT|reg_data\(7)))) # (!\U_SHIFT|reg_data\(4) & (\U_SHIFT|reg_data\(6))))) # (!\U_SHIFT|reg_data\(5) & (\U_SHIFT|reg_data\(6) & (\U_SHIFT|reg_data\(4) $ 
-- (\U_SHIFT|reg_data\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(5),
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_SHIFT|reg_data\(6),
	datad => \U_SHIFT|reg_data\(7),
	combout => \U_PASS_DISP|Mux12~0_combout\);

-- Location: LCCOMB_X26_Y24_N24
\U_CONFIG_DISP|Mux12~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux12~0_combout\ = (\U_FSM_CONFIG|display_data\(5) & ((\U_FSM_CONFIG|display_data\(4) & ((\U_FSM_CONFIG|display_data\(7)))) # (!\U_FSM_CONFIG|display_data\(4) & (\U_FSM_CONFIG|display_data\(6))))) # (!\U_FSM_CONFIG|display_data\(5) & 
-- (\U_FSM_CONFIG|display_data\(6) & (\U_FSM_CONFIG|display_data\(4) $ (\U_FSM_CONFIG|display_data\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(5),
	datab => \U_FSM_CONFIG|display_data\(6),
	datac => \U_FSM_CONFIG|display_data\(4),
	datad => \U_FSM_CONFIG|display_data\(7),
	combout => \U_CONFIG_DISP|Mux12~0_combout\);

-- Location: LCCOMB_X26_Y24_N18
\HEX1~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~8_combout\ = (\process_0~1_combout\ & (((\U_CONFIG_DISP|Mux12~0_combout\)))) # (!\process_0~1_combout\ & ((\U_PASS_DISP|Mux12~0_combout\) # ((!\process_0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100100011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux12~0_combout\,
	datab => \process_0~1_combout\,
	datac => \process_0~0_combout\,
	datad => \U_CONFIG_DISP|Mux12~0_combout\,
	combout => \HEX1~8_combout\);

-- Location: LCCOMB_X29_Y20_N30
\U_PASS_DISP|Mux11~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux11~0_combout\ = (\U_SHIFT|reg_data\(6) & (\U_SHIFT|reg_data\(7) & ((\U_SHIFT|reg_data\(5)) # (!\U_SHIFT|reg_data\(4))))) # (!\U_SHIFT|reg_data\(6) & (\U_SHIFT|reg_data\(5) & (!\U_SHIFT|reg_data\(4) & !\U_SHIFT|reg_data\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(5),
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_SHIFT|reg_data\(6),
	datad => \U_SHIFT|reg_data\(7),
	combout => \U_PASS_DISP|Mux11~0_combout\);

-- Location: LCCOMB_X26_Y24_N4
\U_CONFIG_DISP|Mux11~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux11~0_combout\ = (\U_FSM_CONFIG|display_data\(6) & (\U_FSM_CONFIG|display_data\(7) & ((\U_FSM_CONFIG|display_data\(5)) # (!\U_FSM_CONFIG|display_data\(4))))) # (!\U_FSM_CONFIG|display_data\(6) & (\U_FSM_CONFIG|display_data\(5) & 
-- (!\U_FSM_CONFIG|display_data\(4) & !\U_FSM_CONFIG|display_data\(7))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(5),
	datab => \U_FSM_CONFIG|display_data\(6),
	datac => \U_FSM_CONFIG|display_data\(4),
	datad => \U_FSM_CONFIG|display_data\(7),
	combout => \U_CONFIG_DISP|Mux11~0_combout\);

-- Location: LCCOMB_X26_Y24_N26
\HEX1~9\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~9_combout\ = (\process_0~1_combout\ & (((\U_CONFIG_DISP|Mux11~0_combout\)))) # (!\process_0~1_combout\ & ((\U_PASS_DISP|Mux11~0_combout\) # ((!\process_0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010111011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux11~0_combout\,
	datab => \process_0~0_combout\,
	datac => \U_CONFIG_DISP|Mux11~0_combout\,
	datad => \process_0~1_combout\,
	combout => \HEX1~9_combout\);

-- Location: LCCOMB_X26_Y24_N12
\U_CONFIG_DISP|Mux10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux10~0_combout\ = (\U_FSM_CONFIG|display_data\(5) & ((\U_FSM_CONFIG|display_data\(6) & (\U_FSM_CONFIG|display_data\(4))) # (!\U_FSM_CONFIG|display_data\(6) & (!\U_FSM_CONFIG|display_data\(4) & \U_FSM_CONFIG|display_data\(7))))) # 
-- (!\U_FSM_CONFIG|display_data\(5) & (!\U_FSM_CONFIG|display_data\(7) & (\U_FSM_CONFIG|display_data\(6) $ (\U_FSM_CONFIG|display_data\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(5),
	datab => \U_FSM_CONFIG|display_data\(6),
	datac => \U_FSM_CONFIG|display_data\(4),
	datad => \U_FSM_CONFIG|display_data\(7),
	combout => \U_CONFIG_DISP|Mux10~0_combout\);

-- Location: LCCOMB_X28_Y18_N6
\U_PASS_DISP|Mux10~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux10~0_combout\ = (\U_SHIFT|reg_data\(5) & ((\U_SHIFT|reg_data\(4) & (\U_SHIFT|reg_data\(6))) # (!\U_SHIFT|reg_data\(4) & (!\U_SHIFT|reg_data\(6) & \U_SHIFT|reg_data\(7))))) # (!\U_SHIFT|reg_data\(5) & (!\U_SHIFT|reg_data\(7) & 
-- (\U_SHIFT|reg_data\(4) $ (\U_SHIFT|reg_data\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(5),
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_SHIFT|reg_data\(6),
	datad => \U_SHIFT|reg_data\(7),
	combout => \U_PASS_DISP|Mux10~0_combout\);

-- Location: LCCOMB_X23_Y20_N20
\HEX1~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~10_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux10~0_combout\)))) # (!\process_0~0_combout\ & (\HEX1~6_combout\ & (!\HEX2~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \HEX1~6_combout\,
	datac => \HEX2~10_combout\,
	datad => \U_PASS_DISP|Mux10~0_combout\,
	combout => \HEX1~10_combout\);

-- Location: LCCOMB_X26_Y24_N14
\HEX1~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~15_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & (\U_CONFIG_DISP|Mux10~0_combout\)) # (!\U_FSM|state.CONFIG~q\ & ((\HEX1~10_combout\))))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (((\HEX1~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONFIG_DISP|Mux10~0_combout\,
	datab => \U_FSM_CONFIG|mostrar_editor~q\,
	datac => \HEX1~10_combout\,
	datad => \U_FSM|state.CONFIG~q\,
	combout => \HEX1~15_combout\);

-- Location: LCCOMB_X26_Y24_N2
\U_CONFIG_DISP|Mux9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux9~0_combout\ = (\U_FSM_CONFIG|display_data\(5) & (((\U_FSM_CONFIG|display_data\(4) & !\U_FSM_CONFIG|display_data\(7))))) # (!\U_FSM_CONFIG|display_data\(5) & ((\U_FSM_CONFIG|display_data\(6) & ((!\U_FSM_CONFIG|display_data\(7)))) # 
-- (!\U_FSM_CONFIG|display_data\(6) & (\U_FSM_CONFIG|display_data\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(5),
	datab => \U_FSM_CONFIG|display_data\(6),
	datac => \U_FSM_CONFIG|display_data\(4),
	datad => \U_FSM_CONFIG|display_data\(7),
	combout => \U_CONFIG_DISP|Mux9~0_combout\);

-- Location: LCCOMB_X29_Y20_N24
\U_PASS_DISP|Mux9~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux9~0_combout\ = (\U_SHIFT|reg_data\(5) & (\U_SHIFT|reg_data\(4) & ((!\U_SHIFT|reg_data\(7))))) # (!\U_SHIFT|reg_data\(5) & ((\U_SHIFT|reg_data\(6) & ((!\U_SHIFT|reg_data\(7)))) # (!\U_SHIFT|reg_data\(6) & (\U_SHIFT|reg_data\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(5),
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_SHIFT|reg_data\(6),
	datad => \U_SHIFT|reg_data\(7),
	combout => \U_PASS_DISP|Mux9~0_combout\);

-- Location: LCCOMB_X26_Y24_N28
\HEX1~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~11_combout\ = (\process_0~1_combout\ & (\U_CONFIG_DISP|Mux9~0_combout\)) # (!\process_0~1_combout\ & (((\process_0~0_combout\ & \U_PASS_DISP|Mux9~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONFIG_DISP|Mux9~0_combout\,
	datab => \process_0~1_combout\,
	datac => \process_0~0_combout\,
	datad => \U_PASS_DISP|Mux9~0_combout\,
	combout => \HEX1~11_combout\);

-- Location: LCCOMB_X29_Y20_N10
\U_PASS_DISP|Mux8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux8~0_combout\ = (\U_SHIFT|reg_data\(5) & (!\U_SHIFT|reg_data\(7) & ((\U_SHIFT|reg_data\(4)) # (!\U_SHIFT|reg_data\(6))))) # (!\U_SHIFT|reg_data\(5) & (\U_SHIFT|reg_data\(4) & (\U_SHIFT|reg_data\(6) $ (!\U_SHIFT|reg_data\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(5),
	datab => \U_SHIFT|reg_data\(4),
	datac => \U_SHIFT|reg_data\(6),
	datad => \U_SHIFT|reg_data\(7),
	combout => \U_PASS_DISP|Mux8~0_combout\);

-- Location: LCCOMB_X26_Y24_N22
\U_CONFIG_DISP|Mux8~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux8~0_combout\ = (\U_FSM_CONFIG|display_data\(5) & (!\U_FSM_CONFIG|display_data\(7) & ((\U_FSM_CONFIG|display_data\(4)) # (!\U_FSM_CONFIG|display_data\(6))))) # (!\U_FSM_CONFIG|display_data\(5) & (\U_FSM_CONFIG|display_data\(4) & 
-- (\U_FSM_CONFIG|display_data\(6) $ (!\U_FSM_CONFIG|display_data\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(5),
	datab => \U_FSM_CONFIG|display_data\(6),
	datac => \U_FSM_CONFIG|display_data\(4),
	datad => \U_FSM_CONFIG|display_data\(7),
	combout => \U_CONFIG_DISP|Mux8~0_combout\);

-- Location: LCCOMB_X26_Y24_N8
\HEX1~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~12_combout\ = (\process_0~1_combout\ & (((\U_CONFIG_DISP|Mux8~0_combout\)))) # (!\process_0~1_combout\ & (\U_PASS_DISP|Mux8~0_combout\ & (\process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux8~0_combout\,
	datab => \process_0~0_combout\,
	datac => \U_CONFIG_DISP|Mux8~0_combout\,
	datad => \process_0~1_combout\,
	combout => \HEX1~12_combout\);

-- Location: LCCOMB_X26_Y24_N6
\U_CONFIG_DISP|Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux7~0_combout\ = (\U_FSM_CONFIG|display_data\(4) & ((\U_FSM_CONFIG|display_data\(7)) # (\U_FSM_CONFIG|display_data\(5) $ (\U_FSM_CONFIG|display_data\(6))))) # (!\U_FSM_CONFIG|display_data\(4) & ((\U_FSM_CONFIG|display_data\(5)) # 
-- (\U_FSM_CONFIG|display_data\(6) $ (\U_FSM_CONFIG|display_data\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101101101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(5),
	datab => \U_FSM_CONFIG|display_data\(6),
	datac => \U_FSM_CONFIG|display_data\(4),
	datad => \U_FSM_CONFIG|display_data\(7),
	combout => \U_CONFIG_DISP|Mux7~0_combout\);

-- Location: LCCOMB_X28_Y19_N8
\U_PASS_DISP|Mux7~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux7~0_combout\ = (\U_SHIFT|reg_data\(4) & ((\U_SHIFT|reg_data\(7)) # (\U_SHIFT|reg_data\(5) $ (\U_SHIFT|reg_data\(6))))) # (!\U_SHIFT|reg_data\(4) & ((\U_SHIFT|reg_data\(5)) # (\U_SHIFT|reg_data\(7) $ (\U_SHIFT|reg_data\(6)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101111111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(4),
	datab => \U_SHIFT|reg_data\(7),
	datac => \U_SHIFT|reg_data\(5),
	datad => \U_SHIFT|reg_data\(6),
	combout => \U_PASS_DISP|Mux7~0_combout\);

-- Location: LCCOMB_X27_Y19_N22
\HEX1~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~13_combout\ = (\process_0~0_combout\ & (!\U_PASS_DISP|Mux7~0_combout\)) # (!\process_0~0_combout\ & (((!\U_FSM|state.D_OPEN~q\) # (!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \U_PASS_DISP|Mux7~0_combout\,
	datac => \HEX2~10_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX1~13_combout\);

-- Location: LCCOMB_X26_Y24_N20
\HEX1~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX1~16_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & (!\U_CONFIG_DISP|Mux7~0_combout\)) # (!\U_FSM|state.CONFIG~q\ & ((\HEX1~13_combout\))))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (((\HEX1~13_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONFIG_DISP|Mux7~0_combout\,
	datab => \U_FSM_CONFIG|mostrar_editor~q\,
	datac => \HEX1~13_combout\,
	datad => \U_FSM|state.CONFIG~q\,
	combout => \HEX1~16_combout\);

-- Location: LCCOMB_X24_Y19_N16
\U_PASS_DISP|Mux20~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux20~0_combout\ = (\U_SHIFT|reg_data\(11) & (\U_SHIFT|reg_data\(8) & (\U_SHIFT|reg_data\(10) $ (\U_SHIFT|reg_data\(9))))) # (!\U_SHIFT|reg_data\(11) & (!\U_SHIFT|reg_data\(9) & (\U_SHIFT|reg_data\(8) $ (\U_SHIFT|reg_data\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100010010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(11),
	datab => \U_SHIFT|reg_data\(8),
	datac => \U_SHIFT|reg_data\(10),
	datad => \U_SHIFT|reg_data\(9),
	combout => \U_PASS_DISP|Mux20~0_combout\);

-- Location: LCCOMB_X23_Y19_N24
\HEX2~11\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~11_combout\ = (\process_0~0_combout\ & (\U_PASS_DISP|Mux20~0_combout\)) # (!\process_0~0_combout\ & (((!\U_FSM|state.D_OPEN~q\ & \HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux20~0_combout\,
	datab => \U_FSM|state.D_OPEN~q\,
	datac => \HEX2~10_combout\,
	datad => \process_0~0_combout\,
	combout => \HEX2~11_combout\);

-- Location: LCCOMB_X24_Y21_N10
\U_FSM_CONFIG|display_data[8]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[8]~feeder_combout\ = \U_FSM_CONFIG|Selector15~3_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector15~3_combout\,
	combout => \U_FSM_CONFIG|display_data[8]~feeder_combout\);

-- Location: FF_X24_Y21_N11
\U_FSM_CONFIG|display_data[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|display_data[8]~feeder_combout\,
	asdata => \U_FSM_CONFIG|clave_temp\(8),
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	sload => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(8));

-- Location: LCCOMB_X26_Y21_N30
\U_FSM_CONFIG|Selector5~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector5~0_combout\ = (\U_FSM_CONFIG|clave_temp\(10) & ((\U_FSM_CONFIG|estado.EDIT_CLAVE~q\) # ((\U_FSM_CONFIG|display_data\(10) & !\U_FSM_CONFIG|display_data~1_combout\)))) # (!\U_FSM_CONFIG|clave_temp\(10) & 
-- (((\U_FSM_CONFIG|display_data\(10) & !\U_FSM_CONFIG|display_data~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|clave_temp\(10),
	datab => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datac => \U_FSM_CONFIG|display_data\(10),
	datad => \U_FSM_CONFIG|display_data~1_combout\,
	combout => \U_FSM_CONFIG|Selector5~0_combout\);

-- Location: FF_X26_Y21_N31
\U_FSM_CONFIG|display_data[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector5~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(10));

-- Location: LCCOMB_X26_Y21_N18
\U_FSM_CONFIG|display_data[11]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[11]~feeder_combout\ = \U_FSM_CONFIG|Selector12~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|Selector12~1_combout\,
	combout => \U_FSM_CONFIG|display_data[11]~feeder_combout\);

-- Location: FF_X26_Y21_N19
\U_FSM_CONFIG|display_data[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|display_data[11]~feeder_combout\,
	asdata => \U_FSM_CONFIG|clave_temp\(11),
	clrn => \ALT_INV_Reset~input_o\,
	sload => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(11));

-- Location: LCCOMB_X24_Y21_N0
\U_FSM_CONFIG|Selector6~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector6~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & ((\U_FSM_CONFIG|clave_temp\(9)))) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM_CONFIG|estado.ID_MODI~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_FSM_CONFIG|clave_temp\(9),
	combout => \U_FSM_CONFIG|Selector6~0_combout\);

-- Location: FF_X24_Y21_N1
\U_FSM_CONFIG|display_data[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector6~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(9));

-- Location: LCCOMB_X24_Y21_N2
\U_CONFIG_DISP|Mux20~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux20~0_combout\ = (\U_FSM_CONFIG|display_data\(10) & (!\U_FSM_CONFIG|display_data\(9) & (\U_FSM_CONFIG|display_data\(8) $ (!\U_FSM_CONFIG|display_data\(11))))) # (!\U_FSM_CONFIG|display_data\(10) & (\U_FSM_CONFIG|display_data\(8) & 
-- (\U_FSM_CONFIG|display_data\(11) $ (!\U_FSM_CONFIG|display_data\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(8),
	datab => \U_FSM_CONFIG|display_data\(10),
	datac => \U_FSM_CONFIG|display_data\(11),
	datad => \U_FSM_CONFIG|display_data\(9),
	combout => \U_CONFIG_DISP|Mux20~0_combout\);

-- Location: LCCOMB_X24_Y21_N8
\HEX2~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~18_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & ((\U_CONFIG_DISP|Mux20~0_combout\))) # (!\U_FSM|state.CONFIG~q\ & (\HEX2~11_combout\)))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX2~11_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|mostrar_editor~q\,
	datab => \HEX2~11_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_CONFIG_DISP|Mux20~0_combout\,
	combout => \HEX2~18_combout\);

-- Location: LCCOMB_X24_Y21_N16
\U_CONFIG_DISP|Mux19~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux19~0_combout\ = (\U_FSM_CONFIG|display_data\(11) & ((\U_FSM_CONFIG|display_data\(8) & ((\U_FSM_CONFIG|display_data\(9)))) # (!\U_FSM_CONFIG|display_data\(8) & (\U_FSM_CONFIG|display_data\(10))))) # (!\U_FSM_CONFIG|display_data\(11) & 
-- (\U_FSM_CONFIG|display_data\(10) & (\U_FSM_CONFIG|display_data\(8) $ (\U_FSM_CONFIG|display_data\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010001001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(8),
	datab => \U_FSM_CONFIG|display_data\(10),
	datac => \U_FSM_CONFIG|display_data\(11),
	datad => \U_FSM_CONFIG|display_data\(9),
	combout => \U_CONFIG_DISP|Mux19~0_combout\);

-- Location: LCCOMB_X24_Y19_N14
\U_PASS_DISP|Mux19~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux19~0_combout\ = (\U_SHIFT|reg_data\(11) & ((\U_SHIFT|reg_data\(8) & ((\U_SHIFT|reg_data\(9)))) # (!\U_SHIFT|reg_data\(8) & (\U_SHIFT|reg_data\(10))))) # (!\U_SHIFT|reg_data\(11) & (\U_SHIFT|reg_data\(10) & (\U_SHIFT|reg_data\(8) $ 
-- (\U_SHIFT|reg_data\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100001100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(11),
	datab => \U_SHIFT|reg_data\(8),
	datac => \U_SHIFT|reg_data\(10),
	datad => \U_SHIFT|reg_data\(9),
	combout => \U_PASS_DISP|Mux19~0_combout\);

-- Location: LCCOMB_X24_Y19_N24
\HEX2~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~12_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux19~0_combout\)))) # (!\process_0~0_combout\ & (\HEX1~6_combout\ & ((!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX1~6_combout\,
	datab => \U_PASS_DISP|Mux19~0_combout\,
	datac => \process_0~0_combout\,
	datad => \HEX2~10_combout\,
	combout => \HEX2~12_combout\);

-- Location: LCCOMB_X24_Y21_N6
\HEX2~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~19_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & (\U_CONFIG_DISP|Mux19~0_combout\)) # (!\U_FSM|state.CONFIG~q\ & ((\HEX2~12_combout\))))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (((\HEX2~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|mostrar_editor~q\,
	datab => \U_CONFIG_DISP|Mux19~0_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \HEX2~12_combout\,
	combout => \HEX2~19_combout\);

-- Location: LCCOMB_X24_Y19_N18
\U_PASS_DISP|Mux18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux18~0_combout\ = (\U_SHIFT|reg_data\(11) & (\U_SHIFT|reg_data\(10) & ((\U_SHIFT|reg_data\(9)) # (!\U_SHIFT|reg_data\(8))))) # (!\U_SHIFT|reg_data\(11) & (!\U_SHIFT|reg_data\(8) & (!\U_SHIFT|reg_data\(10) & \U_SHIFT|reg_data\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(11),
	datab => \U_SHIFT|reg_data\(8),
	datac => \U_SHIFT|reg_data\(10),
	datad => \U_SHIFT|reg_data\(9),
	combout => \U_PASS_DISP|Mux18~0_combout\);

-- Location: LCCOMB_X24_Y19_N12
\HEX2~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~13_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux18~0_combout\)))) # (!\process_0~0_combout\ & (\HEX1~6_combout\ $ (((\HEX2~10_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100010111001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX1~6_combout\,
	datab => \U_PASS_DISP|Mux18~0_combout\,
	datac => \process_0~0_combout\,
	datad => \HEX2~10_combout\,
	combout => \HEX2~13_combout\);

-- Location: LCCOMB_X24_Y21_N18
\U_CONFIG_DISP|Mux18~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux18~0_combout\ = (\U_FSM_CONFIG|display_data\(10) & (\U_FSM_CONFIG|display_data\(11) & ((\U_FSM_CONFIG|display_data\(9)) # (!\U_FSM_CONFIG|display_data\(8))))) # (!\U_FSM_CONFIG|display_data\(10) & (!\U_FSM_CONFIG|display_data\(8) & 
-- (!\U_FSM_CONFIG|display_data\(11) & \U_FSM_CONFIG|display_data\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(8),
	datab => \U_FSM_CONFIG|display_data\(10),
	datac => \U_FSM_CONFIG|display_data\(11),
	datad => \U_FSM_CONFIG|display_data\(9),
	combout => \U_CONFIG_DISP|Mux18~0_combout\);

-- Location: LCCOMB_X24_Y21_N24
\HEX2~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~20_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & ((\U_CONFIG_DISP|Mux18~0_combout\))) # (!\U_FSM|state.CONFIG~q\ & (\HEX2~13_combout\)))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX2~13_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|mostrar_editor~q\,
	datab => \HEX2~13_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_CONFIG_DISP|Mux18~0_combout\,
	combout => \HEX2~20_combout\);

-- Location: LCCOMB_X24_Y19_N2
\U_PASS_DISP|Mux17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux17~0_combout\ = (\U_SHIFT|reg_data\(9) & ((\U_SHIFT|reg_data\(8) & ((\U_SHIFT|reg_data\(10)))) # (!\U_SHIFT|reg_data\(8) & (\U_SHIFT|reg_data\(11) & !\U_SHIFT|reg_data\(10))))) # (!\U_SHIFT|reg_data\(9) & (!\U_SHIFT|reg_data\(11) & 
-- (\U_SHIFT|reg_data\(8) $ (\U_SHIFT|reg_data\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001000010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(11),
	datab => \U_SHIFT|reg_data\(8),
	datac => \U_SHIFT|reg_data\(10),
	datad => \U_SHIFT|reg_data\(9),
	combout => \U_PASS_DISP|Mux17~0_combout\);

-- Location: LCCOMB_X24_Y19_N4
\HEX2~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~14_combout\ = (!\process_0~1_combout\ & ((\process_0~0_combout\ & ((\U_PASS_DISP|Mux17~0_combout\))) # (!\process_0~0_combout\ & (!\HEX1~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX1~6_combout\,
	datab => \process_0~1_combout\,
	datac => \process_0~0_combout\,
	datad => \U_PASS_DISP|Mux17~0_combout\,
	combout => \HEX2~14_combout\);

-- Location: LCCOMB_X24_Y21_N12
\U_CONFIG_DISP|Mux17~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux17~0_combout\ = (\U_FSM_CONFIG|display_data\(9) & ((\U_FSM_CONFIG|display_data\(8) & (\U_FSM_CONFIG|display_data\(10))) # (!\U_FSM_CONFIG|display_data\(8) & (!\U_FSM_CONFIG|display_data\(10) & \U_FSM_CONFIG|display_data\(11))))) # 
-- (!\U_FSM_CONFIG|display_data\(9) & (!\U_FSM_CONFIG|display_data\(11) & (\U_FSM_CONFIG|display_data\(8) $ (\U_FSM_CONFIG|display_data\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(8),
	datab => \U_FSM_CONFIG|display_data\(10),
	datac => \U_FSM_CONFIG|display_data\(11),
	datad => \U_FSM_CONFIG|display_data\(9),
	combout => \U_CONFIG_DISP|Mux17~0_combout\);

-- Location: LCCOMB_X24_Y21_N14
\HEX2~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~21_combout\ = (\HEX2~14_combout\) # ((\U_FSM_CONFIG|mostrar_editor~q\ & (\U_FSM|state.CONFIG~q\ & \U_CONFIG_DISP|Mux17~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|mostrar_editor~q\,
	datab => \HEX2~14_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_CONFIG_DISP|Mux17~0_combout\,
	combout => \HEX2~21_combout\);

-- Location: LCCOMB_X24_Y19_N22
\U_PASS_DISP|Mux16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux16~0_combout\ = (\U_SHIFT|reg_data\(9) & (!\U_SHIFT|reg_data\(11) & (\U_SHIFT|reg_data\(8)))) # (!\U_SHIFT|reg_data\(9) & ((\U_SHIFT|reg_data\(10) & (!\U_SHIFT|reg_data\(11))) # (!\U_SHIFT|reg_data\(10) & ((\U_SHIFT|reg_data\(8))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010001011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(11),
	datab => \U_SHIFT|reg_data\(8),
	datac => \U_SHIFT|reg_data\(10),
	datad => \U_SHIFT|reg_data\(9),
	combout => \U_PASS_DISP|Mux16~0_combout\);

-- Location: LCCOMB_X24_Y21_N26
\U_CONFIG_DISP|Mux16~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux16~0_combout\ = (\U_FSM_CONFIG|display_data\(9) & (\U_FSM_CONFIG|display_data\(8) & ((!\U_FSM_CONFIG|display_data\(11))))) # (!\U_FSM_CONFIG|display_data\(9) & ((\U_FSM_CONFIG|display_data\(10) & ((!\U_FSM_CONFIG|display_data\(11)))) # 
-- (!\U_FSM_CONFIG|display_data\(10) & (\U_FSM_CONFIG|display_data\(8)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(8),
	datab => \U_FSM_CONFIG|display_data\(10),
	datac => \U_FSM_CONFIG|display_data\(11),
	datad => \U_FSM_CONFIG|display_data\(9),
	combout => \U_CONFIG_DISP|Mux16~0_combout\);

-- Location: LCCOMB_X24_Y19_N8
\HEX2~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~15_combout\ = (\process_0~1_combout\ & (((\U_CONFIG_DISP|Mux16~0_combout\)))) # (!\process_0~1_combout\ & (\U_PASS_DISP|Mux16~0_combout\ & (\process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux16~0_combout\,
	datab => \process_0~1_combout\,
	datac => \process_0~0_combout\,
	datad => \U_CONFIG_DISP|Mux16~0_combout\,
	combout => \HEX2~15_combout\);

-- Location: LCCOMB_X24_Y21_N28
\U_CONFIG_DISP|Mux15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux15~0_combout\ = (\U_FSM_CONFIG|display_data\(8) & (\U_FSM_CONFIG|display_data\(11) $ (((\U_FSM_CONFIG|display_data\(9)) # (!\U_FSM_CONFIG|display_data\(10)))))) # (!\U_FSM_CONFIG|display_data\(8) & (!\U_FSM_CONFIG|display_data\(10) & 
-- (!\U_FSM_CONFIG|display_data\(11) & \U_FSM_CONFIG|display_data\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101110000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(8),
	datab => \U_FSM_CONFIG|display_data\(10),
	datac => \U_FSM_CONFIG|display_data\(11),
	datad => \U_FSM_CONFIG|display_data\(9),
	combout => \U_CONFIG_DISP|Mux15~0_combout\);

-- Location: LCCOMB_X26_Y19_N24
\U_PASS_DISP|Mux15~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux15~0_combout\ = (\U_SHIFT|reg_data\(9) & (!\U_SHIFT|reg_data\(11) & ((\U_SHIFT|reg_data\(8)) # (!\U_SHIFT|reg_data\(10))))) # (!\U_SHIFT|reg_data\(9) & (\U_SHIFT|reg_data\(8) & (\U_SHIFT|reg_data\(11) $ (!\U_SHIFT|reg_data\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110001100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(9),
	datab => \U_SHIFT|reg_data\(11),
	datac => \U_SHIFT|reg_data\(10),
	datad => \U_SHIFT|reg_data\(8),
	combout => \U_PASS_DISP|Mux15~0_combout\);

-- Location: LCCOMB_X27_Y19_N12
\HEX2~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~16_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux15~0_combout\)))) # (!\process_0~0_combout\ & (!\U_FSM|state.D_OPEN~q\ & (\HEX2~10_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \U_FSM|state.D_OPEN~q\,
	datac => \HEX2~10_combout\,
	datad => \U_PASS_DISP|Mux15~0_combout\,
	combout => \HEX2~16_combout\);

-- Location: LCCOMB_X26_Y21_N4
\HEX2~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~22_combout\ = (\U_FSM|state.CONFIG~q\ & ((\U_FSM_CONFIG|mostrar_editor~q\ & (\U_CONFIG_DISP|Mux15~0_combout\)) # (!\U_FSM_CONFIG|mostrar_editor~q\ & ((\HEX2~16_combout\))))) # (!\U_FSM|state.CONFIG~q\ & (((\HEX2~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM|state.CONFIG~q\,
	datab => \U_FSM_CONFIG|mostrar_editor~q\,
	datac => \U_CONFIG_DISP|Mux15~0_combout\,
	datad => \HEX2~16_combout\,
	combout => \HEX2~22_combout\);

-- Location: LCCOMB_X24_Y19_N10
\U_PASS_DISP|Mux14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux14~0_combout\ = (\U_SHIFT|reg_data\(8) & ((\U_SHIFT|reg_data\(11)) # (\U_SHIFT|reg_data\(10) $ (\U_SHIFT|reg_data\(9))))) # (!\U_SHIFT|reg_data\(8) & ((\U_SHIFT|reg_data\(9)) # (\U_SHIFT|reg_data\(11) $ (\U_SHIFT|reg_data\(10)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(11),
	datab => \U_SHIFT|reg_data\(8),
	datac => \U_SHIFT|reg_data\(10),
	datad => \U_SHIFT|reg_data\(9),
	combout => \U_PASS_DISP|Mux14~0_combout\);

-- Location: LCCOMB_X24_Y21_N22
\U_CONFIG_DISP|Mux14~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux14~0_combout\ = (\U_FSM_CONFIG|display_data\(8) & ((\U_FSM_CONFIG|display_data\(11)) # (\U_FSM_CONFIG|display_data\(10) $ (\U_FSM_CONFIG|display_data\(9))))) # (!\U_FSM_CONFIG|display_data\(8) & ((\U_FSM_CONFIG|display_data\(9)) # 
-- (\U_FSM_CONFIG|display_data\(10) $ (\U_FSM_CONFIG|display_data\(11)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(8),
	datab => \U_FSM_CONFIG|display_data\(10),
	datac => \U_FSM_CONFIG|display_data\(11),
	datad => \U_FSM_CONFIG|display_data\(9),
	combout => \U_CONFIG_DISP|Mux14~0_combout\);

-- Location: LCCOMB_X24_Y19_N28
\HEX2~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX2~17_combout\ = (\process_0~1_combout\ & (((!\U_CONFIG_DISP|Mux14~0_combout\)))) # (!\process_0~1_combout\ & (!\U_PASS_DISP|Mux14~0_combout\ & (\process_0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000011011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux14~0_combout\,
	datab => \process_0~1_combout\,
	datac => \process_0~0_combout\,
	datad => \U_CONFIG_DISP|Mux14~0_combout\,
	combout => \HEX2~17_combout\);

-- Location: LCCOMB_X31_Y20_N24
\U_PASS_DISP|Mux27~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux27~0_combout\ = (\U_SHIFT|reg_data\(14) & (!\U_SHIFT|reg_data\(13) & (\U_SHIFT|reg_data\(12) $ (!\U_SHIFT|reg_data\(15))))) # (!\U_SHIFT|reg_data\(14) & (\U_SHIFT|reg_data\(12) & (\U_SHIFT|reg_data\(15) $ (!\U_SHIFT|reg_data\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000010000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_SHIFT|reg_data\(15),
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_PASS_DISP|Mux27~0_combout\);

-- Location: LCCOMB_X27_Y19_N14
\HEX3~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~12_combout\ = (\process_0~0_combout\ & (\U_PASS_DISP|Mux27~0_combout\)) # (!\process_0~0_combout\ & (((!\U_FSM|state.D_OPEN~q\) # (!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110111011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \U_PASS_DISP|Mux27~0_combout\,
	datac => \HEX2~10_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX3~12_combout\);

-- Location: LCCOMB_X26_Y21_N24
\U_FSM_CONFIG|Selector2~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector2~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & ((\U_FSM_CONFIG|clave_temp\(13)))) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & (\U_FSM_CONFIG|estado.ID_MODI~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datac => \U_FSM_CONFIG|estado.ID_MODI~q\,
	datad => \U_FSM_CONFIG|clave_temp\(13),
	combout => \U_FSM_CONFIG|Selector2~0_combout\);

-- Location: FF_X26_Y21_N25
\U_FSM_CONFIG|display_data[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector2~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(13));

-- Location: LCCOMB_X26_Y21_N28
\U_FSM_CONFIG|display_data[15]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[15]~feeder_combout\ = \U_FSM_CONFIG|Selector12~1_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_FSM_CONFIG|Selector12~1_combout\,
	combout => \U_FSM_CONFIG|display_data[15]~feeder_combout\);

-- Location: FF_X26_Y21_N29
\U_FSM_CONFIG|display_data[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|display_data[15]~feeder_combout\,
	asdata => \U_FSM_CONFIG|clave_temp\(15),
	clrn => \ALT_INV_Reset~input_o\,
	sload => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(15));

-- Location: LCCOMB_X24_Y21_N20
\U_FSM_CONFIG|display_data[12]~feeder\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|display_data[12]~feeder_combout\ = \U_FSM_CONFIG|Selector15~3_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|Selector15~3_combout\,
	combout => \U_FSM_CONFIG|display_data[12]~feeder_combout\);

-- Location: FF_X24_Y21_N21
\U_FSM_CONFIG|display_data[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|display_data[12]~feeder_combout\,
	asdata => \U_FSM_CONFIG|clave_temp\(12),
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_FSM_CONFIG|estado.EDIT_HORARIO~q\,
	sload => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	ena => \U_FSM_CONFIG|display_data[3]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(12));

-- Location: LCCOMB_X29_Y21_N28
\U_FSM_CONFIG|Selector1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_FSM_CONFIG|Selector1~0_combout\ = (\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & ((\U_FSM_CONFIG|clave_temp\(14)) # ((!\U_FSM_CONFIG|display_data~1_combout\ & \U_FSM_CONFIG|display_data\(14))))) # (!\U_FSM_CONFIG|estado.EDIT_CLAVE~q\ & 
-- (!\U_FSM_CONFIG|display_data~1_combout\ & (\U_FSM_CONFIG|display_data\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|estado.EDIT_CLAVE~q\,
	datab => \U_FSM_CONFIG|display_data~1_combout\,
	datac => \U_FSM_CONFIG|display_data\(14),
	datad => \U_FSM_CONFIG|clave_temp\(14),
	combout => \U_FSM_CONFIG|Selector1~0_combout\);

-- Location: FF_X29_Y21_N29
\U_FSM_CONFIG|display_data[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_FSM_CONFIG|Selector1~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	ena => \U_FSM|state.CONFIG~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_FSM_CONFIG|display_data\(14));

-- Location: LCCOMB_X29_Y21_N10
\U_CONFIG_DISP|Mux27~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux27~0_combout\ = (\U_FSM_CONFIG|display_data\(15) & (\U_FSM_CONFIG|display_data\(12) & (\U_FSM_CONFIG|display_data\(13) $ (\U_FSM_CONFIG|display_data\(14))))) # (!\U_FSM_CONFIG|display_data\(15) & (!\U_FSM_CONFIG|display_data\(13) & 
-- (\U_FSM_CONFIG|display_data\(12) $ (\U_FSM_CONFIG|display_data\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(13),
	datab => \U_FSM_CONFIG|display_data\(15),
	datac => \U_FSM_CONFIG|display_data\(12),
	datad => \U_FSM_CONFIG|display_data\(14),
	combout => \U_CONFIG_DISP|Mux27~0_combout\);

-- Location: LCCOMB_X28_Y22_N0
\HEX3~19\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~19_combout\ = (\U_FSM|state.CONFIG~q\ & ((\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_CONFIG_DISP|Mux27~0_combout\))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX3~12_combout\)))) # (!\U_FSM|state.CONFIG~q\ & (\HEX3~12_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX3~12_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|mostrar_editor~q\,
	datad => \U_CONFIG_DISP|Mux27~0_combout\,
	combout => \HEX3~19_combout\);

-- Location: LCCOMB_X31_Y20_N10
\U_PASS_DISP|Mux26~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux26~0_combout\ = (\U_SHIFT|reg_data\(15) & ((\U_SHIFT|reg_data\(12) & ((\U_SHIFT|reg_data\(13)))) # (!\U_SHIFT|reg_data\(12) & (\U_SHIFT|reg_data\(14))))) # (!\U_SHIFT|reg_data\(15) & (\U_SHIFT|reg_data\(14) & (\U_SHIFT|reg_data\(12) $ 
-- (\U_SHIFT|reg_data\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_SHIFT|reg_data\(15),
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_PASS_DISP|Mux26~0_combout\);

-- Location: LCCOMB_X27_Y19_N24
\HEX3~13\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~13_combout\ = (\process_0~0_combout\ & (\U_PASS_DISP|Mux26~0_combout\)) # (!\process_0~0_combout\ & (((!\U_FSM|state.D_OPEN~q\) # (!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux26~0_combout\,
	datab => \HEX2~10_combout\,
	datac => \process_0~0_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX3~13_combout\);

-- Location: LCCOMB_X29_Y21_N12
\U_CONFIG_DISP|Mux26~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux26~0_combout\ = (\U_FSM_CONFIG|display_data\(13) & ((\U_FSM_CONFIG|display_data\(12) & (\U_FSM_CONFIG|display_data\(15))) # (!\U_FSM_CONFIG|display_data\(12) & ((\U_FSM_CONFIG|display_data\(14)))))) # (!\U_FSM_CONFIG|display_data\(13) & 
-- (\U_FSM_CONFIG|display_data\(14) & (\U_FSM_CONFIG|display_data\(15) $ (\U_FSM_CONFIG|display_data\(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(13),
	datab => \U_FSM_CONFIG|display_data\(15),
	datac => \U_FSM_CONFIG|display_data\(12),
	datad => \U_FSM_CONFIG|display_data\(14),
	combout => \U_CONFIG_DISP|Mux26~0_combout\);

-- Location: LCCOMB_X29_Y21_N24
\HEX3~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~20_combout\ = (\U_FSM|state.CONFIG~q\ & ((\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_CONFIG_DISP|Mux26~0_combout\))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX3~13_combout\)))) # (!\U_FSM|state.CONFIG~q\ & (\HEX3~13_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX3~13_combout\,
	datab => \U_FSM|state.CONFIG~q\,
	datac => \U_FSM_CONFIG|mostrar_editor~q\,
	datad => \U_CONFIG_DISP|Mux26~0_combout\,
	combout => \HEX3~20_combout\);

-- Location: LCCOMB_X31_Y20_N16
\U_PASS_DISP|Mux25~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux25~0_combout\ = (\U_SHIFT|reg_data\(14) & (\U_SHIFT|reg_data\(15) & ((\U_SHIFT|reg_data\(13)) # (!\U_SHIFT|reg_data\(12))))) # (!\U_SHIFT|reg_data\(14) & (!\U_SHIFT|reg_data\(12) & (!\U_SHIFT|reg_data\(15) & \U_SHIFT|reg_data\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_SHIFT|reg_data\(15),
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_PASS_DISP|Mux25~0_combout\);

-- Location: LCCOMB_X27_Y19_N18
\HEX3~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~14_combout\ = (\process_0~0_combout\ & (\U_PASS_DISP|Mux25~0_combout\)) # (!\process_0~0_combout\ & (((!\U_FSM|state.D_OPEN~q\) # (!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_PASS_DISP|Mux25~0_combout\,
	datab => \HEX2~10_combout\,
	datac => \process_0~0_combout\,
	datad => \U_FSM|state.D_OPEN~q\,
	combout => \HEX3~14_combout\);

-- Location: LCCOMB_X29_Y21_N18
\U_CONFIG_DISP|Mux25~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux25~0_combout\ = (\U_FSM_CONFIG|display_data\(15) & (\U_FSM_CONFIG|display_data\(14) & ((\U_FSM_CONFIG|display_data\(13)) # (!\U_FSM_CONFIG|display_data\(12))))) # (!\U_FSM_CONFIG|display_data\(15) & (\U_FSM_CONFIG|display_data\(13) & 
-- (!\U_FSM_CONFIG|display_data\(12) & !\U_FSM_CONFIG|display_data\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(13),
	datab => \U_FSM_CONFIG|display_data\(15),
	datac => \U_FSM_CONFIG|display_data\(12),
	datad => \U_FSM_CONFIG|display_data\(14),
	combout => \U_CONFIG_DISP|Mux25~0_combout\);

-- Location: LCCOMB_X29_Y21_N2
\HEX3~21\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~21_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & ((\U_CONFIG_DISP|Mux25~0_combout\))) # (!\U_FSM|state.CONFIG~q\ & (\HEX3~14_combout\)))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (\HEX3~14_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX3~14_combout\,
	datab => \U_FSM_CONFIG|mostrar_editor~q\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_CONFIG_DISP|Mux25~0_combout\,
	combout => \HEX3~21_combout\);

-- Location: LCCOMB_X29_Y21_N0
\U_CONFIG_DISP|Mux24~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux24~0_combout\ = (\U_FSM_CONFIG|display_data\(13) & ((\U_FSM_CONFIG|display_data\(12) & ((\U_FSM_CONFIG|display_data\(14)))) # (!\U_FSM_CONFIG|display_data\(12) & (\U_FSM_CONFIG|display_data\(15) & !\U_FSM_CONFIG|display_data\(14))))) # 
-- (!\U_FSM_CONFIG|display_data\(13) & (!\U_FSM_CONFIG|display_data\(15) & (\U_FSM_CONFIG|display_data\(12) $ (\U_FSM_CONFIG|display_data\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000100011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(13),
	datab => \U_FSM_CONFIG|display_data\(15),
	datac => \U_FSM_CONFIG|display_data\(12),
	datad => \U_FSM_CONFIG|display_data\(14),
	combout => \U_CONFIG_DISP|Mux24~0_combout\);

-- Location: LCCOMB_X31_Y20_N14
\U_PASS_DISP|Mux24~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux24~0_combout\ = (\U_SHIFT|reg_data\(13) & ((\U_SHIFT|reg_data\(14) & (\U_SHIFT|reg_data\(12))) # (!\U_SHIFT|reg_data\(14) & (!\U_SHIFT|reg_data\(12) & \U_SHIFT|reg_data\(15))))) # (!\U_SHIFT|reg_data\(13) & (!\U_SHIFT|reg_data\(15) & 
-- (\U_SHIFT|reg_data\(14) $ (\U_SHIFT|reg_data\(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100000000110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_SHIFT|reg_data\(15),
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_PASS_DISP|Mux24~0_combout\);

-- Location: LCCOMB_X27_Y19_N20
\HEX3~15\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~15_combout\ = (\process_0~0_combout\ & (((\U_PASS_DISP|Mux24~0_combout\)))) # (!\process_0~0_combout\ & (((!\HEX2~10_combout\)) # (!\U_FSM|state.D_OPEN~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111100010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \U_FSM|state.D_OPEN~q\,
	datac => \HEX2~10_combout\,
	datad => \U_PASS_DISP|Mux24~0_combout\,
	combout => \HEX3~15_combout\);

-- Location: LCCOMB_X28_Y22_N14
\HEX3~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~22_combout\ = (\U_FSM_CONFIG|mostrar_editor~q\ & ((\U_FSM|state.CONFIG~q\ & (\U_CONFIG_DISP|Mux24~0_combout\)) # (!\U_FSM|state.CONFIG~q\ & ((\HEX3~15_combout\))))) # (!\U_FSM_CONFIG|mostrar_editor~q\ & (((\HEX3~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|mostrar_editor~q\,
	datab => \U_CONFIG_DISP|Mux24~0_combout\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \HEX3~15_combout\,
	combout => \HEX3~22_combout\);

-- Location: LCCOMB_X31_Y20_N0
\U_PASS_DISP|Mux23~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux23~0_combout\ = (\U_SHIFT|reg_data\(13) & (((\U_SHIFT|reg_data\(12) & !\U_SHIFT|reg_data\(15))))) # (!\U_SHIFT|reg_data\(13) & ((\U_SHIFT|reg_data\(14) & ((!\U_SHIFT|reg_data\(15)))) # (!\U_SHIFT|reg_data\(14) & (\U_SHIFT|reg_data\(12)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110001001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_SHIFT|reg_data\(15),
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_PASS_DISP|Mux23~0_combout\);

-- Location: LCCOMB_X29_Y21_N22
\HEX3~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~16_combout\ = (!\process_0~1_combout\ & ((\process_0~0_combout\ & ((\U_PASS_DISP|Mux23~0_combout\))) # (!\process_0~0_combout\ & (!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \process_0~1_combout\,
	datac => \HEX2~10_combout\,
	datad => \U_PASS_DISP|Mux23~0_combout\,
	combout => \HEX3~16_combout\);

-- Location: LCCOMB_X29_Y21_N20
\U_CONFIG_DISP|Mux23~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux23~0_combout\ = (\U_FSM_CONFIG|display_data\(13) & (!\U_FSM_CONFIG|display_data\(15) & (\U_FSM_CONFIG|display_data\(12)))) # (!\U_FSM_CONFIG|display_data\(13) & ((\U_FSM_CONFIG|display_data\(14) & (!\U_FSM_CONFIG|display_data\(15))) # 
-- (!\U_FSM_CONFIG|display_data\(14) & ((\U_FSM_CONFIG|display_data\(12))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000101110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(13),
	datab => \U_FSM_CONFIG|display_data\(15),
	datac => \U_FSM_CONFIG|display_data\(12),
	datad => \U_FSM_CONFIG|display_data\(14),
	combout => \U_CONFIG_DISP|Mux23~0_combout\);

-- Location: LCCOMB_X29_Y21_N4
\HEX3~23\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~23_combout\ = (\HEX3~16_combout\) # ((\U_FSM_CONFIG|mostrar_editor~q\ & (\U_FSM|state.CONFIG~q\ & \U_CONFIG_DISP|Mux23~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX3~16_combout\,
	datab => \U_FSM_CONFIG|mostrar_editor~q\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_CONFIG_DISP|Mux23~0_combout\,
	combout => \HEX3~23_combout\);

-- Location: LCCOMB_X31_Y20_N26
\U_PASS_DISP|Mux22~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux22~0_combout\ = (\U_SHIFT|reg_data\(14) & (\U_SHIFT|reg_data\(12) & (\U_SHIFT|reg_data\(15) $ (\U_SHIFT|reg_data\(13))))) # (!\U_SHIFT|reg_data\(14) & (!\U_SHIFT|reg_data\(15) & ((\U_SHIFT|reg_data\(12)) # (\U_SHIFT|reg_data\(13)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110110000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_SHIFT|reg_data\(15),
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_PASS_DISP|Mux22~0_combout\);

-- Location: LCCOMB_X29_Y21_N6
\HEX3~17\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~17_combout\ = (!\process_0~1_combout\ & ((\process_0~0_combout\ & ((\U_PASS_DISP|Mux22~0_combout\))) # (!\process_0~0_combout\ & (!\HEX2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \process_0~0_combout\,
	datab => \process_0~1_combout\,
	datac => \HEX2~10_combout\,
	datad => \U_PASS_DISP|Mux22~0_combout\,
	combout => \HEX3~17_combout\);

-- Location: LCCOMB_X29_Y21_N16
\U_CONFIG_DISP|Mux22~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux22~0_combout\ = (\U_FSM_CONFIG|display_data\(13) & (!\U_FSM_CONFIG|display_data\(15) & ((\U_FSM_CONFIG|display_data\(12)) # (!\U_FSM_CONFIG|display_data\(14))))) # (!\U_FSM_CONFIG|display_data\(13) & (\U_FSM_CONFIG|display_data\(12) & 
-- (\U_FSM_CONFIG|display_data\(15) $ (!\U_FSM_CONFIG|display_data\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110000000110010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(13),
	datab => \U_FSM_CONFIG|display_data\(15),
	datac => \U_FSM_CONFIG|display_data\(12),
	datad => \U_FSM_CONFIG|display_data\(14),
	combout => \U_CONFIG_DISP|Mux22~0_combout\);

-- Location: LCCOMB_X29_Y21_N30
\HEX3~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~24_combout\ = (\HEX3~17_combout\) # ((\U_FSM_CONFIG|mostrar_editor~q\ & (\U_FSM|state.CONFIG~q\ & \U_CONFIG_DISP|Mux22~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \HEX3~17_combout\,
	datab => \U_FSM_CONFIG|mostrar_editor~q\,
	datac => \U_FSM|state.CONFIG~q\,
	datad => \U_CONFIG_DISP|Mux22~0_combout\,
	combout => \HEX3~24_combout\);

-- Location: LCCOMB_X29_Y21_N26
\U_CONFIG_DISP|Mux21~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_CONFIG_DISP|Mux21~0_combout\ = (\U_FSM_CONFIG|display_data\(12) & ((\U_FSM_CONFIG|display_data\(15)) # (\U_FSM_CONFIG|display_data\(13) $ (\U_FSM_CONFIG|display_data\(14))))) # (!\U_FSM_CONFIG|display_data\(12) & ((\U_FSM_CONFIG|display_data\(13)) # 
-- (\U_FSM_CONFIG|display_data\(15) $ (\U_FSM_CONFIG|display_data\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_FSM_CONFIG|display_data\(13),
	datab => \U_FSM_CONFIG|display_data\(15),
	datac => \U_FSM_CONFIG|display_data\(12),
	datad => \U_FSM_CONFIG|display_data\(14),
	combout => \U_CONFIG_DISP|Mux21~0_combout\);

-- Location: LCCOMB_X31_Y20_N28
\U_PASS_DISP|Mux21~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_PASS_DISP|Mux21~0_combout\ = (\U_SHIFT|reg_data\(12) & ((\U_SHIFT|reg_data\(15)) # (\U_SHIFT|reg_data\(14) $ (\U_SHIFT|reg_data\(13))))) # (!\U_SHIFT|reg_data\(12) & ((\U_SHIFT|reg_data\(13)) # (\U_SHIFT|reg_data\(14) $ (\U_SHIFT|reg_data\(15)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SHIFT|reg_data\(14),
	datab => \U_SHIFT|reg_data\(12),
	datac => \U_SHIFT|reg_data\(15),
	datad => \U_SHIFT|reg_data\(13),
	combout => \U_PASS_DISP|Mux21~0_combout\);

-- Location: LCCOMB_X29_Y21_N8
\HEX3~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \HEX3~18_combout\ = (\process_0~1_combout\ & (!\U_CONFIG_DISP|Mux21~0_combout\)) # (!\process_0~1_combout\ & (((!\U_PASS_DISP|Mux21~0_combout\) # (!\process_0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100011101110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_CONFIG_DISP|Mux21~0_combout\,
	datab => \process_0~1_combout\,
	datac => \process_0~0_combout\,
	datad => \U_PASS_DISP|Mux21~0_combout\,
	combout => \HEX3~18_combout\);

-- Location: LCCOMB_X27_Y23_N0
\U_BUZZER|Add0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~0_combout\ = \U_BUZZER|CONTADOR_NOTA\(0) $ (VCC)
-- \U_BUZZER|Add0~1\ = CARRY(\U_BUZZER|CONTADOR_NOTA\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(0),
	datad => VCC,
	combout => \U_BUZZER|Add0~0_combout\,
	cout => \U_BUZZER|Add0~1\);

-- Location: LCCOMB_X26_Y23_N16
\U_BUZZER|CONTADOR_NOTA~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|CONTADOR_NOTA~6_combout\ = (\U_BUZZER|Add0~0_combout\ & !\U_BUZZER|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUZZER|Add0~0_combout\,
	datad => \U_BUZZER|Equal0~4_combout\,
	combout => \U_BUZZER|CONTADOR_NOTA~6_combout\);

-- Location: FF_X27_Y23_N11
\U_BUZZER|CONTADOR_NOTA[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_BUZZER|CONTADOR_NOTA~6_combout\,
	clrn => \U_FSM|state.ALM~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(0));

-- Location: LCCOMB_X27_Y23_N2
\U_BUZZER|Add0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~2_combout\ = (\U_BUZZER|CONTADOR_NOTA\(1) & (!\U_BUZZER|Add0~1\)) # (!\U_BUZZER|CONTADOR_NOTA\(1) & ((\U_BUZZER|Add0~1\) # (GND)))
-- \U_BUZZER|Add0~3\ = CARRY((!\U_BUZZER|Add0~1\) # (!\U_BUZZER|CONTADOR_NOTA\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|CONTADOR_NOTA\(1),
	datad => VCC,
	cin => \U_BUZZER|Add0~1\,
	combout => \U_BUZZER|Add0~2_combout\,
	cout => \U_BUZZER|Add0~3\);

-- Location: FF_X27_Y23_N3
\U_BUZZER|CONTADOR_NOTA[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~2_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(1));

-- Location: LCCOMB_X27_Y23_N4
\U_BUZZER|Add0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~4_combout\ = (\U_BUZZER|CONTADOR_NOTA\(2) & (\U_BUZZER|Add0~3\ $ (GND))) # (!\U_BUZZER|CONTADOR_NOTA\(2) & (!\U_BUZZER|Add0~3\ & VCC))
-- \U_BUZZER|Add0~5\ = CARRY((\U_BUZZER|CONTADOR_NOTA\(2) & !\U_BUZZER|Add0~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|CONTADOR_NOTA\(2),
	datad => VCC,
	cin => \U_BUZZER|Add0~3\,
	combout => \U_BUZZER|Add0~4_combout\,
	cout => \U_BUZZER|Add0~5\);

-- Location: LCCOMB_X26_Y23_N6
\U_BUZZER|CONTADOR_NOTA~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|CONTADOR_NOTA~5_combout\ = (!\U_BUZZER|Equal0~4_combout\ & \U_BUZZER|Add0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|Equal0~4_combout\,
	datad => \U_BUZZER|Add0~4_combout\,
	combout => \U_BUZZER|CONTADOR_NOTA~5_combout\);

-- Location: FF_X27_Y23_N1
\U_BUZZER|CONTADOR_NOTA[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_BUZZER|CONTADOR_NOTA~5_combout\,
	clrn => \U_FSM|state.ALM~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(2));

-- Location: LCCOMB_X27_Y23_N6
\U_BUZZER|Add0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~6_combout\ = (\U_BUZZER|CONTADOR_NOTA\(3) & (!\U_BUZZER|Add0~5\)) # (!\U_BUZZER|CONTADOR_NOTA\(3) & ((\U_BUZZER|Add0~5\) # (GND)))
-- \U_BUZZER|Add0~7\ = CARRY((!\U_BUZZER|Add0~5\) # (!\U_BUZZER|CONTADOR_NOTA\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(3),
	datad => VCC,
	cin => \U_BUZZER|Add0~5\,
	combout => \U_BUZZER|Add0~6_combout\,
	cout => \U_BUZZER|Add0~7\);

-- Location: FF_X27_Y23_N7
\U_BUZZER|CONTADOR_NOTA[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~6_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(3));

-- Location: LCCOMB_X27_Y23_N8
\U_BUZZER|Add0~8\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~8_combout\ = (\U_BUZZER|CONTADOR_NOTA\(4) & (\U_BUZZER|Add0~7\ $ (GND))) # (!\U_BUZZER|CONTADOR_NOTA\(4) & (!\U_BUZZER|Add0~7\ & VCC))
-- \U_BUZZER|Add0~9\ = CARRY((\U_BUZZER|CONTADOR_NOTA\(4) & !\U_BUZZER|Add0~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(4),
	datad => VCC,
	cin => \U_BUZZER|Add0~7\,
	combout => \U_BUZZER|Add0~8_combout\,
	cout => \U_BUZZER|Add0~9\);

-- Location: LCCOMB_X26_Y23_N12
\U_BUZZER|CONTADOR_NOTA~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|CONTADOR_NOTA~4_combout\ = (\U_BUZZER|Add0~8_combout\ & !\U_BUZZER|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUZZER|Add0~8_combout\,
	datad => \U_BUZZER|Equal0~4_combout\,
	combout => \U_BUZZER|CONTADOR_NOTA~4_combout\);

-- Location: FF_X26_Y23_N13
\U_BUZZER|CONTADOR_NOTA[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|CONTADOR_NOTA~4_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(4));

-- Location: LCCOMB_X27_Y23_N10
\U_BUZZER|Add0~10\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~10_combout\ = (\U_BUZZER|CONTADOR_NOTA\(5) & (!\U_BUZZER|Add0~9\)) # (!\U_BUZZER|CONTADOR_NOTA\(5) & ((\U_BUZZER|Add0~9\) # (GND)))
-- \U_BUZZER|Add0~11\ = CARRY((!\U_BUZZER|Add0~9\) # (!\U_BUZZER|CONTADOR_NOTA\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(5),
	datad => VCC,
	cin => \U_BUZZER|Add0~9\,
	combout => \U_BUZZER|Add0~10_combout\,
	cout => \U_BUZZER|Add0~11\);

-- Location: LCCOMB_X26_Y23_N14
\U_BUZZER|CONTADOR_NOTA~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|CONTADOR_NOTA~3_combout\ = (\U_BUZZER|Add0~10_combout\ & !\U_BUZZER|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUZZER|Add0~10_combout\,
	datad => \U_BUZZER|Equal0~4_combout\,
	combout => \U_BUZZER|CONTADOR_NOTA~3_combout\);

-- Location: FF_X26_Y23_N15
\U_BUZZER|CONTADOR_NOTA[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|CONTADOR_NOTA~3_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(5));

-- Location: LCCOMB_X27_Y23_N12
\U_BUZZER|Add0~12\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~12_combout\ = (\U_BUZZER|CONTADOR_NOTA\(6) & (\U_BUZZER|Add0~11\ $ (GND))) # (!\U_BUZZER|CONTADOR_NOTA\(6) & (!\U_BUZZER|Add0~11\ & VCC))
-- \U_BUZZER|Add0~13\ = CARRY((\U_BUZZER|CONTADOR_NOTA\(6) & !\U_BUZZER|Add0~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(6),
	datad => VCC,
	cin => \U_BUZZER|Add0~11\,
	combout => \U_BUZZER|Add0~12_combout\,
	cout => \U_BUZZER|Add0~13\);

-- Location: FF_X27_Y23_N13
\U_BUZZER|CONTADOR_NOTA[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~12_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(6));

-- Location: LCCOMB_X27_Y23_N14
\U_BUZZER|Add0~14\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~14_combout\ = (\U_BUZZER|CONTADOR_NOTA\(7) & (!\U_BUZZER|Add0~13\)) # (!\U_BUZZER|CONTADOR_NOTA\(7) & ((\U_BUZZER|Add0~13\) # (GND)))
-- \U_BUZZER|Add0~15\ = CARRY((!\U_BUZZER|Add0~13\) # (!\U_BUZZER|CONTADOR_NOTA\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|CONTADOR_NOTA\(7),
	datad => VCC,
	cin => \U_BUZZER|Add0~13\,
	combout => \U_BUZZER|Add0~14_combout\,
	cout => \U_BUZZER|Add0~15\);

-- Location: FF_X27_Y23_N15
\U_BUZZER|CONTADOR_NOTA[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~14_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(7));

-- Location: LCCOMB_X26_Y23_N22
\U_BUZZER|Equal0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Equal0~2_combout\ = (!\U_BUZZER|CONTADOR_NOTA\(6) & (\U_BUZZER|CONTADOR_NOTA\(4) & (!\U_BUZZER|CONTADOR_NOTA\(7) & \U_BUZZER|CONTADOR_NOTA\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(6),
	datab => \U_BUZZER|CONTADOR_NOTA\(4),
	datac => \U_BUZZER|CONTADOR_NOTA\(7),
	datad => \U_BUZZER|CONTADOR_NOTA\(5),
	combout => \U_BUZZER|Equal0~2_combout\);

-- Location: LCCOMB_X27_Y23_N16
\U_BUZZER|Add0~16\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~16_combout\ = (\U_BUZZER|CONTADOR_NOTA\(8) & (\U_BUZZER|Add0~15\ $ (GND))) # (!\U_BUZZER|CONTADOR_NOTA\(8) & (!\U_BUZZER|Add0~15\ & VCC))
-- \U_BUZZER|Add0~17\ = CARRY((\U_BUZZER|CONTADOR_NOTA\(8) & !\U_BUZZER|Add0~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|CONTADOR_NOTA\(8),
	datad => VCC,
	cin => \U_BUZZER|Add0~15\,
	combout => \U_BUZZER|Add0~16_combout\,
	cout => \U_BUZZER|Add0~17\);

-- Location: FF_X27_Y23_N17
\U_BUZZER|CONTADOR_NOTA[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~16_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(8));

-- Location: LCCOMB_X27_Y23_N18
\U_BUZZER|Add0~18\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~18_combout\ = (\U_BUZZER|CONTADOR_NOTA\(9) & (!\U_BUZZER|Add0~17\)) # (!\U_BUZZER|CONTADOR_NOTA\(9) & ((\U_BUZZER|Add0~17\) # (GND)))
-- \U_BUZZER|Add0~19\ = CARRY((!\U_BUZZER|Add0~17\) # (!\U_BUZZER|CONTADOR_NOTA\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|CONTADOR_NOTA\(9),
	datad => VCC,
	cin => \U_BUZZER|Add0~17\,
	combout => \U_BUZZER|Add0~18_combout\,
	cout => \U_BUZZER|Add0~19\);

-- Location: FF_X27_Y23_N19
\U_BUZZER|CONTADOR_NOTA[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~18_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(9));

-- Location: LCCOMB_X27_Y23_N20
\U_BUZZER|Add0~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~20_combout\ = (\U_BUZZER|CONTADOR_NOTA\(10) & (\U_BUZZER|Add0~19\ $ (GND))) # (!\U_BUZZER|CONTADOR_NOTA\(10) & (!\U_BUZZER|Add0~19\ & VCC))
-- \U_BUZZER|Add0~21\ = CARRY((\U_BUZZER|CONTADOR_NOTA\(10) & !\U_BUZZER|Add0~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|CONTADOR_NOTA\(10),
	datad => VCC,
	cin => \U_BUZZER|Add0~19\,
	combout => \U_BUZZER|Add0~20_combout\,
	cout => \U_BUZZER|Add0~21\);

-- Location: LCCOMB_X26_Y23_N30
\U_BUZZER|CONTADOR_NOTA~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|CONTADOR_NOTA~2_combout\ = (\U_BUZZER|Add0~20_combout\ & !\U_BUZZER|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUZZER|Add0~20_combout\,
	datad => \U_BUZZER|Equal0~4_combout\,
	combout => \U_BUZZER|CONTADOR_NOTA~2_combout\);

-- Location: FF_X26_Y23_N31
\U_BUZZER|CONTADOR_NOTA[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|CONTADOR_NOTA~2_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(10));

-- Location: LCCOMB_X27_Y23_N22
\U_BUZZER|Add0~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~22_combout\ = (\U_BUZZER|CONTADOR_NOTA\(11) & (!\U_BUZZER|Add0~21\)) # (!\U_BUZZER|CONTADOR_NOTA\(11) & ((\U_BUZZER|Add0~21\) # (GND)))
-- \U_BUZZER|Add0~23\ = CARRY((!\U_BUZZER|Add0~21\) # (!\U_BUZZER|CONTADOR_NOTA\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(11),
	datad => VCC,
	cin => \U_BUZZER|Add0~21\,
	combout => \U_BUZZER|Add0~22_combout\,
	cout => \U_BUZZER|Add0~23\);

-- Location: FF_X27_Y23_N23
\U_BUZZER|CONTADOR_NOTA[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~22_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(11));

-- Location: LCCOMB_X26_Y23_N28
\U_BUZZER|Equal0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Equal0~1_combout\ = (!\U_BUZZER|CONTADOR_NOTA\(8) & (!\U_BUZZER|CONTADOR_NOTA\(9) & (\U_BUZZER|CONTADOR_NOTA\(10) & !\U_BUZZER|CONTADOR_NOTA\(11))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(8),
	datab => \U_BUZZER|CONTADOR_NOTA\(9),
	datac => \U_BUZZER|CONTADOR_NOTA\(10),
	datad => \U_BUZZER|CONTADOR_NOTA\(11),
	combout => \U_BUZZER|Equal0~1_combout\);

-- Location: LCCOMB_X26_Y23_N4
\U_BUZZER|Equal0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Equal0~3_combout\ = (!\U_BUZZER|CONTADOR_NOTA\(1) & (\U_BUZZER|CONTADOR_NOTA\(2) & (!\U_BUZZER|CONTADOR_NOTA\(0) & !\U_BUZZER|CONTADOR_NOTA\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(1),
	datab => \U_BUZZER|CONTADOR_NOTA\(2),
	datac => \U_BUZZER|CONTADOR_NOTA\(0),
	datad => \U_BUZZER|CONTADOR_NOTA\(3),
	combout => \U_BUZZER|Equal0~3_combout\);

-- Location: LCCOMB_X27_Y23_N24
\U_BUZZER|Add0~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~24_combout\ = (\U_BUZZER|CONTADOR_NOTA\(12) & (\U_BUZZER|Add0~23\ $ (GND))) # (!\U_BUZZER|CONTADOR_NOTA\(12) & (!\U_BUZZER|Add0~23\ & VCC))
-- \U_BUZZER|Add0~25\ = CARRY((\U_BUZZER|CONTADOR_NOTA\(12) & !\U_BUZZER|Add0~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(12),
	datad => VCC,
	cin => \U_BUZZER|Add0~23\,
	combout => \U_BUZZER|Add0~24_combout\,
	cout => \U_BUZZER|Add0~25\);

-- Location: LCCOMB_X26_Y23_N26
\U_BUZZER|CONTADOR_NOTA~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|CONTADOR_NOTA~1_combout\ = (!\U_BUZZER|Equal0~4_combout\ & \U_BUZZER|Add0~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|Equal0~4_combout\,
	datad => \U_BUZZER|Add0~24_combout\,
	combout => \U_BUZZER|CONTADOR_NOTA~1_combout\);

-- Location: FF_X26_Y23_N27
\U_BUZZER|CONTADOR_NOTA[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|CONTADOR_NOTA~1_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(12));

-- Location: LCCOMB_X27_Y23_N26
\U_BUZZER|Add0~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~26_combout\ = (\U_BUZZER|CONTADOR_NOTA\(13) & (!\U_BUZZER|Add0~25\)) # (!\U_BUZZER|CONTADOR_NOTA\(13) & ((\U_BUZZER|Add0~25\) # (GND)))
-- \U_BUZZER|Add0~27\ = CARRY((!\U_BUZZER|Add0~25\) # (!\U_BUZZER|CONTADOR_NOTA\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(13),
	datad => VCC,
	cin => \U_BUZZER|Add0~25\,
	combout => \U_BUZZER|Add0~26_combout\,
	cout => \U_BUZZER|Add0~27\);

-- Location: FF_X27_Y23_N27
\U_BUZZER|CONTADOR_NOTA[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~26_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(13));

-- Location: LCCOMB_X27_Y23_N28
\U_BUZZER|Add0~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~28_combout\ = (\U_BUZZER|CONTADOR_NOTA\(14) & (\U_BUZZER|Add0~27\ $ (GND))) # (!\U_BUZZER|CONTADOR_NOTA\(14) & (!\U_BUZZER|Add0~27\ & VCC))
-- \U_BUZZER|Add0~29\ = CARRY((\U_BUZZER|CONTADOR_NOTA\(14) & !\U_BUZZER|Add0~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_BUZZER|CONTADOR_NOTA\(14),
	datad => VCC,
	cin => \U_BUZZER|Add0~27\,
	combout => \U_BUZZER|Add0~28_combout\,
	cout => \U_BUZZER|Add0~29\);

-- Location: FF_X27_Y23_N29
\U_BUZZER|CONTADOR_NOTA[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|Add0~28_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(14));

-- Location: LCCOMB_X27_Y23_N30
\U_BUZZER|Add0~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Add0~30_combout\ = \U_BUZZER|Add0~29\ $ (\U_BUZZER|CONTADOR_NOTA\(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_BUZZER|CONTADOR_NOTA\(15),
	cin => \U_BUZZER|Add0~29\,
	combout => \U_BUZZER|Add0~30_combout\);

-- Location: LCCOMB_X26_Y23_N8
\U_BUZZER|CONTADOR_NOTA~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|CONTADOR_NOTA~0_combout\ = (\U_BUZZER|Add0~30_combout\ & !\U_BUZZER|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUZZER|Add0~30_combout\,
	datad => \U_BUZZER|Equal0~4_combout\,
	combout => \U_BUZZER|CONTADOR_NOTA~0_combout\);

-- Location: FF_X26_Y23_N9
\U_BUZZER|CONTADOR_NOTA[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_BUZZER|CONTADOR_NOTA~0_combout\,
	clrn => \U_FSM|state.ALM~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|CONTADOR_NOTA\(15));

-- Location: LCCOMB_X26_Y23_N20
\U_BUZZER|Equal0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Equal0~0_combout\ = (\U_BUZZER|CONTADOR_NOTA\(12) & (!\U_BUZZER|CONTADOR_NOTA\(14) & (\U_BUZZER|CONTADOR_NOTA\(15) & !\U_BUZZER|CONTADOR_NOTA\(13))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|CONTADOR_NOTA\(12),
	datab => \U_BUZZER|CONTADOR_NOTA\(14),
	datac => \U_BUZZER|CONTADOR_NOTA\(15),
	datad => \U_BUZZER|CONTADOR_NOTA\(13),
	combout => \U_BUZZER|Equal0~0_combout\);

-- Location: LCCOMB_X26_Y23_N18
\U_BUZZER|Equal0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|Equal0~4_combout\ = (\U_BUZZER|Equal0~2_combout\ & (\U_BUZZER|Equal0~1_combout\ & (\U_BUZZER|Equal0~3_combout\ & \U_BUZZER|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUZZER|Equal0~2_combout\,
	datab => \U_BUZZER|Equal0~1_combout\,
	datac => \U_BUZZER|Equal0~3_combout\,
	datad => \U_BUZZER|Equal0~0_combout\,
	combout => \U_BUZZER|Equal0~4_combout\);

-- Location: LCCOMB_X26_Y23_N0
\U_BUZZER|BEEP~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_BUZZER|BEEP~0_combout\ = \U_BUZZER|BEEP~q\ $ (\U_BUZZER|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUZZER|BEEP~q\,
	datad => \U_BUZZER|Equal0~4_combout\,
	combout => \U_BUZZER|BEEP~0_combout\);

-- Location: FF_X27_Y23_N31
\U_BUZZER|BEEP\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_BUZZER|BEEP~0_combout\,
	clrn => \U_FSM|state.ALM~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUZZER|BEEP~q\);

-- Location: LCCOMB_X21_Y20_N12
\U_SERVO|counter[0]~20\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[0]~20_combout\ = \U_SERVO|counter\(0) $ (VCC)
-- \U_SERVO|counter[0]~21\ = CARRY(\U_SERVO|counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(0),
	datad => VCC,
	combout => \U_SERVO|counter[0]~20_combout\,
	cout => \U_SERVO|counter[0]~21\);

-- Location: LCCOMB_X21_Y19_N6
\U_SERVO|counter[13]~46\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[13]~46_combout\ = (\U_SERVO|counter\(13) & (!\U_SERVO|counter[12]~45\)) # (!\U_SERVO|counter\(13) & ((\U_SERVO|counter[12]~45\) # (GND)))
-- \U_SERVO|counter[13]~47\ = CARRY((!\U_SERVO|counter[12]~45\) # (!\U_SERVO|counter\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(13),
	datad => VCC,
	cin => \U_SERVO|counter[12]~45\,
	combout => \U_SERVO|counter[13]~46_combout\,
	cout => \U_SERVO|counter[13]~47\);

-- Location: LCCOMB_X21_Y19_N8
\U_SERVO|counter[14]~48\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[14]~48_combout\ = (\U_SERVO|counter\(14) & (\U_SERVO|counter[13]~47\ $ (GND))) # (!\U_SERVO|counter\(14) & (!\U_SERVO|counter[13]~47\ & VCC))
-- \U_SERVO|counter[14]~49\ = CARRY((\U_SERVO|counter\(14) & !\U_SERVO|counter[13]~47\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(14),
	datad => VCC,
	cin => \U_SERVO|counter[13]~47\,
	combout => \U_SERVO|counter[14]~48_combout\,
	cout => \U_SERVO|counter[14]~49\);

-- Location: FF_X21_Y19_N9
\U_SERVO|counter[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[14]~48_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(14));

-- Location: LCCOMB_X21_Y19_N10
\U_SERVO|counter[15]~50\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[15]~50_combout\ = (\U_SERVO|counter\(15) & (!\U_SERVO|counter[14]~49\)) # (!\U_SERVO|counter\(15) & ((\U_SERVO|counter[14]~49\) # (GND)))
-- \U_SERVO|counter[15]~51\ = CARRY((!\U_SERVO|counter[14]~49\) # (!\U_SERVO|counter\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(15),
	datad => VCC,
	cin => \U_SERVO|counter[14]~49\,
	combout => \U_SERVO|counter[15]~50_combout\,
	cout => \U_SERVO|counter[15]~51\);

-- Location: FF_X21_Y19_N11
\U_SERVO|counter[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[15]~50_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(15));

-- Location: LCCOMB_X21_Y20_N10
\U_SERVO|LessThan0~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan0~2_combout\ = (!\U_SERVO|counter\(6) & (!\U_SERVO|counter\(7) & !\U_SERVO|counter\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(6),
	datac => \U_SERVO|counter\(7),
	datad => \U_SERVO|counter\(8),
	combout => \U_SERVO|LessThan0~2_combout\);

-- Location: LCCOMB_X21_Y20_N4
\U_SERVO|LessThan0~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan0~3_combout\ = (((!\U_SERVO|counter\(4)) # (!\U_SERVO|counter\(5))) # (!\U_SERVO|counter\(1))) # (!\U_SERVO|counter\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(0),
	datab => \U_SERVO|counter\(1),
	datac => \U_SERVO|counter\(5),
	datad => \U_SERVO|counter\(4),
	combout => \U_SERVO|LessThan0~3_combout\);

-- Location: LCCOMB_X21_Y20_N6
\U_SERVO|LessThan0~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan0~4_combout\ = (\U_SERVO|LessThan0~2_combout\ & (((\U_SERVO|LessThan0~3_combout\) # (!\U_SERVO|counter\(2))) # (!\U_SERVO|counter\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010001010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|LessThan0~2_combout\,
	datab => \U_SERVO|counter\(3),
	datac => \U_SERVO|LessThan0~3_combout\,
	datad => \U_SERVO|counter\(2),
	combout => \U_SERVO|LessThan0~4_combout\);

-- Location: LCCOMB_X21_Y19_N24
\U_SERVO|LessThan0~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan0~5_combout\ = (\U_SERVO|LessThan0~0_combout\ & (!\U_SERVO|counter\(10) & ((\U_SERVO|LessThan0~4_combout\) # (!\U_SERVO|counter\(9)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|LessThan0~0_combout\,
	datab => \U_SERVO|counter\(10),
	datac => \U_SERVO|counter\(9),
	datad => \U_SERVO|LessThan0~4_combout\,
	combout => \U_SERVO|LessThan0~5_combout\);

-- Location: LCCOMB_X21_Y19_N12
\U_SERVO|counter[16]~52\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[16]~52_combout\ = (\U_SERVO|counter\(16) & (\U_SERVO|counter[15]~51\ $ (GND))) # (!\U_SERVO|counter\(16) & (!\U_SERVO|counter[15]~51\ & VCC))
-- \U_SERVO|counter[16]~53\ = CARRY((\U_SERVO|counter\(16) & !\U_SERVO|counter[15]~51\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(16),
	datad => VCC,
	cin => \U_SERVO|counter[15]~51\,
	combout => \U_SERVO|counter[16]~52_combout\,
	cout => \U_SERVO|counter[16]~53\);

-- Location: FF_X21_Y19_N13
\U_SERVO|counter[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[16]~52_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(16));

-- Location: LCCOMB_X21_Y19_N14
\U_SERVO|counter[17]~54\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[17]~54_combout\ = (\U_SERVO|counter\(17) & (!\U_SERVO|counter[16]~53\)) # (!\U_SERVO|counter\(17) & ((\U_SERVO|counter[16]~53\) # (GND)))
-- \U_SERVO|counter[17]~55\ = CARRY((!\U_SERVO|counter[16]~53\) # (!\U_SERVO|counter\(17)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(17),
	datad => VCC,
	cin => \U_SERVO|counter[16]~53\,
	combout => \U_SERVO|counter[17]~54_combout\,
	cout => \U_SERVO|counter[17]~55\);

-- Location: FF_X21_Y19_N15
\U_SERVO|counter[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[17]~54_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(17));

-- Location: LCCOMB_X21_Y19_N16
\U_SERVO|counter[18]~56\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[18]~56_combout\ = (\U_SERVO|counter\(18) & (\U_SERVO|counter[17]~55\ $ (GND))) # (!\U_SERVO|counter\(18) & (!\U_SERVO|counter[17]~55\ & VCC))
-- \U_SERVO|counter[18]~57\ = CARRY((\U_SERVO|counter\(18) & !\U_SERVO|counter[17]~55\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(18),
	datad => VCC,
	cin => \U_SERVO|counter[17]~55\,
	combout => \U_SERVO|counter[18]~56_combout\,
	cout => \U_SERVO|counter[18]~57\);

-- Location: FF_X21_Y19_N17
\U_SERVO|counter[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[18]~56_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(18));

-- Location: LCCOMB_X21_Y19_N18
\U_SERVO|counter[19]~58\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[19]~58_combout\ = \U_SERVO|counter[18]~57\ $ (\U_SERVO|counter\(19))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_SERVO|counter\(19),
	cin => \U_SERVO|counter[18]~57\,
	combout => \U_SERVO|counter[19]~58_combout\);

-- Location: FF_X21_Y19_N19
\U_SERVO|counter[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[19]~58_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(19));

-- Location: LCCOMB_X22_Y19_N6
\U_SERVO|LessThan0~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan0~1_combout\ = (((!\U_SERVO|counter\(17)) # (!\U_SERVO|counter\(18))) # (!\U_SERVO|counter\(19))) # (!\U_SERVO|counter\(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(16),
	datab => \U_SERVO|counter\(19),
	datac => \U_SERVO|counter\(18),
	datad => \U_SERVO|counter\(17),
	combout => \U_SERVO|LessThan0~1_combout\);

-- Location: LCCOMB_X21_Y19_N22
\U_SERVO|LessThan0~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan0~6_combout\ = (!\U_SERVO|LessThan0~1_combout\ & ((\U_SERVO|counter\(15)) # ((!\U_SERVO|LessThan0~5_combout\ & \U_SERVO|counter\(14)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(15),
	datab => \U_SERVO|LessThan0~5_combout\,
	datac => \U_SERVO|counter\(14),
	datad => \U_SERVO|LessThan0~1_combout\,
	combout => \U_SERVO|LessThan0~6_combout\);

-- Location: FF_X21_Y20_N13
\U_SERVO|counter[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[0]~20_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(0));

-- Location: LCCOMB_X21_Y20_N14
\U_SERVO|counter[1]~22\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[1]~22_combout\ = (\U_SERVO|counter\(1) & (!\U_SERVO|counter[0]~21\)) # (!\U_SERVO|counter\(1) & ((\U_SERVO|counter[0]~21\) # (GND)))
-- \U_SERVO|counter[1]~23\ = CARRY((!\U_SERVO|counter[0]~21\) # (!\U_SERVO|counter\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(1),
	datad => VCC,
	cin => \U_SERVO|counter[0]~21\,
	combout => \U_SERVO|counter[1]~22_combout\,
	cout => \U_SERVO|counter[1]~23\);

-- Location: FF_X21_Y20_N15
\U_SERVO|counter[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[1]~22_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(1));

-- Location: LCCOMB_X21_Y20_N16
\U_SERVO|counter[2]~24\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[2]~24_combout\ = (\U_SERVO|counter\(2) & (\U_SERVO|counter[1]~23\ $ (GND))) # (!\U_SERVO|counter\(2) & (!\U_SERVO|counter[1]~23\ & VCC))
-- \U_SERVO|counter[2]~25\ = CARRY((\U_SERVO|counter\(2) & !\U_SERVO|counter[1]~23\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(2),
	datad => VCC,
	cin => \U_SERVO|counter[1]~23\,
	combout => \U_SERVO|counter[2]~24_combout\,
	cout => \U_SERVO|counter[2]~25\);

-- Location: FF_X21_Y20_N17
\U_SERVO|counter[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[2]~24_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(2));

-- Location: LCCOMB_X21_Y20_N18
\U_SERVO|counter[3]~26\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[3]~26_combout\ = (\U_SERVO|counter\(3) & (!\U_SERVO|counter[2]~25\)) # (!\U_SERVO|counter\(3) & ((\U_SERVO|counter[2]~25\) # (GND)))
-- \U_SERVO|counter[3]~27\ = CARRY((!\U_SERVO|counter[2]~25\) # (!\U_SERVO|counter\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(3),
	datad => VCC,
	cin => \U_SERVO|counter[2]~25\,
	combout => \U_SERVO|counter[3]~26_combout\,
	cout => \U_SERVO|counter[3]~27\);

-- Location: FF_X21_Y20_N19
\U_SERVO|counter[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[3]~26_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(3));

-- Location: LCCOMB_X21_Y20_N20
\U_SERVO|counter[4]~28\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[4]~28_combout\ = (\U_SERVO|counter\(4) & (\U_SERVO|counter[3]~27\ $ (GND))) # (!\U_SERVO|counter\(4) & (!\U_SERVO|counter[3]~27\ & VCC))
-- \U_SERVO|counter[4]~29\ = CARRY((\U_SERVO|counter\(4) & !\U_SERVO|counter[3]~27\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(4),
	datad => VCC,
	cin => \U_SERVO|counter[3]~27\,
	combout => \U_SERVO|counter[4]~28_combout\,
	cout => \U_SERVO|counter[4]~29\);

-- Location: FF_X21_Y20_N21
\U_SERVO|counter[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[4]~28_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(4));

-- Location: LCCOMB_X21_Y20_N22
\U_SERVO|counter[5]~30\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[5]~30_combout\ = (\U_SERVO|counter\(5) & (!\U_SERVO|counter[4]~29\)) # (!\U_SERVO|counter\(5) & ((\U_SERVO|counter[4]~29\) # (GND)))
-- \U_SERVO|counter[5]~31\ = CARRY((!\U_SERVO|counter[4]~29\) # (!\U_SERVO|counter\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(5),
	datad => VCC,
	cin => \U_SERVO|counter[4]~29\,
	combout => \U_SERVO|counter[5]~30_combout\,
	cout => \U_SERVO|counter[5]~31\);

-- Location: FF_X21_Y20_N23
\U_SERVO|counter[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[5]~30_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(5));

-- Location: LCCOMB_X21_Y20_N24
\U_SERVO|counter[6]~32\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[6]~32_combout\ = (\U_SERVO|counter\(6) & (\U_SERVO|counter[5]~31\ $ (GND))) # (!\U_SERVO|counter\(6) & (!\U_SERVO|counter[5]~31\ & VCC))
-- \U_SERVO|counter[6]~33\ = CARRY((\U_SERVO|counter\(6) & !\U_SERVO|counter[5]~31\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(6),
	datad => VCC,
	cin => \U_SERVO|counter[5]~31\,
	combout => \U_SERVO|counter[6]~32_combout\,
	cout => \U_SERVO|counter[6]~33\);

-- Location: FF_X21_Y20_N25
\U_SERVO|counter[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[6]~32_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(6));

-- Location: LCCOMB_X21_Y20_N26
\U_SERVO|counter[7]~34\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[7]~34_combout\ = (\U_SERVO|counter\(7) & (!\U_SERVO|counter[6]~33\)) # (!\U_SERVO|counter\(7) & ((\U_SERVO|counter[6]~33\) # (GND)))
-- \U_SERVO|counter[7]~35\ = CARRY((!\U_SERVO|counter[6]~33\) # (!\U_SERVO|counter\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(7),
	datad => VCC,
	cin => \U_SERVO|counter[6]~33\,
	combout => \U_SERVO|counter[7]~34_combout\,
	cout => \U_SERVO|counter[7]~35\);

-- Location: FF_X21_Y20_N27
\U_SERVO|counter[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[7]~34_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(7));

-- Location: LCCOMB_X21_Y20_N28
\U_SERVO|counter[8]~36\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[8]~36_combout\ = (\U_SERVO|counter\(8) & (\U_SERVO|counter[7]~35\ $ (GND))) # (!\U_SERVO|counter\(8) & (!\U_SERVO|counter[7]~35\ & VCC))
-- \U_SERVO|counter[8]~37\ = CARRY((\U_SERVO|counter\(8) & !\U_SERVO|counter[7]~35\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(8),
	datad => VCC,
	cin => \U_SERVO|counter[7]~35\,
	combout => \U_SERVO|counter[8]~36_combout\,
	cout => \U_SERVO|counter[8]~37\);

-- Location: FF_X21_Y20_N29
\U_SERVO|counter[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[8]~36_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(8));

-- Location: LCCOMB_X21_Y20_N30
\U_SERVO|counter[9]~38\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[9]~38_combout\ = (\U_SERVO|counter\(9) & (!\U_SERVO|counter[8]~37\)) # (!\U_SERVO|counter\(9) & ((\U_SERVO|counter[8]~37\) # (GND)))
-- \U_SERVO|counter[9]~39\ = CARRY((!\U_SERVO|counter[8]~37\) # (!\U_SERVO|counter\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(9),
	datad => VCC,
	cin => \U_SERVO|counter[8]~37\,
	combout => \U_SERVO|counter[9]~38_combout\,
	cout => \U_SERVO|counter[9]~39\);

-- Location: FF_X21_Y20_N31
\U_SERVO|counter[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[9]~38_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(9));

-- Location: LCCOMB_X21_Y19_N0
\U_SERVO|counter[10]~40\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[10]~40_combout\ = (\U_SERVO|counter\(10) & (\U_SERVO|counter[9]~39\ $ (GND))) # (!\U_SERVO|counter\(10) & (!\U_SERVO|counter[9]~39\ & VCC))
-- \U_SERVO|counter[10]~41\ = CARRY((\U_SERVO|counter\(10) & !\U_SERVO|counter[9]~39\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(10),
	datad => VCC,
	cin => \U_SERVO|counter[9]~39\,
	combout => \U_SERVO|counter[10]~40_combout\,
	cout => \U_SERVO|counter[10]~41\);

-- Location: FF_X21_Y19_N1
\U_SERVO|counter[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[10]~40_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(10));

-- Location: LCCOMB_X21_Y19_N2
\U_SERVO|counter[11]~42\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[11]~42_combout\ = (\U_SERVO|counter\(11) & (!\U_SERVO|counter[10]~41\)) # (!\U_SERVO|counter\(11) & ((\U_SERVO|counter[10]~41\) # (GND)))
-- \U_SERVO|counter[11]~43\ = CARRY((!\U_SERVO|counter[10]~41\) # (!\U_SERVO|counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(11),
	datad => VCC,
	cin => \U_SERVO|counter[10]~41\,
	combout => \U_SERVO|counter[11]~42_combout\,
	cout => \U_SERVO|counter[11]~43\);

-- Location: FF_X21_Y19_N3
\U_SERVO|counter[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[11]~42_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(11));

-- Location: LCCOMB_X21_Y19_N4
\U_SERVO|counter[12]~44\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|counter[12]~44_combout\ = (\U_SERVO|counter\(12) & (\U_SERVO|counter[11]~43\ $ (GND))) # (!\U_SERVO|counter\(12) & (!\U_SERVO|counter[11]~43\ & VCC))
-- \U_SERVO|counter[12]~45\ = CARRY((\U_SERVO|counter\(12) & !\U_SERVO|counter[11]~43\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_SERVO|counter\(12),
	datad => VCC,
	cin => \U_SERVO|counter[11]~43\,
	combout => \U_SERVO|counter[12]~44_combout\,
	cout => \U_SERVO|counter[12]~45\);

-- Location: FF_X21_Y19_N5
\U_SERVO|counter[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[12]~44_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(12));

-- Location: FF_X21_Y19_N7
\U_SERVO|counter[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|counter[13]~46_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	sclr => \U_SERVO|LessThan0~6_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|counter\(13));

-- Location: LCCOMB_X21_Y19_N26
\U_SERVO|LessThan0~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan0~0_combout\ = (!\U_SERVO|counter\(13) & (!\U_SERVO|counter\(12) & !\U_SERVO|counter\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(13),
	datac => \U_SERVO|counter\(12),
	datad => \U_SERVO|counter\(11),
	combout => \U_SERVO|LessThan0~0_combout\);

-- Location: LCCOMB_X21_Y20_N8
\U_SERVO|LessThan1~2\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan1~2_combout\ = (\U_SERVO|counter\(7) & ((\U_SERVO|counter\(6)) # ((\U_SERVO|counter\(5))))) # (!\U_SERVO|counter\(7) & (\U_SERVO|counter\(6) & ((\U_SERVO|counter\(5)) # (\U_SERVO|counter\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(7),
	datab => \U_SERVO|counter\(6),
	datac => \U_SERVO|counter\(5),
	datad => \U_SERVO|counter\(4),
	combout => \U_SERVO|LessThan1~2_combout\);

-- Location: LCCOMB_X21_Y20_N2
\U_SERVO|LessThan1~3\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan1~3_combout\ = (\U_SERVO|counter\(7) & ((\U_SERVO|counter\(8)) # ((\U_SERVO|counter\(10) & \U_SERVO|LessThan1~2_combout\)))) # (!\U_SERVO|counter\(7) & (\U_SERVO|counter\(8) & ((\U_SERVO|counter\(10)) # (\U_SERVO|LessThan1~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(7),
	datab => \U_SERVO|counter\(10),
	datac => \U_SERVO|LessThan1~2_combout\,
	datad => \U_SERVO|counter\(8),
	combout => \U_SERVO|LessThan1~3_combout\);

-- Location: LCCOMB_X21_Y20_N0
\U_SERVO|LessThan1~4\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan1~4_combout\ = (\U_SERVO|counter\(9) & ((\U_SERVO|LessThan1~3_combout\) # ((!\U_SERVO|counter\(10) & \U_SERVO|counter\(16))))) # (!\U_SERVO|counter\(9) & (!\U_SERVO|counter\(10) & (\U_SERVO|counter\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(9),
	datab => \U_SERVO|counter\(10),
	datac => \U_SERVO|counter\(16),
	datad => \U_SERVO|LessThan1~3_combout\,
	combout => \U_SERVO|LessThan1~4_combout\);

-- Location: FF_X24_Y20_N19
\U_SERVO|pulse_width[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	asdata => \U_FSM|state.D_OPEN~q\,
	clrn => \ALT_INV_Reset~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|pulse_width\(16));

-- Location: LCCOMB_X21_Y19_N28
\U_SERVO|LessThan1~5\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan1~5_combout\ = (\U_SERVO|LessThan1~4_combout\ & (!\U_SERVO|counter\(14) & (\U_SERVO|pulse_width\(16) & !\U_SERVO|counter\(10)))) # (!\U_SERVO|LessThan1~4_combout\ & (((!\U_SERVO|counter\(14) & \U_SERVO|pulse_width\(16))) # 
-- (!\U_SERVO|counter\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000001110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|LessThan1~4_combout\,
	datab => \U_SERVO|counter\(14),
	datac => \U_SERVO|pulse_width\(16),
	datad => \U_SERVO|counter\(10),
	combout => \U_SERVO|LessThan1~5_combout\);

-- Location: LCCOMB_X21_Y19_N30
\U_SERVO|LessThan1~1\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan1~1_combout\ = (\U_SERVO|counter\(15) & (!\U_SERVO|counter\(16) & ((\U_SERVO|pulse_width\(16)) # (!\U_SERVO|counter\(14))))) # (!\U_SERVO|counter\(15) & (((\U_SERVO|pulse_width\(16)) # (!\U_SERVO|counter\(16)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(15),
	datab => \U_SERVO|counter\(14),
	datac => \U_SERVO|pulse_width\(16),
	datad => \U_SERVO|counter\(16),
	combout => \U_SERVO|LessThan1~1_combout\);

-- Location: LCCOMB_X22_Y19_N4
\U_SERVO|LessThan1~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan1~0_combout\ = (!\U_SERVO|counter\(17) & (!\U_SERVO|counter\(18) & !\U_SERVO|counter\(19)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|counter\(17),
	datac => \U_SERVO|counter\(18),
	datad => \U_SERVO|counter\(19),
	combout => \U_SERVO|LessThan1~0_combout\);

-- Location: LCCOMB_X21_Y19_N20
\U_SERVO|LessThan1~6\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_SERVO|LessThan1~6_combout\ = (\U_SERVO|LessThan1~0_combout\ & ((\U_SERVO|LessThan1~1_combout\) # ((\U_SERVO|LessThan0~0_combout\ & \U_SERVO|LessThan1~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_SERVO|LessThan0~0_combout\,
	datab => \U_SERVO|LessThan1~5_combout\,
	datac => \U_SERVO|LessThan1~1_combout\,
	datad => \U_SERVO|LessThan1~0_combout\,
	combout => \U_SERVO|LessThan1~6_combout\);

-- Location: FF_X21_Y19_N21
\U_SERVO|servo_pwm\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_SERVO|LessThan1~6_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_SERVO|servo_pwm~q\);

-- Location: LCCOMB_X24_Y15_N24
\U_DIV|led_int~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \U_DIV|led_int~0_combout\ = \U_DIV|Equal0~8_combout\ $ (\U_DIV|led_int~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|Equal0~8_combout\,
	datac => \U_DIV|led_int~q\,
	combout => \U_DIV|led_int~0_combout\);

-- Location: FF_X24_Y15_N25
\U_DIV|led_int\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLOCK_50~inputclkctrl_outclk\,
	d => \U_DIV|led_int~0_combout\,
	clrn => \ALT_INV_Reset~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DIV|led_int~q\);

-- Location: LCCOMB_X23_Y20_N26
\LED_ALARMA~0\ : cycloneiii_lcell_comb
-- Equation(s):
-- \LED_ALARMA~0_combout\ = (\U_DIV|led_int~q\ & \U_FSM|state.ALM~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DIV|led_int~q\,
	datac => \U_FSM|state.ALM~q\,
	combout => \LED_ALARMA~0_combout\);

ww_Columna(0) <= \Columna[0]~output_o\;

ww_Columna(1) <= \Columna[1]~output_o\;

ww_Columna(2) <= \Columna[2]~output_o\;

ww_Columna(3) <= \Columna[3]~output_o\;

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

ww_BEEP <= \BEEP~output_o\;

ww_servo_pwm <= \servo_pwm~output_o\;

ww_LED_OPEN <= \LED_OPEN~output_o\;

ww_LED_ALARMA <= \LED_ALARMA~output_o\;

ww_LED_CONFIG <= \LED_CONFIG~output_o\;
END structure;


