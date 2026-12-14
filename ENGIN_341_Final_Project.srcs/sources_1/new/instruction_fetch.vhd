library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_fetch is
    generic(
        program_select: natural range 0 to 3 := 0
    );
    port(
        clk: in std_logic;
        reset: in std_logic;
        pc_write: in std_logic;
        next_pc: in std_logic_vector(7 downto 0);
        pc: out std_logic_vector(7 downto 0);
        ir_write: in std_logic;
        ir: out std_logic_vector(15 downto 0);
        fetch_opcode: out std_logic_vector(3 downto 0);
        program_number: in natural range 0 to 3 := program_select
    );
end instruction_fetch;

architecture rtl of instruction_fetch is

signal instruction: std_logic_vector(15 downto 0);
signal read_address: std_logic_vector(7 downto 0);

begin

    pc <= read_address;
    fetch_opcode <= instruction(15 downto 12);

    pc_unit: entity work.program_counter
        port map(
        clk => clk,
        reset => reset,
        pc_write => pc_write,
        next_pc => next_pc,
        pc => read_address
        );
        
    ir_unit: entity work.instruction_register
        port map(
            clk => clk,
            instruction => instruction,
            ir_write => ir_write,
            ir => ir
        );
        
    im_unit: entity work.instruction_memory
        generic map(
            program_select => program_select
        )
        port map(
            read_address => read_address,
            instruction => instruction,
            program_number => program_number
        );

end rtl;
