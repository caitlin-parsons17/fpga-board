-------------------------------------------------------------------
-- Caitlin Parsons
-- 2794766
-- Computer Hardware and Digital Design FPGA programming
-- 32 x 16 bit asynchronus read only instruction memory indexed by 5 bit PC
-------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity inst_mem is
  Port (
    address     : in  UNSIGNED (4 downto 0);
    instruction : out STD_LOGIC_VECTOR (15 downto 0)
  );
end inst_mem;

architecture Behavioral of inst_mem is
  type inst_array is array (0 to 31) of STD_LOGIC_VECTOR (15 downto 0);
  signal program : inst_array := (
    0  => x"9012", -- Loc[0] <= Loc[1] + Loc[2]
    1  => x"9030", -- Loc[0] <= Loc[3] + Loc[0]
    2  => x"9040", -- Loc[0] <= Loc[4] + Loc[0]
    3  => x"9050", -- Loc[0] <= Loc[5] + Loc[0]
    4  => x"9060", -- Loc[0] <= Loc[6] + Loc[0]
    5  => x"9070", -- Loc[0] <= Loc[7] + Loc[0]
    6  => x"9080", -- Loc[0] <= Loc[8] + Loc[0]  (Total stored in Loc[0])
    7  => x"E000", -- Loc[0] <= Loc[0] >>> 1    (Divide by 2)
    8  => x"E000", -- Loc[0] <= Loc[0] >>> 1    (Divide by 4)
    9  => x"E900", -- Loc[9] <= Loc[0] >>> 1    (Divide by 8 -> Average in Loc[9])
    others => x"0000" -- NOPs for remaining addresses (10 to 31)
  );
begin
  instruction <= program(TO_INTEGER(address));
end Behavioral;