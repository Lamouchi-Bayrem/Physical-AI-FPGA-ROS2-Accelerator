library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity sobel_3x3 is
  port (
    p00,p01,p02,p10,p11,p12,p20,p21,p22 : in unsigned(7 downto 0);
    edge : out unsigned(7 downto 0)
  );
end entity;

architecture rtl of sobel_3x3 is
begin
  process(all)
    variable gx, gy, mag : integer;
  begin
    gx := -to_integer(p00) + to_integer(p02) - 2*to_integer(p10) + 2*to_integer(p12) - to_integer(p20) + to_integer(p22);
    gy :=  to_integer(p00) + 2*to_integer(p01) + to_integer(p02) - to_integer(p20) - 2*to_integer(p21) - to_integer(p22);
    mag := abs(gx) + abs(gy);
    if mag > 255 then edge <= to_unsigned(255, 8); else edge <= to_unsigned(mag, 8); end if;
  end process;
end architecture;
