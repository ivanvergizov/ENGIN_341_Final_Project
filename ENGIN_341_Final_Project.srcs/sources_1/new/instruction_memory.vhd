library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_memory is
    generic(
        program_select: natural range 0 to 3 := 0
    );
    port(
    read_address: in std_logic_vector(7 downto 0);
    instruction: out std_logic_vector(15 downto 0)
    );
end instruction_memory;

architecture rtl of instruction_memory is
    type instruction_array is array(0 to 127) of std_logic_vector(15 downto 0);
    
    constant halt_word: std_logic_vector(15 downto 0) := "1010000000000000";
    
    constant program_rom: instruction_array := (
        0  => "0100" & o"0" & o"1" & "111111", -- ADDI R1, R0, -1
        1  => "0101" & o"1" & o"2" & "111110", -- ANDI R2, R1, 62
        2  => "0110" & o"0" & o"3" & "100001", -- ORI R3, R0, 33
        3  => "1000" & o"3" & o"2" & "100101", -- SW R2, -27(R3)
        4  => "0111" & o"0" & o"4" & "000110", -- LW R4, 6(R0)
        5  => "0010" & o"2" & o"4" & "000001", -- BEQ to slot 7
        7  => "0011" & o"3" & o"4" & "000001", -- BNE to slot 9
        9  => "1001" & "00000001" & "0000",    -- J to slot 11
        11 => "0100" & o"0" & o"5" & "011100", -- ADDI R5, R0, 28
        12 => "0001" & o"5" & o"0" & o"0" & o"0", -- JR R5
        14 => "0010" & o"3" & o"4" & "000011", -- BEQ should fall through
        15 => "0011" & o"2" & o"4" & "000010", -- BNE should fall through
        others => halt_word
    );
begin
    instruction <= program_rom(to_integer(unsigned(read_address(7 downto 1))))
        when read_address(0) = '0'
        else halt_word;

end rtl;
