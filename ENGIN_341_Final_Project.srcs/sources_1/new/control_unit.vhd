library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity control_unit is
    port(
        clk, reset: in std_logic;
        opcode: in std_logic_vector(3 downto 0);
        fn: in std_logic_vector(2 downto 0);
        zero: in std_logic;
        mem_write, alu_or_mem: out std_logic;
        ir_write, alu_out_write, reg_w, pc_write: out std_logic;
        dr_select, ext_select, reg_or_imm: out std_logic;
        alu_op: out std_logic_vector(2 downto 0);
        pc_select: out std_logic_vector(1 downto 0);
        halted: out std_logic
    );
end control_unit;

architecture rtl of control_unit is
    type state_type is (s0, s1, s2, s3, s12);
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

    with opcode select
        ext_select <= '1' when "0100" | "0111" | "1000",
                      '0' when others;

    with opcode select
        reg_or_imm <= '1' when "0100" | "0101" | "0110" | "0111" | "1000",
                      '0' when others;

    with opcode select
        alu_op <= fn when "0000",
                  "001" when "0010" | "0011",
                  "010" when "0101",
                  "011" when "0110",
                  "000" when others;

    process(state, opcode, zero, reset)
    begin
        next_state <= state;
        ir_write <= '0';
        alu_out_write <= '0';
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
                    next_state <= s1;

                when s1 =>
                    next_state <= s2;

                when s2 =>
                    case opcode is
                        when "0000" | "0100" | "0101" | "0110" | "0111" | "1000" =>
                            alu_out_write <= '1';
                        when others =>
                            null;
                    end case;
                    next_state <= s3;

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

                        when "0010" | "0011" => -- BEQ or BNE
                            if (opcode = "0010" and zero = '1')
                                or (opcode = "0011" and zero = '0') then
                                pc_select <= "10";
                            end if;

                        when "0001" => -- JR
                            pc_select <= "11";

                        when "1001" => -- J
                            pc_select <= "00";

                        when others => -- HALT or unusused
                            pc_write <= '0';
                            next_state <= s12;
                    end case;

                when s12 =>
                    halted <= '1';
            end case;
        end if;
    end process;
end rtl;