-------------------------------------------------------------------
-- Caitlin Parsons
-- 2794766
-- Computer Hardware and Digital Design FPGA programming
-- Combinational 32 bit Arithmetic Logic Unit
-------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port ( num1   : in  SIGNED (31 downto 0);
           num2   : in  SIGNED (31 downto 0);
           opcode : in  UNSIGNED (3 downto 0);
           result : out SIGNED (31 downto 0));
end alu;

architecture Behavioral of alu is
begin
    process (num1, num2, opcode)
    begin
        case opcode is
            when "1001" => --9
                result <= num1 + num2;
            when "1111" => --15
                result <= num1 - num2;
            when "0010" => -- 2
                result <= num2 - num1;
            when "0011" => -- 3
                result <= num1;
            when "0100" => -- 4
                result <= num1 and num2;
            when "1000" => -- 8
                result <= num1 or num2;
            when "1011" => -- 11
                result <= num1 xor num2;
            when "1010" => -- 10
                result <= shift_right(num1, 1); --arithmetic shift right
            when "1110" => -- 14
                result <= SIGNED(shift_right(UNSIGNED(num1), 1)); -- logicalshift right
            when others =>
                result <= (others => '0');
        end case;
    end process;
end Behavioral;
