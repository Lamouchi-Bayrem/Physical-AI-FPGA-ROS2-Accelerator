library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity grayscale_converter is
  port (
    r, g, b : in  unsigned(7 downto 0);
    gray    : out unsigned(7 downto 0)
  );
end entity;

architecture rtl of grayscale_converter is
  signal weighted : unsigned(17 downto 0);
begin
  -- Integer approximation: gray = (77R + 150G + 29B) / 256.
  weighted <= resize(r * 77, 18) + resize(g * 150, 18) + resize(b * 29, 18);
  gray <= weighted(15 downto 8);
end architecture;
