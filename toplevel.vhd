-------------------------------------------------------------------
-- Caitlin Parsons
-- Design File for Lab 4 (Complete Microprocessor)
-------------------------------------------------------------------

library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
use IEEE.NUMERIC_STD.ALL; 
 
entity micro is 
  Port ( CLK100MHZ : in  std_logic; 
         BTNL, BTNR, BTNU, BTND, BTNC : in std_logic; 
         SWITCHES  : in  STD_LOGIC_VECTOR (15 downto 0); 
         LEDS      : out STD_LOGIC_VECTOR (15 downto 0); 
         DIGITS    : out STD_LOGIC_VECTOR (7 downto 0); 
         SEGMENTS  : out STD_LOGIC_VECTOR (7 downto 0));
end micro; 
 
architecture Behavioral of micro is 
  signal display : std_logic_vector(31 downto 0) := (others => '0');
  signal rom_data1, rom_data2 : SIGNED (7 DOWNTO 0);
  signal result : SIGNED (7 DOWNTO 0);
begin 
  -- Echo all 16 instruction switches on the LEDs
  LEDS <= SWITCHES;

  -- Instantiate the dual-read, single-write Data Memory
  u_rom : ENTITY work.rom
    PORT MAP (
      clk      => BTNL,
      address1 => UNSIGNED(SWITCHES(7 DOWNTO 4)),
      address2 => UNSIGNED(SWITCHES(3 DOWNTO 0)),
      address3 => UNSIGNED(SWITCHES(11 DOWNTO 8)),
      data1    => rom_data1,
      data2    => rom_data2,
      data3    => result
    );

  -- Instantiate your 8-bit ALU from Lab 3
  u_alu : ENTITY work.alu
    PORT MAP (
      num1   => rom_data1,
      num2   => rom_data2,
      opcode => UNSIGNED(SWITCHES(15 DOWNTO 12)),
      result => result
    );

  -- 7-Segment Display Layout:
  -- [Digits 7-6: opcode] [Digits 5-4: result] [Digits 3-2: data1] [Digits 1-0: data2]
  display(31 DOWNTO 28) <= "0000";
  display(27 DOWNTO 24) <= SWITCHES(15 DOWNTO 12);
  display(23 DOWNTO 16) <= STD_LOGIC_VECTOR(result);
  display(15 DOWNTO 8)  <= STD_LOGIC_VECTOR(rom_data1);
  display(7 DOWNTO 0)   <= STD_LOGIC_VECTOR(rom_data2);

  display_driver : entity work.drive_display
    port map (
      CLK100MHZ => CLK100MHZ,
      display   => display,
      DIGITS    => DIGITS,
      SEGMENTS  => SEGMENTS
    );

end Behavioral;