library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fsm_config is
    port(
        clk_sys          : in  std_logic;
        rst_n            : in  std_logic;
        modo_admin       : in  std_logic;

        tecla_hex        : in  std_logic_vector(3 downto 0);
        tecla_ok         : in  std_logic;

        franja_actual    : in  std_logic_vector(1 downto 0);
        clave_ingresada  : in  std_logic_vector(15 downto 0);

        acceso_ok        : out std_logic;

        display_data     : out std_logic_vector(15 downto 0);
        mostrar_editor   : out std_logic;
        ram_actualizada  : out std_logic;
        usuario_editado  : out std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of fsm_config is

    type estado_config is (
        ID_USER,
        ID_MODI,
        EDIT_CLAVE,
        EDIT_HORARIO,
        ACTUALIZAR,
        MOSTRAR
    );

    signal estado : estado_config := ID_USER;

    type ram_claves_type is array (0 to 3) of std_logic_vector(15 downto 0);
    type ram_horas_type  is array (0 to 3) of std_logic_vector(3 downto 0);

    signal ram_claves : ram_claves_type := (
        0 => x"1234",
        1 => x"4567",
        2 => x"0132",
        3 => x"9999"
    );

    signal ram_horas : ram_horas_type := (
        0 => "1111",
        1 => "1111",
        2 => "1111",
        3 => "1111"
    );

    signal usuarios_on : std_logic_vector(3 downto 0) := "1111";

    signal usuario_sel : integer range 0 to 3 := 0;
    signal clave_temp  : std_logic_vector(15 downto 0) := (others => '0');
    signal hora_temp   : std_logic_vector(3 downto 0) := (others => '0');
    signal digitos     : integer range 0 to 4 := 0;

    signal tecla_ant   : std_logic := '0';
    signal pulso_tecla : std_logic;

begin

    pulso_tecla <= tecla_ok and not tecla_ant;

    process(clk_sys, rst_n)
    begin
        if rst_n = '1' then
            estado <= ID_USER;
            usuario_sel <= 0;
            clave_temp <= (others => '0');
            hora_temp <= (others => '0');
            digitos <= 0;
            tecla_ant <= '0';
            ram_actualizada <= '0';
            mostrar_editor <= '0';
            display_data <= x"0000";

        elsif rising_edge(clk_sys) then

            tecla_ant <= tecla_ok;
            ram_actualizada <= '0';
            mostrar_editor <= '0';

            if modo_admin = '0' then
                estado <= ID_USER;
                clave_temp <= (others => '0');
                hora_temp <= (others => '0');
                digitos <= 0;

            else
                case estado is

                    when ID_USER =>
                        mostrar_editor <= '1';
                        display_data <= x"1111";

                        if pulso_tecla = '1' then
                            case tecla_hex is
                                when x"1" =>
                                    usuario_sel <= 0;
                                    hora_temp <= ram_horas(0);
                                    estado <= ID_MODI;

                                when x"2" =>
                                    usuario_sel <= 1;
                                    hora_temp <= ram_horas(1);
                                    estado <= ID_MODI;

                                when x"3" =>
                                    usuario_sel <= 2;
                                    hora_temp <= ram_horas(2);
                                    estado <= ID_MODI;

                                when x"4" =>
                                    usuario_sel <= 3;
                                    hora_temp <= ram_horas(3);
                                    estado <= ID_MODI;

                                when others =>
                                    null;
                            end case;
                        end if;

                    when ID_MODI =>
                        mostrar_editor <= '1';
                        display_data <= x"2222";

                        if pulso_tecla = '1' then
                            case tecla_hex is

                                when x"1" =>
                                    clave_temp <= (others => '0');
                                    digitos <= 0;
                                    estado <= EDIT_CLAVE;

                                when x"2" =>
                                    hora_temp <= ram_horas(usuario_sel);
                                    estado <= EDIT_HORARIO;

                                when x"A" =>
                                    usuarios_on(usuario_sel) <= '0';
                                    display_data <= x"AAAA";
                                    estado <= MOSTRAR;

                                when x"B" =>
                                    usuarios_on(usuario_sel) <= '1';
                                    display_data <= x"BBBB";
                                    estado <= MOSTRAR;

                                when x"D" =>
                                    estado <= ID_USER;

                                when others =>
                                    null;
                            end case;
                        end if;

                    when EDIT_CLAVE =>
                        mostrar_editor <= '1';
                        display_data <= clave_temp;

                        if pulso_tecla = '1' then

                            if tecla_hex <= x"9" then
                                if digitos < 4 then
                                    clave_temp <= clave_temp(11 downto 0) & tecla_hex;
                                    digitos <= digitos + 1;
                                end if;
                            end if;

                            if tecla_hex = x"C" then
                                clave_temp <= (others => '0');
                                digitos <= 0;
                            end if;

                            if tecla_hex = x"F" then
                                if digitos = 4 then
                                    ram_claves(usuario_sel) <= clave_temp;
                                    display_data <= clave_temp;
                                    ram_actualizada <= '1';
                                    estado <= ACTUALIZAR;
                                end if;
                            end if;

                            if tecla_hex = x"D" then
                                estado <= ID_MODI;
                            end if;

                        end if;

                    when EDIT_HORARIO =>
                        mostrar_editor <= '1';
                        display_data <= x"000" & hora_temp;

                        if pulso_tecla = '1' then

                            if tecla_hex = x"5" then
                                hora_temp(0) <= not hora_temp(0);
                            end if;

                            if tecla_hex = x"6" then
                                hora_temp(1) <= not hora_temp(1);
                            end if;

                            if tecla_hex = x"7" then
                                hora_temp(2) <= not hora_temp(2);
                            end if;

                            if tecla_hex = x"8" then
                                hora_temp(3) <= not hora_temp(3);
                            end if;

                            if tecla_hex = x"F" then
                                ram_horas(usuario_sel) <= hora_temp;
                                display_data <= x"000" & hora_temp;
                                ram_actualizada <= '1';
                                estado <= ACTUALIZAR;
                            end if;

                            if tecla_hex = x"D" then
                                estado <= ID_MODI;
                            end if;

                        end if;

                    when ACTUALIZAR =>
                        mostrar_editor <= '1';
                        ram_actualizada <= '1';
                        estado <= MOSTRAR;

                    when MOSTRAR =>
                        mostrar_editor <= '1';

                        if pulso_tecla = '1' then
                            estado <= ID_USER;
                        end if;

                end case;
            end if;
        end if;
    end process;

    process(ram_claves, ram_horas, usuarios_on, clave_ingresada, franja_actual)
        variable ok : std_logic;
    begin
        ok := '0';

        for i in 0 to 3 loop
            if usuarios_on(i) = '1' then
                if clave_ingresada = ram_claves(i) then

                    case franja_actual is
                        when "00" =>
                            if ram_horas(i)(0) = '1' then
                                ok := '1';
                            end if;

                        when "01" =>
                            if ram_horas(i)(1) = '1' then
                                ok := '1';
                            end if;

                        when "10" =>
                            if ram_horas(i)(2) = '1' then
                                ok := '1';
                            end if;

                        when others =>
                            if ram_horas(i)(3) = '1' then
                                ok := '1';
                            end if;
                    end case;

                end if;
            end if;
        end loop;

        acceso_ok <= ok;
    end process;

    usuario_editado <= std_logic_vector(to_unsigned(usuario_sel, 2));

end architecture;