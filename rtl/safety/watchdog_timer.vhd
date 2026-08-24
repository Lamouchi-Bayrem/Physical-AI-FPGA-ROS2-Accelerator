library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity watchdog_timer is
  generic (TIMEOUT_CYCLES : positive := 1000);
  port (
    clk, rst_n, kick : in std_logic;
    fault            : out std_logic
  );
end entity;

architecture rtl of watchdog_timer is
  signal count : natural range 0 to TIMEOUT_CYCLES := 0;
  signal fault_r : std_logic := '0';
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if rst_n = '0' or kick = '1' then count <= 0; fault_r <= '0';
      elsif count = TIMEOUT_CYCLES-1 then fault_r <= '1';
      else count <= count + 1;
      end if;
    end if;
  end process;
  fault <= fault_r;
end architecture;
