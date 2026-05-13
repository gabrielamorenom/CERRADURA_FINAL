library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity main_cerradura is
    port(
        CLOCK_50      : in  std_logic;
        Reset         : in  std_logic;
        UP_DOWN       : in  std_logic;
        sensor_puerta : in  std_logic;
        Fila          : in  std_logic_vector(3 downto 0);
        Columna       : out std_logic_vector(3 downto 0);
        HEX0          : out std_logic_vector(6 downto 0);
        HEX1          : out std_logic_vector(6 downto 0);
        HEX2          : out std_logic_vector(6 downto 0);
        HEX3          : out std_logic_vector(6 downto 0);
        BEEP          : out std_logic;
        servo_pwm     : out std_logic;
        LED_OPEN      : out std_logic;
        LED_ALARMA    : out std_logic;
        LED_CONFIG    : out std_logic
    );
end entity;

architecture rtl of main_cerradura is

    signal tick_1hz       : std_logic;
    signal blink_1hz      : std_logic;
    signal horario_cnt    : std_logic_vector(7 downto 0);
    signal horario_id     : std_logic_vector(1 downto 0);

    signal tecla_s        : std_logic_vector(3 downto 0);
    signal tecla_ok_s     : std_logic;
    signal tecla_enter_s  : std_logic;
    signal tecla_admin_s  : std_logic;
    signal tecla_salir_s  : std_logic;

    signal shift_enable_s : std_logic;
    signal clear_clave_s  : std_logic;
    signal clave_shift_s  : std_logic_vector(15 downto 0);
    signal digits_s       : integer range 0 to 4;
    signal digits_ok_s    : std_logic;

    signal acceso_ok_s    : std_logic;
    signal servo_s        : std_logic;
    signal alarma_s       : std_logic;
    signal modo_config_s  : std_logic;

    signal reset_buzzer_s : std_logic;

    signal s1_fsm         : std_logic;
    signal s0_fsm         : std_logic;
    signal intentos_s     : std_logic_vector(1 downto 0);

    signal config_data_s      : std_logic_vector(15 downto 0);
    signal mostrar_editor_s   : std_logic;
    signal ram_actualizada_s  : std_logic;
    signal usuario_editado_s  : std_logic_vector(1 downto 0);

    signal hex0_pass      : std_logic_vector(6 downto 0);
    signal hex1_pass      : std_logic_vector(6 downto 0);
    signal hex2_pass      : std_logic_vector(6 downto 0);
    signal hex3_pass      : std_logic_vector(6 downto 0);

    signal hex0_state     : std_logic_vector(6 downto 0);
    signal hex1_state     : std_logic_vector(6 downto 0);
    signal hex2_state     : std_logic_vector(6 downto 0);
    signal hex3_state     : std_logic_vector(6 downto 0);

    signal hex0_config    : std_logic_vector(6 downto 0);
    signal hex1_config    : std_logic_vector(6 downto 0);
    signal hex2_config    : std_logic_vector(6 downto 0);
    signal hex3_config    : std_logic_vector(6 downto 0);

