library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity estado_sistema is
    port(
        S1, S0                          : in  std_logic;
        enable                          : in  std_logic;
        Display_0, Display_1, Display_2, Display_3            : out std_logic_vector(6 downto 0)
    );
end estado_sistema;

architecture arch_estado_sistema of estado_sistema is
    signal s : std_logic_vector(1 downto 0);
begin
    s <= S1 & S0;

    process(s, enable)
    begin
        if enable = '1' then
            case s is
                when "00" =>  -- IDLE
                    Display_0 <= "0000110"; -- E
                    Display_1 <= "1000111"; -- L
                    Display_2 <= "0100001"; -- D
                    Display_3 <= "1001111"; -- I

                when "01" =>  -- ERR
                    Display_0 <= "1001110"; -- R
                    Display_1 <= "1001110"; -- R
                    Display_2 <= "0000110"; -- E
                    Display_3 <= "1111111"; -- apagado

                when "10" =>  -- OPEN
                    Display_0 <= "1001000"; -- N
                    Display_1 <= "0000110"; -- E
                    Display_2 <= "0001100"; -- P
                    Display_3 <= "1000000"; -- O

                when others => -- ALR
                    Display_0 <= "1001110"; -- R
                    Display_1 <= "1000111"; -- L
                    Display_2 <= "0001000"; -- A
                    Display_3 <= "1111111"; -- apagado
            end case;
        else
            Display_0 <= "1111111";
            Display_1 <= "1111111";
            Display_2 <= "1111111";
            Display_3 <= "1111111";
        end if;
    end process;

end arch_estado_sistema;