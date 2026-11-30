library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_instruction_fetch is
end tb_instruction_fetch;

architecture sim of tb_instruction_fetch is
    constant instr1: std_logic_vector(15 downto 0) :=
        x"4" & o"0" & o"1" & "000101"; -- ADDI R1, R0, 5
    constant instr2: std_logic_vector(15 downto 0) :=
        x"4" & o"0" & o"2" & "001100"; -- ADDI R2, R0, 12

    signal clk: std_logic := '0';
    signal reset: std_logic := '0';
    signal next_pc: std_logic_vector(7 downto 0) := x"00";
    signal pc_write: std_logic := '0';
    signal ir_write: std_logic := '0';
    signal pc: std_logic_vector(7 downto 0);
    signal ir: std_logic_vector(15 downto 0);
begin
    instruction_fetch_test: entity work.instruction_fetch
        port map(
            clk => clk,
            reset => reset,
            next_pc => next_pc,
            pc_write => pc_write,
            ir_write => ir_write,
            pc => pc,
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
        reset <= '1';
        tick;
        assert pc = x"00"
            report "reset should set pc to address 0" severity failure;

        reset <= '0';
        ir_write <= '1';
        tick;
        assert pc = x"00" and ir = instr1
            report "fetch should capture the instruction at address 0"
            severity failure;

        ir_write <= '0';
        next_pc <= x"02";
        pc_write <= '1';
        tick;
        assert pc = x"02" and ir = instr1
            report "pc should advance while ir stays the same" severity failure;

        pc_write <= '0';
        ir_write <= '1';
        tick;
        assert pc = x"02" and ir = instr2
            report "fetch should capture the instruction at address 2"
            severity failure;

        report "Pass: instruction fetch" severity note;
        wait;
    end process;
end sim;