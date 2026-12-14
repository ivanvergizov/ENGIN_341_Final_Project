library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity datapath_registers is
    port(
        clk: in std_logic;
        sr1d, sr2d: in std_logic_vector(15 downto 0);
        a, b: out std_logic_vector(15 downto 0);
        cpu_enable: in std_logic := '1'
    );
end datapath_registers;

architecture rtl of datapath_registers is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if cpu_enable = '1' then
                a <= sr1d;
                b <= sr2d;
            end if;
        end if;
    end process;
end rtl;