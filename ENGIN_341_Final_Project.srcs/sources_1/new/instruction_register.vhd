library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_register is
    Port(
        clk: in std_logic;
        instruction: in std_logic_vector(15 downto 0);
        ir_write: in std_logic;
        ir: out std_logic_vector(15 downto 0)
    );
end instruction_register;

architecture rtl of instruction_register is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if ir_write = '1' then
                ir <= instruction;
            end if;
        end if;
    end process;
end rtl;
