library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity divisorfrec is
    port(
        clk   : in  std_logic;
        reset : in  std_logic;
        out1  : out std_logic;
        out2  : out std_logic
    );
end entity;

architecture rtl of divisorfrec is
    constant CLK_FREQ : integer := 50000000;
    signal cnt       : integer range 0 to CLK_FREQ-1 := 0;
    signal led_int   : std_logic := '0';
begin

    process(clk, reset)
    begin
        if reset = '1' then
            cnt     <= 0;
            out1    <= '0';
            led_int <= '0';

        elsif rising_edge(clk) then
            out1 <= '0';

            if cnt = CLK_FREQ-1 then
                cnt     <= 0;
                out1    <= '1';
                led_int <= not led_int;
            else
                cnt <= cnt + 1;
            end if;
        end if;
    end process;

    out2 <= led_int;

end architecture;