library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity control_unit is
    port(
        clk, reset: in std_logic;
        opcode, fetch_opcode: in std_logic_vector(3 downto 0);
        fn: in std_logic_vector(2 downto 0);
        equal: in std_logic;
        mem_write, alu_or_mem: out std_logic;
        ir_write, reg_w, pc_write: out std_logic;
        dr_select, ext_select, reg_or_imm: out std_logic;
        alu_op: out std_logic_vector(2 downto 0);
        pc_select: out std_logic_vector(1 downto 0);
        halted: out std_logic;
        cpu_enable: in std_logic := '1'
    );
end control_unit;

architecture rtl of control_unit is
    type state_type is (s0, s1, s2, s3, s4);
    signal state, next_state: state_type;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                state <= s0;
            elsif cpu_enable = '1' then
                state <= next_state;
            end if;
        end if;
    end process;

        dr_select <= '1' when opcode = "0000" else '0';

    with opcode select
        ext_select <= '1' when "0100" | "0111" | "1000",
                      '0' when others;

    with opcode select
        reg_or_imm <= '1' when "0100" | "0101" | "0110" | "0111" | "1000",
                      '0' when others;

    with opcode select
        alu_op <= fn when "0000",
                  "010" when "0101",
                  "011" when "0110",
                  "000" when others;

    process(state, opcode, fetch_opcode, equal, reset, cpu_enable)
    begin
        next_state <= state;
        ir_write <= '0';
        reg_w <= '0';
        pc_write <= '0';
        mem_write <= '0';
        alu_or_mem <= '1';
        pc_select <= "01";
        halted <= '0';

        if reset = '0' then
            case state is
                when s0 =>
                    ir_write <= '1';
                    
                    if fetch_opcode = "1010" then 
                        next_state <= s4;
                    else 
                        next_state <= s1;
                    end if;

                when s1 =>
                    next_state <=s2;
                    case opcode is
                        when "0001" => -- JR
                            pc_write <= '1';
                            next_state <=s0;
                            pc_select <= "11";

                        when "1001" => -- J
                            pc_write <= '1';
                            next_state <=s0;
                            pc_select <= "00";
                            
                        when others =>
                            null;
                    end case;
                    
                when s2 =>
                    case opcode is
                        when "0010" | "0011" => -- BEQ or BNE
                            pc_write <= '1';
                            if (opcode = "0010" and equal = '1')
                                or (opcode = "0011" and equal = '0') then
                                pc_select <= "10";
                            end if;
                            next_state <= s0;
                        when others =>
                            next_state <= s3;
                    end case;

                when s3 =>
                    pc_write <= '1';
                    next_state <= s0;

                    case opcode is
                        when "0000" | "0100" | "0101" | "0110" =>
                            reg_w <= '1';

                        when "0111" => -- LW
                            alu_or_mem <= '0';
                            reg_w <= '1';

                        when "1000" => -- SW
                            mem_write <= '1';

                        when others => -- unusused
                            pc_write <= '0';
                            next_state <= s4;
                    end case;

                when s4 =>
                    halted <= '1';
            end case;
        end if;
        if cpu_enable = '0' then
            ir_write <= '0';
            reg_w <= '0';
            pc_write <= '0';
            mem_write <= '0';
        end if;
    end process;
end rtl;