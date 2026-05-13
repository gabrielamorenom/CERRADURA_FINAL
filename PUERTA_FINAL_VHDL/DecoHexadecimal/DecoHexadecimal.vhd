library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity DecoHexadecimal is
    port(
        A : in  std_logic_vector(3 downto 0);
        Display_0 : out std_logic_vector(6 downto 0)
    );
end DecoHexadecimal;

architecture arch_DecoHexadecimal of DecoHexadecimal is
begin
    process(A)
    begin
        case A is
            when "0000" => Display_0 <= "1000000"; -- 0
            when "0001" => Display_0 <= "1111001"; -- 1
            when "0010" => Display_0 <= "0100100"; -- 2
            when "0011" => Display_0 <= "0110000"; -- 3
            when "0100" => Display_0 <= "0011001"; -- 4
            when "0101" => Display_0 <= "0010010"; -- 5
            when "0110" => Display_0 <= "0000010"; -- 6
            when "0111" => Display_0 <= "1111000"; -- 7
            when "1000" => Display_0 <= "0000000"; -- 8
            when "1001" => Display_0 <= "0010000"; -- 9
            when "1010" => Display_0 <= "0001000"; -- A
            when "1011" => Display_0 <= "0000011"; -- b
            when "1100" => Display_0 <= "1000110"; -- C
            when "1101" => Display_0 <= "0100001"; -- d
            when "1110" => Display_0 <= "0000110"; -- E
            when "1111" => Display_0 <= "0001110"; -- F
            when others => Display_0 <= "1111111"; -- apagado
        end case;
    end process;
end arch_DecoHexadecimal;