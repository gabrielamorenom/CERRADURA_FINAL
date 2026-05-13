library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity FSM_ACCESOS is
    port(
        clk           : in  std_logic;
        reset         : in  std_logic;
        tick_1hz      : in  std_logic;

        tecla_enter   : in  std_logic;
        tecla_admin   : in  std_logic;
        tecla_salir   : in  std_logic;

        sensor_puerta : in  std_logic;
        acceso_ok     : in  std_logic;
        digits_ok     : in  std_logic;

        servo_enable  : out std_logic;
        alarma_enable : out std_logic;
        clear_clave   : out std_logic;
        modo_config   : out std_logic;

        S1            : out std_logic;
        S0            : out std_logic;

        intentos_out  : out std_logic_vector(1 downto 0)
    );
end FSM_ACCESOS;

architecture arch_fsm of FSM_ACCESOS is

    type state_type is (IDLE, ERR, D_OPEN, ALM, CONFIG);
    signal state : state_type := IDLE;

    signal intentos        : integer range 0 to 3 := 0;
    signal segundos_open   : integer range 0 to 10 := 0;
    signal segundos_alarma : integer range 0 to 10 := 0;

    signal tick_prev  : std_logic := '0';
    signal admin_prev : std_logic := '0';
    signal salir_prev : std_logic := '0';

    -- TU SENSOR:
    -- 0 = detecta puerta cerrada
    -- 1 = deja de detectar / puerta abierta
    signal sensor_armado : std_logic := '0';

begin

    process(clk, reset)
    begin
        if reset = '1' then

            state           <= IDLE;
            intentos        <= 0;
            segundos_open   <= 0;
            segundos_alarma <= 0;

            tick_prev       <= '0';
            admin_prev      <= '0';
            salir_prev      <= '0';

            sensor_armado   <= '0';
            clear_clave     <= '1';

        elsif rising_edge(clk) then

            clear_clave <= '0';

            case state is

                when IDLE =>

                    segundos_open   <= 0;
                    segundos_alarma <= 0;

                    -- Se arma solo cuando detecta puerta cerrada
                    if sensor_puerta = '0' then
                        sensor_armado <= '1';
                    end if;

                    if tecla_admin = '1' and admin_prev = '0' then
                        state <= CONFIG;
                        clear_clave <= '1';

                    -- Solo alarma cuando ya estaba cerrada y luego deja de detectarla
                    elsif sensor_armado = '1' and sensor_puerta = '1' then
                        state <= ALM;
                        segundos_alarma <= 0;
                        sensor_armado <= '0';
                        clear_clave <= '1';

                    elsif tecla_enter = '1' and digits_ok = '1' then

                        if acceso_ok = '1' then
                            state <= D_OPEN;
                            intentos <= 0;
                            segundos_open <= 0;
                            sensor_armado <= '0';
                            clear_clave <= '1';

                        else
                            if intentos < 2 then
                                intentos <= intentos + 1;
                                state <= ERR;
                                clear_clave <= '1';
                            else
                                intentos <= 3;
                                state <= ALM;
                                segundos_alarma <= 0;
                                sensor_armado <= '0';
                                clear_clave <= '1';
                            end if;
                        end if;
                    end if;

                when ERR =>

                    if tecla_enter = '1' and digits_ok = '1' then

                        if acceso_ok = '1' then
                            state <= D_OPEN;
                            intentos <= 0;
                            segundos_open <= 0;
                            sensor_armado <= '0';
                            clear_clave <= '1';

                        else
                            if intentos < 2 then
                                intentos <= intentos + 1;
                                state <= ERR;
                                clear_clave <= '1';
                            else
                                intentos <= 3;
                                state <= ALM;
                                segundos_alarma <= 0;
                                sensor_armado <= '0';
                                clear_clave <= '1';
                            end if;
                        end if;
                    end if;

                when D_OPEN =>

                    if tick_1hz = '1' and tick_prev = '0' then
                        if segundos_open < 9 then
                            segundos_open <= segundos_open + 1;
                        else
                            segundos_open <= 0;
                            state <= IDLE;
                            clear_clave <= '1';
                        end if;
                    end if;

                when ALM =>

                    if tick_1hz = '1' and tick_prev = '0' then
                        if segundos_alarma < 9 then
                            segundos_alarma <= segundos_alarma + 1;
                        else
                            segundos_alarma <= 0;
                            intentos <= 0;
                            state <= IDLE;
                            clear_clave <= '1';
                        end if;
                    end if;

                when CONFIG =>

                    if tecla_salir = '1' and salir_prev = '0' then
                        state <= IDLE;
                        clear_clave <= '1';
                    end if;

            end case;

            tick_prev  <= tick_1hz;
            admin_prev <= tecla_admin;
            salir_prev <= tecla_salir;

        end if;
    end process;

    process(state)
    begin
        servo_enable  <= '0';
        alarma_enable <= '0';
        modo_config   <= '0';

        S1 <= '0';
        S0 <= '0';

        case state is

            when IDLE =>
                S1 <= '0';
                S0 <= '0';

            when ERR =>
                S1 <= '0';
                S0 <= '1';

            when D_OPEN =>
                S1 <= '1';
                S0 <= '0';
                servo_enable <= '1';

            when ALM =>
                S1 <= '1';
                S0 <= '1';
                alarma_enable <= '1';

            when CONFIG =>
                modo_config <= '1';

        end case;
    end process;

    intentos_out <= std_logic_vector(to_unsigned(intentos, 2));

end architecture;