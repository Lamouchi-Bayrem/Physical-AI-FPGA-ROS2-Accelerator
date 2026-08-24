library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity fpga_ai_robot_top is
  port (
    clk, rst_n, heartbeat : in std_logic;
    motor_enable          : in std_logic;
    motor_duty            : in unsigned(7 downto 0);
    motor_pwm, safety_fault : out std_logic
  );
end entity;

architecture structural of fpga_ai_robot_top is
  signal fault_i, pwm_i : std_logic;
begin
  watchdog_i : entity work.watchdog_timer
    generic map (TIMEOUT_CYCLES => 1000)
    port map (clk => clk, rst_n => rst_n, kick => heartbeat, fault => fault_i);

  pwm_i0 : entity work.pwm_generator
    generic map (COUNTER_WIDTH => 8)
    port map (clk => clk, rst_n => rst_n, enable => motor_enable and not fault_i,
              duty => motor_duty, pwm_out => pwm_i);

  motor_pwm <= pwm_i;
  safety_fault <= fault_i;
end architecture;
