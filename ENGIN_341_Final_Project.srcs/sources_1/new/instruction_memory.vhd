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
    constant program1_rom: instruction_array := (
         0 => "0100" & o"0" & o"1" & "000101", -- ADDI R1, R0, 5
         1 => "1000" & o"0" & o"1" & "000000", -- SW R1, 0(R0)
         2 => "0100" & o"0" & o"2" & "001100", -- ADDI R2, R0, 12
         3 => "1000" & o"0" & o"2" & "000010", -- SW R2, 2(R0)
    
         -- arr[0] = A + B
         4 => "0000" & o"1" & o"2" & o"3" & o"0", -- ADD R3, R1, R2
         5 => "1000" & o"0" & o"3" & "000100",    -- SW R3, 4(R0)
    
         -- arr[1] = A OR B
         6 => "0000" & o"1" & o"2" & o"3" & o"3", -- OR R3, R1, R2
         7 => "1000" & o"0" & o"3" & "000110",    -- SW R3, 6(R0)
    
         -- arr[2] = A AND B
         8 => "0000" & o"1" & o"2" & o"3" & o"2", -- AND R3, R1, R2
         9 => "1000" & o"0" & o"3" & "001000",    -- SW R3, 8(R0)
    
         -- arr[3] = arr[1] - arr[2]
        10 => "0111" & o"0" & o"4" & "000110",    -- LW R4, 6(R0)
        11 => "0111" & o"0" & o"5" & "001000",    -- LW R5, 8(R0)
        12 => "0000" & o"4" & o"5" & o"3" & o"1", -- SUB R3, R4, R5
        13 => "1000" & o"0" & o"3" & "001010",    -- SW R3, 10(R0)
    
         -- arr[4] = (A << 1) + (B >> 1)
        14 => "0000" & o"1" & o"0" & o"4" & o"6", -- SLL R4, R1
        15 => "0000" & o"2" & o"0" & o"5" & o"7", -- SRL R5, R2
        16 => "0000" & o"4" & o"5" & o"3" & o"0", -- ADD R3, R4, R5
        17 => "1000" & o"0" & o"3" & "001100",    -- SW R3, 12(R0)
    
         -- arr[5] = (B AND 7) + 3
        18 => "0101" & o"2" & o"3" & "000111", -- ANDI R3, R2, 7
        19 => "0100" & o"3" & o"3" & "000011", -- ADDI R3, R3, 3
        20 => "1000" & o"0" & o"3" & "001110", -- SW R3, 14(R0)
    
        21 => halt_word,
        others => halt_word
    );
    
    constant program2_rom: instruction_array := (
        -- Initialization
         0 => "0100" & o"0" & o"1" & "001000", -- ADDI R1, R0, 8
         1 => "1000" & o"0" & o"1" & "000000", -- SW R1, 0(R0)
         2 => "1000" & o"0" & o"0" & "000010", -- SW R0, 2(R0)
         3 => "0100" & o"0" & o"4" & "000001", -- ADDI R4, R0, 1
         4 => "1000" & o"0" & o"4" & "000100", -- SW R4, 4(R0)
         5 => "0000" & o"1" & o"0" & o"1" & o"6", -- SLL R1, R1
         6 => "0100" & o"0" & o"3" & "000100", -- ADDI R3, R0, 4
    
        -- Fibonacci loop
         7 => "0000" & o"3" & o"1" & o"6" & o"5", -- SLT R6, R3, R1
         8 => "0010" & o"6" & o"0" & "000110",    -- BEQ to slot 15
         9 => "0111" & o"3" & o"4" & "111110",    -- LW R4, -2(R3)
        10 => "0111" & o"3" & o"5" & "000000",    -- LW R5, 0(R3)
        11 => "0000" & o"4" & o"5" & o"6" & o"0", -- ADD R6, R4, R5
        12 => "1000" & o"3" & o"6" & "000010",    -- SW R6, 2(R3)
        13 => "0100" & o"3" & o"3" & "000010",    -- ADDI R3, R3, 2
        14 => "1001" & "11111000" & "0000",      -- J to slot 7
    
        -- Initialize multiplication
        15 => "0111" & o"0" & o"1" & "010000", -- LW R1, 16(R0)
        16 => "0100" & o"0" & o"2" & "001011", -- ADDI R2, R0, 11
        17 => "0100" & o"0" & o"3" & "000000", -- ADDI R3, R0, 0
    
        -- Multiplication loop
        18 => "0010" & o"2" & o"0" & "000110", -- BEQ to slot 25
        19 => "0101" & o"2" & o"4" & "000001", -- ANDI R4, R2, 1
        20 => "0010" & o"4" & o"0" & "000001", -- BEQ to slot 22
        21 => "0000" & o"3" & o"1" & o"3" & o"0", -- ADD R3, R3, R1
        22 => "0000" & o"1" & o"0" & o"1" & o"6", -- SLL R1, R1
        23 => "0000" & o"2" & o"0" & o"2" & o"7", -- SRL R2, R2
        24 => "1001" & "11111001" & "0000",    -- J to slot 18
    
        -- Store result
        25 => "1000" & o"0" & o"3" & "010010", -- SW R3, 18(R0)
        26 => halt_word,
        others => halt_word
    );
    
    constant program3_rom: instruction_array := (
        -- Initialize array: 9, 3, 14, 1, 7, 5
         0 => "0100" & o"0" & o"1" & "001001", -- ADDI R1, R0, 9
         1 => "1000" & o"0" & o"1" & "000000", -- SW R1, 0(R0)
    
         2 => "0100" & o"0" & o"1" & "000011", -- ADDI R1, R0, 3
         3 => "1000" & o"0" & o"1" & "000010", -- SW R1, 2(R0)
    
         4 => "0100" & o"0" & o"1" & "001110", -- ADDI R1, R0, 14
         5 => "1000" & o"0" & o"1" & "000100", -- SW R1, 4(R0)
    
         6 => "0100" & o"0" & o"1" & "000001", -- ADDI R1, R0, 1
         7 => "1000" & o"0" & o"1" & "000110", -- SW R1, 6(R0)
    
         8 => "0100" & o"0" & o"1" & "000111", -- ADDI R1, R0, 7
         9 => "1000" & o"0" & o"1" & "001000", -- SW R1, 8(R0)
    
        10 => "0100" & o"0" & o"1" & "000101", -- ADDI R1, R0, 5
        11 => "1000" & o"0" & o"1" & "001010", -- SW R1, 10(R0)
    
        -- Initial upper address limit
        12 => "0100" & o"0" & o"1" & "001010", -- ADDI R1, R0, 10
    
        -- Outer loop
        13 => "0010" & o"1" & o"0" & "001100", -- BEQ to slot 26
        14 => "0100" & o"0" & o"2" & "000000", -- ADDI R2, R0, 0
    
        -- Read adjacent elements
        15 => "0111" & o"2" & o"3" & "000000", -- LW R3, 0(R2)
        16 => "0111" & o"2" & o"4" & "000010", -- LW R4, 2(R2)
    
        -- Compare right element with left element
        17 => "0000" & o"4" & o"3" & o"5" & o"5", -- SLT R5, R4, R3
        18 => "0010" & o"5" & o"0" & "000010",    -- BEQ to slot 21
    
        -- Swap if necessary
        19 => "1000" & o"2" & o"4" & "000000", -- SW R4, 0(R2)
        20 => "1000" & o"2" & o"3" & "000010", -- SW R3, 2(R2)
    
        -- Increment and check inner loop
        21 => "0100" & o"2" & o"2" & "000010", -- ADDI R2, R2, 2
        22 => "0010" & o"2" & o"1" & "000001", -- BEQ to slot 24
        23 => "1001" & "11110111" & "0000",    -- J to slot 15
    
        -- End of current pass
        24 => "0100" & o"1" & o"1" & "111110", -- ADDI R1, R1, -2
        25 => "1001" & "11110011" & "0000",    -- J to slot 13
    
        26 => halt_word,
        others => halt_word
    );
    
    function select_rom(sel: natural) return instruction_array is
    begin
        case sel is
            when 1 => return program1_rom;
            when 2 => return program2_rom;
            when 3 => return program3_rom;
            when others => return program_rom;
        end case;
    end function;
    
    constant selected_rom: instruction_array :=
        select_rom(program_select);

begin
    instruction <= program_rom(to_integer(unsigned(read_address(7 downto 1))))
        when read_address(0) = '0'
        else halt_word;

end rtl;
