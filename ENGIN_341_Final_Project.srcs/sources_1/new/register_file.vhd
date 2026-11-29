library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity register_file is
    port(
        clk: in std_logic;
        reset: in std_logic;
        sr1: in std_logic_vector(2 downto 0);
        sr2: in std_logic_vector(2 downto 0);
        dr: in std_logic_vector(2 downto 0);
        write_data: in std_logic_vector(15 downto 0);
        reg_w: in std_logic;
        sr1d: out std_logic_vector(15 downto 0);
        sr2d: out std_logic_vector(15 downto 0)
        );
end register_file;

architecture rtl of register_file is
    type register_array is array (0 to 7) of std_logic_vector(15 downto 0);
    signal registers: register_array;

begin
    sr1d <= registers(to_integer(unsigned(sr1)));
    sr2d <= registers(to_integer(unsigned(sr2)));

    process (clk)
    begin
        if rising_edge(clk) then
            if reset = '1' then
                registers <= (others => (others => '0'));
            elsif reg_w = '1' then
                registers(to_integer(unsigned(dr))) <= write_data;
            end if;
        end if;
    end process;

end rtl;
