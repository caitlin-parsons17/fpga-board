-------------------------------------------------------------------
-- Caitlin Parsons
-- 2794766
-- Computer Hardware and Digital Design FPGA programming
-- dual read single write 32 bit data memory
-------------------------------------------------------------------


LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

ENTITY rom IS
  PORT (
    clk      : IN  STD_LOGIC;
    address1 : IN  UNSIGNED (3 DOWNTO 0);
    address2 : IN  UNSIGNED (3 DOWNTO 0);
    address3 : IN  UNSIGNED (3 DOWNTO 0);
    data1    : OUT SIGNED (31 DOWNTO 0);
    data2    : OUT SIGNED (31 DOWNTO 0);
    data3    : IN  SIGNED (31 DOWNTO 0)
  );
END ENTITY rom;

ARCHITECTURE behavioral OF rom IS
  TYPE mem_array IS ARRAY (0 TO 15) OF SIGNED (31 DOWNTO 0);
  -- initial values represent 8 shopping basket prices in pence
  -- loc 0 reserved as accumulator
  SIGNAL mem_data : mem_array := (
    TO_SIGNED(0, 32),     TO_SIGNED(1900, 32),  TO_SIGNED(1700, 32),  TO_SIGNED(-1900, 32), -- Loc 0 to 3
    TO_SIGNED(600, 32),   TO_SIGNED(-2400, 32), TO_SIGNED(600, 32),   TO_SIGNED(1900, 32),  -- Loc 4 to 7
    TO_SIGNED(2700, 32),  TO_SIGNED(0, 32),     TO_SIGNED(0, 32),     TO_SIGNED(0, 32),     -- Loc 8 to 11
    TO_SIGNED(0, 32),     TO_SIGNED(0, 32),     TO_SIGNED(0, 32),     TO_SIGNED(0, 32)      -- Loc 12 to 15
  );
BEGIN
-- read
  data1 <= mem_data(TO_INTEGER(address1));
  data2 <= mem_data(TO_INTEGER(address2));

  PROCESS(clk)
  BEGIN
  -- write
    IF rising_edge(clk) THEN
      mem_data(TO_INTEGER(address3)) <= data3;
    END IF;
  END PROCESS;
END ARCHITECTURE behavioral;
