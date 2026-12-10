----------------------------------------------------------------------------------
-- Caitlin Parsons
-- 2794766
-- Computer Hardware and Digital Design FPGA programming
-- Simulation testbench
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_micro is
end tb_micro;

architecture Behavioral of tb_micro is
  signal CLK100MHZ : std_logic := '0';
  signal BTNL, BTNR, BTNU, BTND, BTNC : std_logic := '0';
  signal SWITCHES  : std_logic_vector(15 downto 0) := (others => '0');
  signal LEDS      : std_logic_vector(15 downto 0);
  signal DIGITS    : std_logic_vector(7 downto 0);
  signal SEGMENTS  : std_logic_vector(7 downto 0);
begin


  uut : entity work.micro
    port map (
      CLK100MHZ => CLK100MHZ,
      BTNL      => BTNL,
      BTNR      => BTNR,
      BTNU      => BTNU,
      BTND      => BTND,
      BTNC      => BTNC,
      SWITCHES  => SWITCHES,
      LEDS      => LEDS,
      DIGITS    => DIGITS,
      SEGMENTS  => SEGMENTS
    );

  -- clock drives PC,ROM,display drive
  CLK100MHZ <= not CLK100MHZ after 5 ns;


  stim_proc : process -- manual switch stimulus not required as processor fetches instructions automatically on each 10ns clock period
  begin
    wait for 150 ns;
    wait;
  end process;

end Behavioral;
