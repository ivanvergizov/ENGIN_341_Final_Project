library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity program_counter is
    port(
        clk: in std_logic;
        reset: in std_logic;
        next_pc: in std_logic_vector(7 downto 0);
        pc_write: in std_logic;
        pc: out std_logic_vector(7 downto 0)
    );
end program_counter;

architecture rtl of program_counter is

begin

    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                pc <= (others => '0');
            elsif pc_write = '1' then
                pc <= next_pc;
            end if;
        end if;
    end process;
end rtl;
