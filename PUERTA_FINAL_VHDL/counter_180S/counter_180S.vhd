library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity count18O is
    port (
        Clk, Reset   : in  std_logic;
        UP_DOWN      : in  std_logic;
        CNT          : out std_logic_vector (7 downto 0);
        horario_id   : out std_logic_vector (1 downto 0)
    );
end entity;

architecture rtl of count18O is
    signal cnt_int : integer range 0 to 180 := 0;
begin

    process(Clk, Reset)
    begin
        if Reset = '1' then
            cnt_int <= 0;

        elsif rising_edge(Clk) then
            if UP_DOWN = '0' then
                if cnt_int = 180 then
                    cnt_int <= 0;
                else
                    cnt_int <= cnt_int + 1;
                end if;
            else
                if cnt_int = 0 then
                    cnt_int <= 180;
                else
                    cnt_int <= cnt_int - 1;
                end if;
            end if;
        end if;
    end process;

    CNT <= std_logic_vector(to_unsigned(cnt_int, 8));

    process(cnt_int)
    begin
        if cnt_int <= 44 then
            horario_id <= "00";
        elsif cnt_int <= 89 then
            horario_id <= "01";
        elsif cnt_int <= 134 then
            horario_id <= "10";
        else
            horario_id <= "11";
        end if;
    end process;

end architecture;