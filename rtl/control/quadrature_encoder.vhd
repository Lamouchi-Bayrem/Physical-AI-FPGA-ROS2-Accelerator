library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity quadrature_encoder is
  port (
    clk, rst_n : in std_logic;
    enc_a, enc_b : in std_logic;
    position : out signed(31 downto 0)
  );
end entity;

architecture rtl of quadrature_encoder is
  signal prev : std_logic_vector(1 downto 0) := "00";
  signal pos  : signed(31 downto 0) := (others => '0');
begin
  process(clk)
    variable transition : std_logic_vector(3 downto 0);
  begin
    if rising_edge(clk) then
      if rst_n = '0' then prev <= "00"; pos <= (others => '0');
      else
        transition := prev & enc_a & enc_b;
        case transition is
          when "0001" | "0111" | "1110" | "1000" => pos <= pos + 1;
          when "0010" | "1011" | "1101" | "0100" => pos <= pos - 1;
          when others => null;
        end case;
        prev <= enc_a & enc_b;
      end if;
    end if;
  end process;
  position <= pos;
end architecture;
