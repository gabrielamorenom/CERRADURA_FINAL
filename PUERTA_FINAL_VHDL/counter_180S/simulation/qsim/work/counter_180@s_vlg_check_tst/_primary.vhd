library verilog;
use verilog.vl_types.all;
entity counter_180S_vlg_check_tst is
    port(
        cnt             : in     vl_logic_vector(7 downto 0);
        sampler_rx      : in     vl_logic
    );
end counter_180S_vlg_check_tst;
