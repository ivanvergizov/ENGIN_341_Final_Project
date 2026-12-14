library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity hex_display is
    generic(
        display_digit_cycles: positive := 125000
    );
    port(
        clk: in std_logic;
        value: in std_logic_vector(7 downto 0);
        seg_out: out std_logic_vector(6 downto 0);
        cathode: out std_logic
    );
end hex_display;

architecture rtl of hex_display is

    signal count: natural range 0 to display_digit_cycles - 1 := 0;
    signal digit_select: std_logic := '0';
    signal digit: std_logic_vector(3 downto 0);

begin

    process(clk)
    begin
        if rising_edge(clk) then
            if count = display_digit_cycles - 1 then
                count <= 0;
                digit_select <= not digit_select;
            else
                count <= count + 1;
            end if;
        end if;
    end process;

    cathode <= digit_select;

    digit <= value(3 downto 0) when digit_select = '0'
        else value(7 downto 4);

    with digit select
        seg_out <= "0111111" when "0000", -- 0
                   "0000110" when "0001", -- 1
                   "1011011" when "0010", -- 2
                   "1001111" when "0011", -- 3
                   "1100110" when "0100", -- 4
                   "1101101" when "0101", -- 5
                   "1111101" when "0110", -- 6
                   "0000111" when "0111", -- 7
                   "1111111" when "1000", -- 8
                   "1101111" when "1001", -- 9
                   "1110111" when "1010", -- A
                   "1111100" when "1011", -- b
                   "0111001" when "1100", -- C
                   "1011110" when "1101", -- d
                   "1111001" when "1110", -- E
                   "1110001" when "1111", -- F
                   "0000000" when others;

end rtl;