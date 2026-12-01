library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity datapath_registers is
    port(
        clk: in std_logic;
        alu_out_write: in std_logic;
        sr1d, sr2d, alu_out: in std_logic_vector(15 downto 0);
        a, b, alu_out_saved: out std_logic_vector(15 downto 0)
    );
end datapath_registers;

architecture rtl of datapath_registers is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            a <= sr1d;
            b <= sr2d;

            if alu_out_write = '1' then
                alu_out_saved <= alu_out;
            end if;
        end if;
    end process;
end rtl;