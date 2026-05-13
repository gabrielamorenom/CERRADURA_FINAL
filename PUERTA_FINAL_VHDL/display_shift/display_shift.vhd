library ieee;
use ieee.std_logic_1164.all;

entity display_shift is
    port(
        data_in : in  std_logic_vector(15 downto 0);

        HEX0 : out std_logic_vector(6 downto 0);
        HEX1 : out std_logic_vector(6 downto 0);
        HEX2 : out std_logic_vector(6 downto 0);
        HEX3 : out std_logic_vector(6 downto 0)
    );
end entity;

architecture rtl of display_shift is

    function to7seg(x : std_logic_vector(3 downto 0))
    return std_logic_vector is
    begin

        case x is

            when x"0" => return "1000000";
            when x"1" => return "1111001";
            when x"2" => return "0100100";
            when x"3" => return "0110000";
            when x"4" => return "0011001";
            when x"5" => return "0010010";
            when x"6" => return "0000010";
            when x"7" => return "1111000";
            when x"8" => return "0000000";
            when x"9" => return "0010000";

            when x"A" => return "0001000";
            when x"B" => return "0000011";
            when x"C" => return "1000110";
            when x"D" => return "0100001";
            when x"E" => return "0000110";
            when x"F" => return "0001110";

            when others => return "1111111";

        end case;

    end function;

begin

    HEX0 <= to7seg(data_in(3 downto 0));
    HEX1 <= to7seg(data_in(7 downto 4));
    HEX2 <= to7seg(data_in(11 downto 8));
    HEX3 <= to7seg(data_in(15 downto 12));

end architecture;