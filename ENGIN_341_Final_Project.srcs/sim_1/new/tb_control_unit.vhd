library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_control_unit is
end tb_control_unit;

architecture sim of tb_control_unit is
    signal clk: std_logic := '0';
    signal reset: std_logic := '1';
    signal opcode, fetch_opcode: std_logic_vector(3 downto 0) := "0000";
    signal fn: std_logic_vector(2 downto 0) := "000";
    signal equal: std_logic := '0';

    signal ir_write, mem_write, reg_w, pc_write: std_logic;
    signal dr_select, ext_select, reg_or_imm: std_logic;
    signal alu_or_mem: std_logic;
    signal alu_op: std_logic_vector(2 downto 0);
    signal pc_select: std_logic_vector(1 downto 0);
    signal halted: std_logic;

begin
    control_unit_test: entity work.control_unit
        port map(
            clk => clk,
            reset => reset,
            opcode => opcode,
            fetch_opcode => fetch_opcode,
            fn => fn,
            equal => equal,
            mem_write => mem_write,
            alu_or_mem => alu_or_mem,
            ir_write => ir_write,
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
            assert (ir_write & mem_write & reg_w & pc_write) = expected
                report state_name & " has the wrong write enables"
                severity failure;
        end procedure;

        procedure fetch(
            op_value: in std_logic_vector(3 downto 0)
        ) is
        begin
            fetch_opcode <= op_value;
            wait for 1 ns;
            check_writes("S0 fetch", "1000");

            tick; -- Enter S1
            opcode <= op_value;
            wait for 1 ns;
        end procedure;

        procedure check_branch(
            op_value: in std_logic_vector(3 downto 0);
            equal_value: in std_logic;
            expected_pc_select: in std_logic_vector(1 downto 0)
        ) is
        begin
            fetch(op_value);
            check_writes("S1 branch decode", "0000");

            equal <= equal_value;
            tick; -- S2

            check_writes("S2 branch finish", "0001");

            assert pc_select = expected_pc_select
                report "Branch selected the wrong PC"
                severity failure;

            assert reg_or_imm = '0'
                report "Branch should compare two registers"
                severity failure;

            tick; -- Return directly to S0
            check_writes("S0 after branch", "1000");
        end procedure;

    begin
        tick;
        reset <= '0';
        wait for 1 ns;

        -- ADDI: four cycles
        fetch("0100");
        check_writes("S1 ADDI", "0000");

        tick; -- S2
        check_writes("S2 ADDI", "0000");

        assert alu_op = "000" and reg_or_imm = '1'
            and ext_select = '1'
            report "ADDI should use a signed immediate"
            severity failure;

        tick; -- S3
        check_writes("S3 ADDI", "0011");

        assert dr_select = '0' and pc_select = "01"
            and alu_or_mem = '1'
            report "ADDI should write the ALU result"
            severity failure;

        tick; -- S0

        -- SUB: four cycles
        fn <= "001";
        fetch("0000");

        check_writes("S1 SUB", "0000");
        tick; -- S2
        check_writes("S2 SUB", "0000");

        assert alu_op = "001" and reg_or_imm = '0'
            and dr_select = '1'
            report "SUB should use register operands"
            severity failure;

        tick; -- S3
        check_writes("S3 SUB", "0011");
        tick; -- S0

        -- LW: four cycles
        fetch("0111");
        check_writes("S1 LW", "0000");
        tick; -- S2
        check_writes("S2 LW", "0000");
        tick; -- S3

        check_writes("S3 LW", "0011");

        assert alu_or_mem = '0'
            report "LW should select memory data"
            severity failure;

        tick; -- S0

        -- SW: four cycles
        fetch("1000");
        check_writes("S1 SW", "0000");
        tick; -- S2
        check_writes("S2 SW", "0000");
        tick; -- S3

        check_writes("S3 SW", "0101");
        tick; -- S0

        -- BEQ and BNE: three cycles each
        check_branch("0010", '1', "10"); -- BEQ taken
        check_branch("0010", '0', "01"); -- BEQ not taken
        check_branch("0011", '0', "10"); -- BNE taken
        check_branch("0011", '1', "01"); -- BNE not taken

        -- J: two cycles
        fetch("1001");
        check_writes("S1 J", "0001");

        assert pc_select = "00"
            report "J should select the jump target"
            severity failure;

        tick; -- S0
        check_writes("S0 after J", "1000");

        -- JR: two cycles
        fetch("0001");
        check_writes("S1 JR", "0001");

        assert pc_select = "11"
            report "JR should select the register address"
            severity failure;

        tick; -- S0
        check_writes("S0 after JR", "1000");

        -- HALT: one cycle
        fetch_opcode <= "1010";
        wait for 1 ns;
        check_writes("S0 HALT fetch", "1000");

        tick; -- Directly enter S4
        opcode <= "1010";
        wait for 1 ns;

        assert halted = '1'
            report "HALT should reach S4 in one cycle"
            severity failure;

        check_writes("S4 halted", "0000");

        tick;
        assert halted = '1'
            report "HALT should hold until reset"
            severity failure;
        check_writes("S4 hold", "0000");

        -- Reset while IR still contains HALT
        reset <= '1';
        fetch_opcode <= "0100";
        tick;
        reset <= '0';
        wait for 1 ns;

        assert halted = '0'
            report "Reset should clear halted"
            severity failure;
        check_writes("S0 after reset", "1000");

        -- Old opcode should not cause another HALT
        fetch("0100");

        assert halted = '0'
            report "Old HALT opcode should not halt the CPU after reset"
            severity failure;
        check_writes("S1 after reset", "0000");

        report "Pass: variable-cycle control unit" severity note;
        wait;
    end process;
end sim;