library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_instruction_register is

end tb_instruction_register;

architecture sim of tb_instruction_register is
    constant instr1: std_logic_vector(15 downto 0) := x"4" & o"0" & o"1" & "000101"; -- ADDI R1, R0, 5
    constant instr2: std_logic_vector(15 downto 0) := x"4" & o"0" & o"2" & "001100"; -- ADDI R2, R0, 12

    signal clk: std_logic := '0';
    signal ir_write: std_logic := '0';
    signal instruction: std_logic_vector(15 downto 0) := instr1;
    signal ir: std_logic_vector(15 downto 0);
    
begin
    instruction_register_test: entity work.instruction_register
        port map(
            clk => clk,
            ir_write => ir_write,
            instruction => instruction,
            ir => ir
        );
    process
        procedure tick is
        begin
            wait for 5 ns;
            clk <= not clk;
            wait for 5 ns;
            clk <= not clk;
        end procedure;
    begin
        ir_write <= '1';
        tick;
        assert ir = instr1
            report "instruction was not updated" severity failure;
            
        ir_write <= '0';
        instruction <= instr2;
        tick;
        assert ir = instr1
            report "instruction should hold when write is off" severity failure;
            
        ir_write <= '1';
        wait for 1 ns;
        assert ir = instr1
            report "ir changed before rising edge" severity failure;

        tick;
        assert ir =instr2
            report "ir should show the second instruction" severity failure;

        report "Pass: instruction register" severity note;
        wait;
    end process;
end sim;
