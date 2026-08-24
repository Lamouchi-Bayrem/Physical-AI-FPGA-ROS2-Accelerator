library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mac_unit is
  port (
    clk   : in  std_logic;
    rst_n : in  std_logic;
    en    : in  std_logic;
    clear : in  std_logic;
    a     : in  signed(7 downto 0);
    b     : in  signed(7 downto 0);
    acc   : out signed(31 downto 0)
  );
end entity;

architecture rtl of mac_unit is
  signal acc_r : signed(31 downto 0) := (others => '0');
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if rst_n = '0' or clear = '1' then
        acc_r <= (others => '0');
      elsif en = '1' then
        acc_r <= acc_r + resize(a * b, acc_r'length);
      end if;
    end if;
  end process;
  acc <= acc_r;
end architecture;
