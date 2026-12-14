library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button_debounce is
    generic(
        debounce_cycles: positive := 1250000
    );
    port(
        clk: in std_logic;
        button_in: in std_logic;
        button_level: out std_logic;
        pressed: out std_logic
    );
end button_debounce;

architecture rtl of button_debounce is
    signal sync1, sync2: std_logic := '0';
    signal stable_button: std_logic := '0';

    signal count: natural range 0 to debounce_cycles - 1 := 0;

    attribute ASYNC_REG: string;
    attribute ASYNC_REG of sync1, sync2: signal is "TRUE";

begin
    button_level <= stable_button;

    process(clk)
    begin
        if rising_edge(clk) then
            sync1 <= button_in;
            sync2 <= sync1;

            pressed <= '0';

            if sync2 = stable_button then
                count <= 0;

            elsif count = debounce_cycles - 1 then
                count <= 0;
                stable_button <= sync2;

                if sync2 = '1' then
                    pressed <= '1';
                end if;

            else
                count <= count + 1;
            end if;
        end if;
    end process;
end rtl;