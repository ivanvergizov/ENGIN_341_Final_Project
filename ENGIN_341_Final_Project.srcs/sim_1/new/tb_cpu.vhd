library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_cpu is
end tb_cpu;

architecture sim of tb_cpu is
    signal clk: std_logic := '0';
    signal reset: std_logic := '1';
    signal halted: std_logic;
    signal pc_debug: std_logic_vector(7 downto 0);
    signal reg_w_debug: std_logic;
    signal dr_debug: std_logic_vector(2 downto 0);
    signal write_data_debug: std_logic_vector(15 downto 0);
begin
    cpu_test: entity work.cpu
        port map(
            clk => clk,
            reset => reset,
            halted => halted,
            pc_debug => pc_debug,
            reg_w_debug => reg_w_debug,
            dr_debug => dr_debug,
            write_data_debug => write_data_debug,
            view_address => x"00",
            view_data => open,
            last_write_address => open,
            last_write_data => open
        );

    process
        variable writes: natural := 0;
        variable cycles: natural := 0;

        procedure tick is
        begin
            wait for 5 ns;
            clk <= not clk;
            wait for 5 ns;
            clk <= not clk;
        end procedure;
    begin
        tick;
        reset <= '0';
        wait for 1 ns;

        for cycle in 1 to 60 loop
            if reg_w_debug = '1' then
                case writes is
                    when 0 =>
                        assert dr_debug = o"1" and write_data_debug = x"FFFF"
                            report "ADDI should put -1 into R1" severity failure;
                    when 1 =>
                        assert dr_debug = o"2" and write_data_debug = x"003E"
                            report "ANDI should put 62 into R2" severity failure;
                    when 2 =>
                        assert dr_debug = o"3" and write_data_debug = x"0021"
                            report "ORI should put 33 into R3" severity failure;
                    when 3 =>
                        assert dr_debug = o"4" and write_data_debug = x"003E"
                            report "LW should read the stored 62 into R4" severity failure;
                    when 4 =>
                        assert dr_debug = o"5" and write_data_debug = x"001C"
                            report "ADDI should put the JR target into R5" severity failure;
                    when others =>
                        assert false report "Unexpected extra register write"
                            severity failure;
                end case;
                writes := writes + 1;
            end if;

            tick;
            cycles := cycle;
            exit when halted = '1';
        end loop;

        assert halted = '1' and pc_debug = x"20"
            report "CPU should halt at byte address 32" severity failure;
        assert writes = 5
            report "CPU should issue exactly five register writes" severity failure;
        assert cycles = 41
            report "The 13 instructions should take 41 cycles"
            severity failure;

        tick;
        assert halted = '1' and pc_debug = x"20" and reg_w_debug = '0'
            report "CPU should hold the PC and disable register writes after HALT"
            severity failure;
        report "Clock cycles: " & integer'image(cycles) severity note;
        report "Pass: four-stage CPU instruction set" severity note;
        wait;
    end process;
end sim;