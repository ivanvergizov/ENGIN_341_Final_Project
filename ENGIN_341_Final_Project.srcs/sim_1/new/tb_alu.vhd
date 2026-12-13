library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_alu is

end tb_alu;

architecture sim of tb_alu is
    signal a, b: std_logic_vector(15 downto 0) := (others => '0');
    signal alu_op: std_logic_vector(2 downto 0) := "010";
    signal alu_out: std_logic_vector(15 downto 0);
    signal equal: std_logic;
begin
    alu_test: entity work.alu
        port map(
            a => a,
            b => b,
            alu_op => alu_op,
            alu_out => alu_out,
            equal => equal
        );

    process
        procedure check_alu(
            test_name: in string;
            op_value: in std_logic_vector(2 downto 0);
            a_value, b_value: in std_logic_vector(15 downto 0);
            expected_result: in std_logic_vector(15 downto 0);
            expected_equal: in std_logic
        ) is
        begin
            a <= a_value;
            b <= b_value;
            alu_op <= op_value;
            wait for 1 ns;

            assert alu_out = expected_result
                report test_name & " produced the wrong result" severity failure;
            assert equal = expected_equal
                report test_name & " produced the wrong equal flag" severity failure;
        end procedure;
    begin
        check_alu("ADD", "000", x"0005", x"000C", x"0011", '0');
        check_alu("ADD carry", "000", x"FFFF", x"0001", x"0000", '0');
        check_alu("SUB", "001", x"0005", x"000C", x"FFF9", '0');
        check_alu("AND", "010", x"0005", x"000C", x"0004", '0');
        check_alu("OR", "011", x"0005", x"000C", x"000D", '0');
        check_alu("XOR", "100", x"0005", x"000C", x"0009", '0');
        check_alu("SLT true", "101", x"FFFF", x"0001", x"0001", '0');
        check_alu("SLT false", "101", x"0001", x"FFFF", x"0000", '0');
        check_alu("SLL", "110", x"8001", x"0003", x"0002", '0');
        check_alu("SRL", "111", x"8001", x"0003", x"4000", '0');
        check_alu("Equal inputs", "000", x"0007", x"0007", x"000E", '1');

        report "Pass: ALU" severity note;
        wait;
    end process;
end sim;
