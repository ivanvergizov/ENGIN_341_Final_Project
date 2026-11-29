
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_register_file is
end entity;

architecture sim of tb_register_file is
    signal clk: std_logic := '0';
    signal reset: std_logic := '0';
    signal reg_w: std_logic := '0';
    signal sr1: std_logic_vector(2 downto 0) := "000";
    signal sr2: std_logic_vector(2 downto 0) := "000";
    signal dr: std_logic_vector(2 downto 0) := "000";
    signal write_data: std_logic_vector(15 downto 0) := (others => '0');
    signal sr1d: std_logic_vector(15 downto 0);
    signal sr2d: std_logic_vector(15 downto 0);
    
begin
    register_test: entity work.register_file
        port map (
            clk => clk,
            reset => reset,
            sr1 => sr1,
            sr2 => sr2,
            dr => dr,
            write_data => write_data,
            reg_w => reg_w,
            sr1d => sr1d,
            sr2d => sr2d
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
        reset <= '0';
        
        dr <= "001";
        write_data <= (12 downto 0 => '0') & "010";
        reg_w <= '1';
        tick;
        
        sr1 <= "001";
        sr2 <= "010";
        wait for 1 ns;
        assert sr1d = (12 downto 0 => '0') & "010" report "r1 should contain 2" severity failure;
        assert sr2d = (15 downto 0 => '0') report "r2 should contain 0" severity failure;
        
        reg_w <= '0';
        write_data <= (12 downto 0 => '0') & "011";
        tick;
        assert sr1d = (12 downto 0 => '0') & "010" report "r1 changed with reg_w off" severity failure;
        
        report "PASS: register file";
        wait;
    end process;

end sim;