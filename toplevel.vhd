-------------------------------------------------------------------
-- Caitlin Parsons
-- 2794766
-- Computer Hardware and Digital Design FPGA programming
-- top level control unit for a 32 bit microprocessor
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
  signal display     : std_logic_vector(31 downto 0) := (others => '0');
  signal rom_data1, rom_data2 : SIGNED (31 DOWNTO 0);
  signal result      : SIGNED (31 DOWNTO 0);
  signal pc          : UNSIGNED (4 DOWNTO 0) := (others => '0');
  signal instruction : STD_LOGIC_VECTOR (15 DOWNTO 0);
begin 
  -- Program Counter: increments on each rising edge of CLK100MHZ
  -- Uses BTNC as an optional synchronous reset; stops at 31 to prevent wrap-around
  process(CLK100MHZ)
  begin
    if rising_edge(CLK100MHZ) then
      if BTNC = '1' then
        pc <= (others => '0');
      elsif pc < 31 then
        pc <= pc + 1;
      end if;
    end if;
  end process;

  -- Instantiate 32x16 Instruction Memory
  u_inst_mem : ENTITY work.inst_mem
    PORT MAP (
      address     => pc,
      instruction => instruction
    );

  -- Show current instruction on the LEDs
  LEDS <= instruction;


-- 16 bit instruction bus is sliced into 15:12 opcode, 11:8 destination , 7:4 source(address1), 3:0 source (address2)

  -- Instantiate dual-read, single-write Data Memory
  u_rom : ENTITY work.rom
    PORT MAP (
      clk      => CLK100MHZ,
      address1 => UNSIGNED(instruction(7 DOWNTO 4)),
      address2 => UNSIGNED(instruction(3 DOWNTO 0)),
      address3 => UNSIGNED(instruction(11 DOWNTO 8)),
      data1    => rom_data1,
      data2    => rom_data2,
      data3    => result
    );

-- instantiate arithmetic logic unit
  u_alu : ENTITY work.alu
    PORT MAP (
      num1   => rom_data1,
      num2   => rom_data2,
      opcode => UNSIGNED(instruction(15 DOWNTO 12)),
      result => result
    );

  -- 7-Segment Display Layout
  display(31 DOWNTO 28) <= "0000";
  display(27 DOWNTO 24) <= instruction(15 DOWNTO 12);
  display(23 DOWNTO 16) <= STD_LOGIC_VECTOR(result(7 DOWNTO 0));
  display(15 DOWNTO 8)  <= STD_LOGIC_VECTOR(rom_data1(7 DOWNTO 0));
  display(7 DOWNTO 0)   <= STD_LOGIC_VECTOR(rom_data2(7 DOWNTO 0));

-- instantiate display driver
  display_driver : entity work.drive_display
    port map (
      CLK100MHZ => CLK100MHZ,
      display   => display,
      DIGITS    => DIGITS,
      SEGMENTS  => SEGMENTS
    );

end Behavioral;
