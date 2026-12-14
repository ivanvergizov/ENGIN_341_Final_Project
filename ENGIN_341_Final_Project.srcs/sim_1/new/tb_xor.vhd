library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Exercise an encoded XOR through decode, execution and register writeback.
-- This short program replaces the ROM only in this simulation.
entity tb_xor is
end tb_xor;

architecture sim of tb_xor is
    signal clk: std_logic := '0';
    signal reset: std_logic := '1';

    signal pc, next_pc, off8: std_logic_vector(7 downto 0);
    signal instruction, ir: std_logic_vector(15 downto 0);
    signal opcode: std_logic_vector(3 downto 0);
    signal sr1, sr2, dr, alu_op: std_logic_vector(2 downto 0);
    signal imm6: std_logic_vector(5 downto 0);
    signal pc_select: std_logic_vector(1 downto 0);
    signal sr1d, sr2d, a, b, imm16, alu_b, alu_out: std_logic_vector(15 downto 0);
    signal ir_write, reg_w, pc_write, mem_write, alu_or_mem: std_logic;
    signal dr_select, ext_select, reg_or_imm, equal, halted: std_logic;
    signal datapath_enable: std_logic;
begin
    with pc select instruction <=
        "0100" & o"0" & o"1" & "000101" when x"00", -- ADDI R1, R0, 5
        "0100" & o"0" & o"2" & "001100" when x"02", -- ADDI R2, R0, 12
        "0000" & o"1" & o"2" & o"3" & o"4" when x"04", -- XOR R3, R1, R2
        "0000" & o"3" & o"2" & o"4" & o"4" when x"06", -- XOR R4, R3, R2
        x"A000" when others; -- HALT

    alu_b <= imm16 when reg_or_imm = '1' else b;
    datapath_enable <= not reset and not halted;

    pc_unit: entity work.program_counter
        port map(clk => clk, reset => reset, pc_write => pc_write,
                 next_pc => next_pc, pc => pc);

    ir_unit: entity work.instruction_register
        port map(clk => clk, ir_write => ir_write, instruction => instruction, ir => ir);

    decoder: entity work.instruction_decoder
        port map(ir => ir, sr1 => sr1, sr2 => sr2, dr => dr, imm6 => imm6,
                 off8 => off8, opcode => opcode, imm16 => imm16,
                 dr_select => dr_select, ext_select => ext_select);

    controller: entity work.control_unit
        port map(clk => clk, reset => reset, opcode => opcode,
                 fetch_opcode => instruction(15 downto 12), fn => ir(2 downto 0),
                 equal => equal, mem_write => mem_write, alu_or_mem => alu_or_mem,
                 ir_write => ir_write, reg_w => reg_w, pc_write => pc_write,
                 dr_select => dr_select, ext_select => ext_select,
                 reg_or_imm => reg_or_imm, alu_op => alu_op,
                 pc_select => pc_select, halted => halted, cpu_enable => '1');

    registers: entity work.register_file
        port map(clk => clk, reset => reset, sr1 => sr1, sr2 => sr2, dr => dr,
                 write_data => alu_out, reg_w => reg_w, sr1d => sr1d, sr2d => sr2d);

    datapath: entity work.datapath_registers
        port map(clk => clk, sr1d => sr1d, sr2d => sr2d, a => a, b => b,
                 cpu_enable => datapath_enable);

    alu_unit: entity work.alu
        port map(a => a, b => alu_b, alu_op => alu_op, alu_out => alu_out,
                 equal => equal);

    pc_logic: entity work.next_pc_logic
        port map(pc => pc, pc_select => pc_select, imm6 => imm6,
                 off8 => off8, sr1d => sr1d, next_pc => next_pc);

    process
        procedure tick is
        begin
            wait for 5 ns;
            clk <= '1';
            wait for 5 ns;
            clk <= '0';
        end procedure;

        procedure check_write(destination: std_logic_vector(2 downto 0);
                              expected: std_logic_vector(15 downto 0)) is
        begin
            assert reg_w = '1' and dr = destination and alu_out = expected
                report "Wrong register write or ALU result" severity failure;
            assert alu_or_mem = '1' and pc_write = '1' and pc_select = "01"
                report "Wrong writeback or next PC selection" severity failure;
        end procedure;
    begin
        tick;
        reset <= '0';
        wait for 1 ns;

        for cycle in 1 to 17 loop
            assert mem_write = '0' and halted = '0'
                report "Unexpected store or early HALT" severity failure;
            case cycle is
                when 4 => check_write(o"1", x"0005");
                when 8 => check_write(o"2", x"000C");
                when 12 | 16 =>
                    assert opcode = "0000" and alu_op = "100"
                        and dr_select = '1' and reg_or_imm = '0'
                        report "XOR decode failed" severity failure;
                    if cycle = 12 then
                        check_write(o"3", x"0009");
                    else
                        assert a = x"0009" and b = x"000C"
                            report "XOR did not read back R3 and R2" severity failure;
                        check_write(o"4", x"0005");
                    end if;
                when others =>
                    assert reg_w = '0' and pc_write = '0'
                        report "Write outside S3" severity failure;
            end case;
            tick;
        end loop;

        assert halted = '1' and pc = x"08" and ir = x"A000"
            report "Expected HALT at byte 8 after 17 cycles" severity failure;
        tick;
        assert halted = '1' and pc = x"08" and reg_w = '0'
            and mem_write = '0' and pc_write = '0' and ir_write = '0'
            report "HALT did not hold" severity failure;
        report "PASS: XOR decode, writeback and readback (17 cycles)" severity note;
        wait;
    end process;
end sim;
