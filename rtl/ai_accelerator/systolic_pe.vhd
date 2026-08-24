library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity systolic_pe is
  port (
    clk, rst_n, en, clear : in std_logic;
    a_in, b_in             : in signed(7 downto 0);
    a_out, b_out           : out signed(7 downto 0);
    acc_out                : out signed(31 downto 0)
  );
end entity;

architecture rtl of systolic_pe is
  signal a_r, b_r : signed(7 downto 0) := (others => '0');
  signal acc_r    : signed(31 downto 0) := (others => '0');
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if rst_n = '0' then
        a_r <= (others => '0'); b_r <= (others => '0'); acc_r <= (others => '0');
      elsif clear = '1' then
        acc_r <= (others => '0');
      elsif en = '1' then
        a_r <= a_in; b_r <= b_in;
        acc_r <= acc_r + resize(a_in * b_in, acc_r'length);
      end if;
    end if;
  end process;
  a_out <= a_r; b_out <= b_r; acc_out <= acc_r;
end architecture;