begin

    digits_ok_s <= '1' when digits_s = 4 else '0';

    tecla_enter_s <= '1' when tecla_ok_s = '1' and tecla_s = x"F" else '0';
    tecla_admin_s <= '1' when tecla_ok_s = '1' and tecla_s = x"E" else '0';
    tecla_salir_s <= '1' when tecla_ok_s = '1' and tecla_s = x"D" else '0';

    shift_enable_s <= tecla_ok_s when alarma_s = '0' and servo_s = '0' and modo_config_s = '0' else '0';

    reset_buzzer_s <= not alarma_s;

    U_DIV : entity work.divisorfrec
    port map(
        clk   => CLOCK_50,
        reset => Reset,
        out1  => tick_1hz,
        out2  => blink_1hz
    );

    U_CONTADOR : entity work.count18O
    port map(
        Clk        => tick_1hz,
        Reset      => Reset,
        UP_DOWN    => UP_DOWN,
        CNT        => horario_cnt,
        horario_id => horario_id
    );

    U_TECLADO : entity work.tecladomatricial_test
    port map(
        clk          => CLOCK_50,
        reset        => Reset,
        Fila         => Fila,
        Columna      => Columna,
        Tecla        => tecla_s,
        tecla_valida => tecla_ok_s
    );

    U_SHIFT : entity work.shift_register
    port map(
        clk        => CLOCK_50,
        reset      => Reset,
        clear      => clear_clave_s,
        enable     => shift_enable_s,
        tecla_in   => tecla_s,
        data_out   => clave_shift_s,
        digits_out => digits_s
    );

    U_FSM_CONFIG : entity work.fsm_config
    port map(
        clk_sys          => CLOCK_50,
        rst_n            => Reset,
        modo_admin       => modo_config_s,

        tecla_hex        => tecla_s,
        tecla_ok         => tecla_ok_s,

        franja_actual    => horario_id,
        clave_ingresada  => clave_shift_s,

        acceso_ok        => acceso_ok_s,

        display_data     => config_data_s,
        mostrar_editor   => mostrar_editor_s,
        ram_actualizada  => ram_actualizada_s,
        usuario_editado  => usuario_editado_s
    );

    U_FSM : entity work.FSM_ACCESOS
    port map(
        clk           => CLOCK_50,
        reset         => Reset,
        tick_1hz      => tick_1hz,
        tecla_enter   => tecla_enter_s,
        tecla_admin   => tecla_admin_s,
        tecla_salir   => tecla_salir_s,
        sensor_puerta => sensor_puerta,
        acceso_ok     => acceso_ok_s,
        digits_ok     => digits_ok_s,
        servo_enable  => servo_s,
        alarma_enable => alarma_s,
        clear_clave   => clear_clave_s,
        modo_config   => modo_config_s,
        S1            => s1_fsm,
        S0            => s0_fsm,
        intentos_out  => intentos_s
    );

    U_PASS_DISP : entity work.display_shift
    port map(
        data_in => clave_shift_s,
        HEX0    => hex0_pass,
        HEX1    => hex1_pass,
        HEX2    => hex2_pass,
        HEX3    => hex3_pass
    );

    U_CONFIG_DISP : entity work.display_shift
    port map(
        data_in => config_data_s,
        HEX0    => hex0_config,
        HEX1    => hex1_config,
        HEX2    => hex2_config,
        HEX3    => hex3_config
    );

    U_STATE_DISP : entity work.estado_sistema
    port map(
        S1        => s1_fsm,
        S0        => s0_fsm,
        enable    => '1',
        Display_0 => hex0_state,
        Display_1 => hex1_state,
        Display_2 => hex2_state,
        Display_3 => hex3_state
    );

    U_SERVO : entity work.pwm_servo
    port map(
        clk         => CLOCK_50,
        reset       => Reset,
        led_entrega => servo_s,
        servo_pwm   => servo_pwm
    );

    U_BUZZER : entity work.BUZZER
    port map(
        CLK   => CLOCK_50,
        RESET => reset_buzzer_s,
        BEEP  => BEEP
    );

    process(digits_s,
            hex0_pass, hex1_pass, hex2_pass, hex3_pass,
            hex0_state, hex1_state, hex2_state, hex3_state,
            hex0_config, hex1_config, hex2_config, hex3_config,
            alarma_s, modo_config_s, mostrar_editor_s)
    begin
        if modo_config_s = '1' and mostrar_editor_s = '1' then
            HEX0 <= hex0_config;
            HEX1 <= hex1_config;
            HEX2 <= hex2_config;
            HEX3 <= hex3_config;

        elsif digits_s > 0 and alarma_s = '0' then
            HEX0 <= hex0_pass;
            HEX1 <= hex1_pass;
            HEX2 <= hex2_pass;
            HEX3 <= hex3_pass;

        else
            HEX0 <= hex0_state;
            HEX1 <= hex1_state;
            HEX2 <= hex2_state;
            HEX3 <= hex3_state;
        end if;
    end process;

    LED_OPEN   <= servo_s;
    LED_ALARMA <= alarma_s and blink_1hz;
    LED_CONFIG <= modo_config_s;

end architecture;