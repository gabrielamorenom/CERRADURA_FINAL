library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity rom_horarios is
    port(
        segundos : in  std_logic_vector(7 downto 0);
        horario  : out std_logic_vector(1 downto 0)
    );
end rom_horarios;

architecture arch of rom_horarios is
begin
    process(segundos)
        variable seg : integer;
    begin
        seg := to_integer(unsigned(segundos));
        if seg <= 11 then
            horario <= "00"; -- mañana
        elsif seg <= 22 then
            horario <= "01"; -- tarde
        elsif seg <= 33 then
            horario <= "10"; -- noche
        else
            horario <= "11"; -- fin semana
        end if;
    end process;
end architecture;