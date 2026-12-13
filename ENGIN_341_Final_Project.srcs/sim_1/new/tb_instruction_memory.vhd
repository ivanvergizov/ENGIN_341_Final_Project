library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_instruction_memory is

end tb_instruction_memory;

architecture sim of tb_instruction_memory is
    signal read_address: std_logic_vector(7 downto 0) := x"00";
    signal instruction: std_logic_vector(15 downto 0);

begin
    instruction_memory_test: entity work.instruction_memory
        port map(
            read_address => read_address,
            instruction => instruction
        );
    
    process
    begin
        wait for 1 ns;
        assert instruction = "0100" & o"0" & o"1" & "111111"
            report "Wrong instruction at addr 0" severity failure;
            
        read_address <= x"02";
        wait for 1 ns;
        assert instruction = "0101" & o"1" & o"2" & "111110"
            report "Wrong instruction at address 2" severity failure;
    
        read_address <= x"0C";
        wait for 1 ns;
        assert instruction = x"A000"
            report "Unused word should contain Halt" severity failure;
    
        read_address <= x"01";
        wait for 1 ns;
        assert instruction = x"A000"
            report "Odd address should return Halt" severity failure;
            
        report "Pass: instruction memory" severity note;
        wait;
    end process;
end sim;
