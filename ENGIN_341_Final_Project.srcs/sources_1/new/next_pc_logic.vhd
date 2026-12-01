library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity next_pc_logic is
    port(
        pc: in std_logic_vector(7 downto 1);
        pc_select: in std_logic_vector(1 downto 0);
        imm6: in std_logic_vector(5 downto 0);
        off8: in std_logic_vector(7 downto 0);
        sr1d: in std_logic_vector(15 downto 0);
        next_pc: out std_logic_vector(7 downto 0)
    );
end next_pc_logic;

architecture rtl of next_pc_logic is
    signal pc_plus_2, branch_target, jump_target: signed(9 downto 0);
begin
    pc_plus_2 <= signed("00" & pc) + 2;
    branch_target <= pc_plus_2 + shift_left(resize(signed(imm6), 10), 1);
    jump_target <= pc_plus_2 + shift_left(resize(signed(off8), 10), 1);

    with pc_select select
        next_pc <= std_logic_vector(jump_target(7 downto 0)) when "00",
                   std_logic_vector(pc_plus_2(7 downto 0)) when "01",
                   std_logic_vector(branch_target(7 downto 0)) when "10",
                   sr1d(7 downto 0) when "11",
                   pc when others;
end rtl;
