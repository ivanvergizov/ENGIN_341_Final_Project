library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_datapath_registers is
end tb_datapath_registers;

architecture sim of tb_datapath_registers is
    signal clk: std_logic := '0';
    signal sr1d, sr2d: std_logic_vector(15 downto 0) := (others => '0');
    signal a, b: std_logic_vector(15 downto 0);
begin
    datapath_registers_test: entity work.datapath_registers
        port map(
            clk => clk,
            sr1d => sr1d,
            sr2d => sr2d,
            a => a,
            b => b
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
        sr1d <= x"0005";
        sr2d <= x"000C";
        tick;

        assert a = x"0005" and b = x"000C"
            report "A and B should capture the register values"
            severity failure;

        sr1d <= x"0009";
        sr2d <= x"0001";
        wait for 1 ns;

        assert a = x"0005" and b = x"000C"
            report "A and B changed before the rising edge"
            severity failure;

        tick;

        assert a = x"0009" and b = x"0001"
            report "A and B should capture again on the next rising edge"
            severity failure;

        report "Pass: datapath registers" severity note;
        wait;
    end process;
end sim;