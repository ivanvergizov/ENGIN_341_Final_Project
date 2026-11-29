library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    port(
    read_address: in std_logic_vector(7 downto 0);
    instruction: out std_logic_vector(15 downto 0)
    );
end instruction_memory;

architecture rtl of instruction_memory is
    type instruction_array is array(0 to 127) of std_logic_vector(15 downto 0);
    
    constant halt_word: std_logic_vector(15 downto 0) := "1010000000000000";
    
    constant program_rom: instruction_array := (
        0 => x"4" & o"0" & o"1" & "000101", --ADDI R1, R0, 5
        1 => x"4" & o"0" & o"2" & "001100", --ADDI R2, R0, 12
        others => halt_word
    );
begin
    instruction <= program_rom(to_integer(unsigned(read_address(7 downto 1))))
        when read_address(0) = '0'
        else halt_word;

end rtl;
