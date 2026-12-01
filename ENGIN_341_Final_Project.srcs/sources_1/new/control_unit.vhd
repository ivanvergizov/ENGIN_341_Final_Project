library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity control_unit is
    port(
        clk, reset: in std_logic;
        opcode: in std_logic_vector(3 downto 0);
        fn: in std_logic_vector(2 downto 0);
        ir_write, alu_out_write, reg_w, pc_write: out std_logic;
        dr_select, ext_select, reg_or_imm: out std_logic;
        alu_op: out std_logic_vector(2 downto 0);
        pc_select: out std_logic_vector(1 downto 0);
        halted: out std_logic
    );
end control_unit;

architecture rtl of control_unit is
    type state_type is (s0, s1, s2, s3, s4, s12);
    signal state, next_state: state_type;
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                state <= s0;
            else
                state <= next_state;
            end if;
        end if;
    end process;

    dr_select <= '1' when opcode = "0000" else '0';
    ext_select <= '1' when opcode = "0100" else '0';
    reg_or_imm <= '1' when opcode = "0100" else '0';
    alu_op <= fn when opcode = "0000" else "000";
    pc_select <= "01";

    process(state, opcode, reset)
    begin
        next_state <= state;
        ir_write <= '0';
        alu_out_write <= '0';
        reg_w <= '0';
        pc_write <= '0';
        halted <= '0';

        if reset = '0' then
            case state is
                when s0 =>
                    ir_write <= '1';
                    next_state <= s1;

                when s1 =>
                    case opcode is
                        when "0000" | "0100" =>
                            next_state <= s2;
                        when others =>
                            next_state <= s12;
                    end case;

                when s2 =>
                    alu_out_write <= '1';
                    next_state <= s3;

                when s3 =>
                    reg_w <= '1';
                    next_state <= s4;

                when s4 =>
                    pc_write <= '1';
                    next_state <= s0;

                when s12 =>
                    halted <= '1';
            end case;
        end if;
    end process;
end rtl;