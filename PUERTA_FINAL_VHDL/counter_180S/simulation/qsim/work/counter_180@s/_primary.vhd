library verilog;
use verilog.vl_types.all;
entity counter_180S is
    port(
        clock           : in     vl_logic;
        reset           : in     vl_logic;
        enable          : in     vl_logic;
        start           : in     vl_logic;
        cnt             : out    vl_logic_vector(7 downto 0)
    );
end counter_180S;
