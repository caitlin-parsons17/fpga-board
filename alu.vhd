library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    Port ( num1   : in  SIGNED (7 downto 0);
           num2   : in  SIGNED (7 downto 0);
           opcode : in  UNSIGNED (3 downto 0);
           result : out SIGNED (7 downto 0));
end alu;

architecture Behavioral of alu is
begin
    process (num1, num2, opcode)
    begin
        case opcode is
            when "0000" =>
                result <= (others => '0');
            when "0001" =>
                result <= num1 + num2;
            when "0010" =>
                result <= num1 - num2;
            when "0011" =>
                result <= num2 - num1;
            when "0100" =>
                result <= num1;
            when "0101" =>
                result <= num2;
            when "0110" =>
                result <= num1 and num2;
            when "0111" =>
                result <= num1 or num2;
            when "1000" =>
                result <= num1 xor num2;
            when others =>
                result <= (others => '0');
        end case;
    end process;
end Behavioral;