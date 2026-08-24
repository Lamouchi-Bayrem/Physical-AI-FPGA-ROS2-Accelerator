library ieee;
use ieee.std_logic_1164.all;
entity tb_watchdog_timer is end;
architecture sim of tb_watchdog_timer is
 signal clk: std_logic:='0'; signal rst_n,kick,fault: std_logic:='0';
begin
 clk<=not clk after 5 ns;
 dut: entity work.watchdog_timer generic map(TIMEOUT_CYCLES=>4) port map(clk,rst_n,kick,fault);
 process begin wait for 12 ns; rst_n<='1'; wait for 40 ns; assert fault='1' severity failure;
 kick<='1'; wait for 10 ns; kick<='0'; wait for 1 ns; assert fault='0' severity failure;
 report "tb_watchdog_timer PASS" severity note; wait; end process;
end architecture;
