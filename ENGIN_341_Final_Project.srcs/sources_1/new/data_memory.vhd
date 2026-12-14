
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;


entity data_memory is

    port(
        clk: in std_logic;
        address: in std_logic_vector(7 downto 0);
        write_data: in std_logic_vector(15 downto 0);
        read_data: out std_logic_vector(15 downto 0);
        mem_write: in std_logic;
        view_address: in std_logic_vector(7 downto 0);
        view_data: out std_logic_vector(15 downto 0)
    );
end data_memory;


architecture rtl of data_memory is

    type word_array is array(0 to 127) of std_logic_vector(15 downto 0);
    signal words: word_array;

begin
    read_data <= words(to_integer(unsigned(address(7 downto 1))))
        when address(0) = '0'
        else (others => '0');
        
    view_data <= words(to_integer(unsigned(view_address(7 downto 1))))
        when view_address(0) = '0'
        else (others => '0');

    process(clk)
    begin
        if rising_edge(clk) then
            if mem_write = '1' and address(0) = '0' then
                words(to_integer(unsigned(address(7 downto 1)))) <= write_data;
            end if;
        end if;
    end process;
end rtl;
