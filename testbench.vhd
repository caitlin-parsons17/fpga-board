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

  -- Background 100 MHz clock for the 7-segment display driver
  CLK100MHZ <= not CLK100MHZ after 5 ns;

  stim_proc : process
  begin
    wait for 20 ns;

    -- Step 1: Loc[0] <= Loc[1] (13) + Loc[2] (11) = 24
    SWITCHES <= x"9012";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 2: Loc[0] <= Loc[3] (ED) + Loc[0] (24) = 11
    SWITCHES <= x"9030";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 3: Loc[0] <= Loc[4] (06) + Loc[0] (11) = 17
    SWITCHES <= x"9040";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 4: Loc[0] <= Loc[5] (E8) + Loc[0] (17) = FF
    SWITCHES <= x"9050";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 5: Loc[0] <= Loc[6] (06) + Loc[0] (FF) = 05
    SWITCHES <= x"9060";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 6: Loc[0] <= Loc[7] (13) + Loc[0] (05) = 18
    SWITCHES <= x"9070";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';
    
    -- Step 7: Loc[0] <= Loc[8] (1B) + Loc[0] (18) = 33 (Total = 51)
    SWITCHES <= x"9080";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 8: Divide by 2 -> Loc[0] <= Loc[0] (33) >>> 1 = 19 (25)
    SWITCHES <= x"E000";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 9: Divide by 4 -> Loc[0] <= Loc[0] (19) >>> 1 = 0C (12)
    SWITCHES <= x"E000";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    -- Step 10: Divide by 8 -> Loc[0] <= Loc[0] (0C) >>> 1 = 06 (6)
    SWITCHES <= x"E000";
    wait for 20 ns; BTNL <= '1'; wait for 20 ns; BTNL <= '0';

    wait for 40 ns;
    wait;
  end process;

end Behavioral;