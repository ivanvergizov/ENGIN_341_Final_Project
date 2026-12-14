library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity cpu is
    generic(
        program_select: natural range 0 to 3 := 0
    );
    port(
        clk, reset: in std_logic;
        halted: out std_logic;
        pc_debug: out std_logic_vector(7 downto 0);
        reg_w_debug: out std_logic;
        dr_debug: out std_logic_vector(2 downto 0);
        write_data_debug: out std_logic_vector(15 downto 0);
        view_address: in std_logic_vector(7 downto 0);
        view_data: out std_logic_vector(15 downto 0);
        program_number: in natural range 0 to 3 := program_select;
        cpu_enable: in std_logic := '1';
        last_write_address: out std_logic_vector(7 downto 0);
        last_write_data: out std_logic_vector(15 downto 0)
    );
end cpu;

architecture rtl of cpu is
    signal pc, next_pc, off8: std_logic_vector(7 downto 0);
    signal ir: std_logic_vector(15 downto 0);
    signal fetch_opcode, opcode: std_logic_vector(3 downto 0);
    signal sr1, sr2, dr, alu_op: std_logic_vector(2 downto 0);
    signal imm6: std_logic_vector(5 downto 0);
    signal pc_select: std_logic_vector(1 downto 0);

    signal ir_write, pc_write, reg_w: std_logic;
    signal dr_select, ext_select, reg_or_imm: std_logic;

    signal sr1d, sr2d, imm16: std_logic_vector(15 downto 0);
    signal a, b, alu_b: std_logic_vector(15 downto 0);
    signal alu_out, write_data: std_logic_vector(15 downto 0);
    
    signal equal, mem_write, alu_or_mem: std_logic;
    signal read_data: std_logic_vector(15 downto 0);
    
    signal halted_i, datapath_enable: std_logic;

begin
    alu_b <= imm16 when reg_or_imm = '1' else b;
    write_data <= alu_out when alu_or_mem = '1' else read_data;

    pc_debug <= pc;
    reg_w_debug <= reg_w;
    dr_debug <= dr;
    write_data_debug <= write_data;
    
    halted <= halted_i;

    datapath_enable <= cpu_enable and not halted_i and not reset;
    
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                last_write_address <= (others => '0');
                last_write_data <= (others => '0');
    
            elsif mem_write = '1' and alu_out(0) = '0' then
                last_write_address <= alu_out(7 downto 0);
                last_write_data <= b;
            end if;
        end if;
    end process;

    fetch_unit: entity work.instruction_fetch
        generic map(
            program_select => program_select
        )
        port map(
            clk => clk,
            reset => reset,
            pc_write => pc_write,
            next_pc => next_pc,
            pc => pc,
            ir_write => ir_write,
            ir => ir,
            fetch_opcode => fetch_opcode,
            program_number => program_number
        );

    decoder_unit: entity work.instruction_decoder
        port map(
            ir => ir,
            sr1 => sr1,
            sr2 => sr2,
            dr => dr,
            imm6 => imm6,
            off8 => off8,
            opcode => opcode,
            imm16 => imm16,
            dr_select => dr_select,
            ext_select => ext_select
        );

    controller: entity work.control_unit
        port map(
            clk => clk,
            reset => reset,
            opcode => opcode,
            fn => ir(2 downto 0),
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
            halted => halted_i,
            cpu_enable => cpu_enable,
            fetch_opcode => fetch_opcode
        );

    registers: entity work.register_file
        port map(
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

    datapath: entity work.datapath_registers
        port map(
            clk => clk,
            sr1d => sr1d,
            sr2d => sr2d,
            a => a,
            b => b,
            cpu_enable => datapath_enable
        );

    alu_unit: entity work.alu
        port map(
            a => a,
            b => alu_b,
            alu_op => alu_op,
            alu_out => alu_out,
            equal => equal
        );
        
    data_memory_unit: entity work.data_memory
        port map(
            clk => clk,
            address => alu_out(7 downto 0),
            write_data => b,
            read_data => read_data,
            mem_write => mem_write,
            view_address => view_address,
            view_data => view_data
        );

    next_pc_unit: entity work.next_pc_logic
        port map(
            pc => pc,
            pc_select => pc_select,
            imm6 => imm6,
            off8 => off8,
            sr1d => sr1d,
            next_pc => next_pc
        );
end rtl;