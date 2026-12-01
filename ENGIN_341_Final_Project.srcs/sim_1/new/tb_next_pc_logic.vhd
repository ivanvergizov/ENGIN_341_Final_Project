library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_next_pc_logic is

end tb_next_pc_logic;

architecture sim of tb_next_pc_logic is
    signal pc: std_logic_vector(7 downto 0) := x"14";
    signal pc_select: std_logic_vector(1 downto 0) := "01";
    signal imm6: std_logic_vector(5 downto 0) := "111110";
    signal off8: std_logic_vector(7 downto 0) := "00000100";
    signal sr1d: std_logic_vector(15 downto 0) := x"002A";
    signal next_pc: std_logic_vector(7 downto 0);
begin
    next_pc_logic_test: entity work.next_pc_logic
        port map(
            pc => pc,
            pc_select => pc_select,
            imm6 => imm6,
            off8 => off8,
            sr1d => sr1d,
            next_pc => next_pc
        );

    process
    begin
        wait for 1 ns;
        assert next_pc = x"16"
            report "pc should be 22" severity failure;

        pc_select <= "10";
        wait for 1 ns;
        assert next_pc = x"12"
            report "branch should be 18" severity failure;

        pc_select <= "00";
        wait for 1 ns;
        assert next_pc = x"1E"
            report "J target should be 30" severity failure;

        pc_select <= "11";
        wait for 1 ns;
        assert next_pc = x"2A"
            report "JR target should be last 8bits of sr1d" severity failure;

        pc <= x"FE";
        pc_select <= "01";
        wait for 1 ns;
        assert next_pc = x"00"
            report "pc should wrap from 254 to 0" severity failure;

        report "Pass: next PC logic" severity note;
        wait;
    end process;
end sim;
