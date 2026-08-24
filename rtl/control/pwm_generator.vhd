library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pwm_generator is
  generic (COUNTER_WIDTH : positive := 8);
  port (
    clk, rst_n, enable : in std_logic;
    duty              : in unsigned(COUNTER_WIDTH-1 downto 0);
    pwm_out           : out std_logic
  );
end entity;

architecture rtl of pwm_generator is
  signal counter : unsigned(COUNTER_WIDTH-1 downto 0) := (others => '0');
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if rst_n = '0' then counter <= (others => '0');
      else counter <= counter + 1;
      end if;
    end if;
  end process;
  pwm_out <= '1' when enable = '1' and counter < duty else '0';
end architecture;
