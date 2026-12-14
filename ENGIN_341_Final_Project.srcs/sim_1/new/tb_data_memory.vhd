library IEEE;
use IEEE.STD_LOGIC_1164.ALL;


entity tb_data_memory is

end tb_data_memory;

architecture sim of tb_data_memory is

    signal clk: std_logic := '0';
    signal address: std_logic_vector(7 downto 0) := (others => '0');
    signal write_data: std_logic_vector(15 downto 0) := (others => '0');
    signal read_data: std_logic_vector(15 downto 0) := (others => '0');
    signal mem_write: std_logic;

begin
    data_memory_test: entity work.data_memory
        port map (
            clk        => clk,
            address    => address,
            write_data => write_data,
            mem_write  => mem_write,
            read_data  => read_data,
            view_address => x"00",
            view_data => open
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
        -- set address to word 1 and 
        address <=(7 downto 3 => '0') & "010";
        mem_write <= '1';
        write_data <= (12 downto 0 => '0') & "001";
        tick;
        
        mem_write <= '0';
        assert read_data = (12 downto 0 => '0') & "001"
            report "Address 2 should contain 1" severity failure;
            
        write_data <= (12 downto 0 => '0') & "011";
        tick;
        
        assert read_data = (12 downto 0 => '0') & "001"
            report "Address 2 should still contain 1" severity failure;
    
        -- odd address should stay 0
        address <=(7 downto 3 => '0') & "011";
        mem_write <= '1';
        tick;
        assert read_data = (15 downto 0 => '0')
            report "Odd address should output 0" severity failure;
        
        mem_write <= '0';
        address <=(7 downto 3 => '0') & "010";
        wait for 1 ns;
        assert read_data = (12 downto 0 => '0') & "001"
                report "Word should not change after odd address is used" severity failure;
    
        report "PASS: data memory" severity note;
        wait;
    end process;

end sim;
