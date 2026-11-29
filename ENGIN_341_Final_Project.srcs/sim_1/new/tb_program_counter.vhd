
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_program_counter is
end tb_program_counter;

architecture sim of tb_program_counter is
    signal clk: std_logic := '0';
    signal reset: std_logic := '0';
    signal next_pc: std_logic_vector(7 downto 0) := (others => '0');
    signal pc_write: std_logic := '0';
    signal pc: std_logic_vector(7 downto 0) := (7 downto 2 => '0') & "10";
begin

    pc_test: entity work.program_counter
        port map(
            clk => clk,
            reset => reset,
            next_pc => next_pc,
            pc_write => pc_write,
            pc => pc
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
        assert pc = (7 downto 0 => '0')
            report "reset should set pc bits to 0" severity failure;
    
        reset <= '0';
        next_pc <= "00000100";
        pc_write <= '1';
        tick;
        assert pc = "00000100"
            report "pc should advance to next on clock when write is on" severity failure;
        
        reset <= '1';
        next_pc <= "00000110";
        tick;
        assert pc = "00000000"
            report "reset should prevent next_pc from being written" severity failure;
            
        reset <= '0';
        tick;
        pc_write <= '0';
        next_pc <= "00001000";
        tick;
        assert pc = "00000110"
            report "write disabled should hold old pc value" severity failure;
        
        report "PASS: program counter" severity note;
        wait;
    end process;

end sim;
