library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity tb_grayscale_converter is end;
architecture sim of tb_grayscale_converter is
 signal r,g,b,gray: unsigned(7 downto 0);
begin
 dut: entity work.grayscale_converter port map(r,g,b,gray);
 process begin
  r<=to_unsigned(255,8); g<=to_unsigned(255,8); b<=to_unsigned(255,8); wait for 1 ns;
  assert gray=to_unsigned(255,8) report "White should map to 255" severity failure;
  report "tb_grayscale_converter PASS" severity note; wait;
 end process;
end architecture;
