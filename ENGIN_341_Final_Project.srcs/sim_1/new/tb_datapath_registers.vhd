library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_datapath_registers is
end tb_datapath_registers;

architecture sim of tb_datapath_registers is
    signal clk: std_logic := '0';
    signal alu_out_write: std_logic := '0';
    signal sr1d, sr2d, alu_out: std_logic_vector(15 downto 0) := (others => '0');
    signal a, b, alu_out_saved: std_logic_vector(15 downto 0);
begin
    datapath_registers_test: entity work.datapath_registers
        port map(
            clk => clk,
            alu_out_write => alu_out_write,
            sr1d => sr1d,
            sr2d => sr2d,
            alu_out => alu_out,
            a => a,
            b => b,
            alu_out_saved => alu_out_saved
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
        alu_out <= x"0011";
        alu_out_write <= '1';
        tick;
        assert a = x"0005" and b = x"000C"
            report "a aand B should capture the register values" severity failure;
        assert alu_out_saved = x"0011"
            report "alu_out_saved should capture the alu result" severity failure;

        sr1d <= x"0009";
        sr2d <= x"0001";
        alu_out <= x"0012";
        alu_out_write <= '0';
        wait for 1 ns;
        assert a = x"0005" and b = x"000C"
            report "A and B changed before the rising edge" severity failure;

        tick;
        assert a = x"0009" and b = x"0001"
            report "A and B should capture again on the next rising edge" severity failure;
        assert alu_out_saved = x"0011"
            report "alu_out_saved should hold when alu_out_write is low" severity failure;

        alu_out_write <= '1';
        tick;
        assert alu_out_saved = x"0012"
            report "alu_out_saved should capture when writes are enabled again" severity failure;

        report "Pass: datapath_registers" severity note;
        wait;
    end process;
end sim;