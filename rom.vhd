LIBRARY IEEE;
USE IEEE.std_logic_1164.all;
USE IEEE.numeric_std.all;

ENTITY rom IS
  PORT (
    clk      : IN  STD_LOGIC;
    address1 : IN  UNSIGNED (3 DOWNTO 0);
    address2 : IN  UNSIGNED (3 DOWNTO 0);
    address3 : IN  UNSIGNED (3 DOWNTO 0);
    data1    : OUT SIGNED (7 DOWNTO 0);
    data2    : OUT SIGNED (7 DOWNTO 0);
    data3    : IN  SIGNED (7 DOWNTO 0)
  );
END ENTITY rom;

ARCHITECTURE behavioral OF rom IS
  TYPE mem_array IS ARRAY (0 TO 15) OF SIGNED (7 DOWNTO 0);
  SIGNAL mem_data : mem_array := (
    X"00", X"13", X"11", X"ED", -- Locations 0 to 3
    X"06", X"E8", X"06", X"13", -- Locations 4 to 7
    X"1B", X"00", X"00", X"00", -- Locations 8 to 11
    X"00", X"00", X"00", X"00"  -- Locations 12 to 15
  );
BEGIN

  data1 <= mem_data(TO_INTEGER(address1));
  data2 <= mem_data(TO_INTEGER(address2));

  PROCESS(clk)
  BEGIN
    IF rising_edge(clk) THEN
      mem_data(TO_INTEGER(address3)) <= data3;
    END IF;
  END PROCESS;
END ARCHITECTURE behavioral;