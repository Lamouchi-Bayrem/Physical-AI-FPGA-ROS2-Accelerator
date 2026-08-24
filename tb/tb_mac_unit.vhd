library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mac_unit is end;
architecture sim of tb_mac_unit is
  signal clk : std_logic := '0';
  signal rst_n, en, clear : std_logic := '0';
  signal a,b : signed(7 downto 0) := (others => '0');
  signal acc : signed(31 downto 0);
begin
  clk <= not clk after 5 ns;
  dut: entity work.mac_unit port map(clk,rst_n,en,clear,a,b,acc);
  process
  begin
    wait for 12 ns; rst_n <= '1'; en <= '1'; a <= to_signed(3,8); b <= to_signed(-4,8);
    wait for 10 ns; a <= to_signed(2,8); b <= to_signed(5,8);
    wait for 10 ns; en <= '0';
    wait for 1 ns; assert acc = to_signed(-2,32) report "MAC result mismatch" severity failure;
    report "tb_mac_unit PASS" severity note; wait;
  end process;
end architecture;
