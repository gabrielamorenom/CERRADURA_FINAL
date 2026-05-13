library ieee;
use ieee.std_logic_1164.all;

entity shift_register is
    port(
        clk        : in  std_logic;
        reset      : in  std_logic;
        clear      : in  std_logic;
        enable     : in  std_logic;
        tecla_in   : in  std_logic_vector(3 downto 0);
        data_out   : out std_logic_vector(15 downto 0);
        digits_out : out integer range 0 to 4
    );
end shift_register;

architecture arch of shift_register is

    signal reg_data : std_logic_vector(15 downto 0) := (others => '0');
    signal contador : integer range 0 to 4 := 0;

begin

    process(clk, reset)
    begin
        if reset = '1' then
            reg_data <= (others => '0');
            contador <= 0;

        elsif rising_edge(clk) then
            if clear = '1' then
                reg_data <= (others => '0');
                contador <= 0;

            elsif enable = '1' then
                if tecla_in <= x"9" then
                    if contador < 4 then
                        reg_data <= reg_data(11 downto 0) & tecla_in;
                        contador <= contador + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    data_out <= reg_data;
    digits_out <= contador;

end architecture;