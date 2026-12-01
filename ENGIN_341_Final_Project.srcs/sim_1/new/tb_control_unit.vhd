library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_control_unit is
end tb_control_unit;

architecture sim of tb_control_unit is
    signal clk: std_logic := '0';
    signal reset: std_logic := '1';
    signal opcode: std_logic_vector(3 downto 0) := "0000";
    signal fn: std_logic_vector(2 downto 0) := "000";
    signal ir_write, alu_out_write, reg_w, pc_write: std_logic;
    signal dr_select, ext_select, reg_or_imm: std_logic;
    signal alu_op: std_logic_vector(2 downto 0);
    signal pc_select: std_logic_vector(1 downto 0);
    signal halted: std_logic;
begin
    control_unit_test: entity work.control_unit
        port map(
            clk => clk,
            reset => reset,
            opcode => opcode,
            fn => fn,
            zero => '0',
            mem_write => open,
            alu_or_mem => open,
            ir_write => ir_write,
            alu_out_write => alu_out_write,
            reg_w => reg_w,
            pc_write => pc_write,
            dr_select => dr_select,
            ext_select => ext_select,
            reg_or_imm => reg_or_imm,
            alu_op => alu_op,
            pc_select => pc_select,
            halted => halted
        );

    process
        procedure tick is
        begin
            wait for 5 ns;
            clk <= not clk;
            wait for 5 ns;
            clk <= not clk;
        end procedure;

        procedure check_writes(
            state_name: in string;
            expected: in std_logic_vector(3 downto 0)
        ) is
        begin
            assert (ir_write & alu_out_write & reg_w & pc_write) = expected
                report state_name & " has the wrong write enables" severity failure;
        end procedure;
    begin
        tick;
        reset <= '0';
        wait for 1 ns;
        check_writes("S0 fetch", "1000");

        tick; -- S1
        opcode <= "0100"; -- ADDI
        check_writes("S1 decode", "0000");

        tick; -- S2
        check_writes("S2 execute ADDI", "0100");
        assert alu_op = "000" and reg_or_imm = '1' and ext_select = '1'
            report "ADDI should use a signed immediate" severity failure;

        tick; -- S3
        check_writes("S3 finish ADDI", "0011");
        assert dr_select = '0' and pc_select = "01"
            report "ADDI should write its I-type destination and advance PC"
            severity failure;

        tick; -- S0
        check_writes("Next S0 fetch", "1000");
        tick; -- S1
        opcode <= "0000";
        fn <= "001"; -- SUB

        tick; -- S2
        check_writes("S2 execute SUB", "0100");
        assert alu_op = "001" and reg_or_imm = '0' and dr_select = '1'
            report "SUB should use fn and the R-type register fields" severity failure;

        tick; -- S3
        check_writes("S3 finish SUB", "0011");
        tick; -- S0
        tick; -- S1
        opcode <= "1010"; -- HALT

        tick; -- S2
        check_writes("S2 execute HALT", "0000");
        tick; -- S3
        check_writes("S3 finish HALT", "0000");
        tick; -- S12
        assert halted = '1' report "HALT should reach S12" severity failure;
        check_writes("S12 halted", "0000");

        tick;
        assert halted = '1' report "HALT should hold until reset" severity failure;
        check_writes("S12 hold", "0000");

        reset <= '1';
        tick;
        reset <= '0';
        wait for 1 ns;
        assert halted = '0' report "Reset should clear halted" severity failure;
        check_writes("S0 after reset", "1000");

        report "Pass: four-stage control unit" severity note;
        wait;
    end process;
end sim;