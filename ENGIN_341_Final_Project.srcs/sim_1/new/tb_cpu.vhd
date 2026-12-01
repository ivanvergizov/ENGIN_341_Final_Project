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
            write_data_debug => write_data_debug
        );

    process
        variable writes: natural := 0;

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

        for cycle in 1 to 20 loop
            if reg_w_debug = '1' then
                case writes is
                    when 0 =>
                        assert dr_debug = o"1" and write_data_debug = x"0005"
                            report "First write should write 5 into R1"
                            severity failure;
                    when 1 =>
                        assert dr_debug = o"2" and write_data_debug = x"000C"
                            report "Second write should put 12 into R2"
                            severity failure;
                    when others =>
                        assert false report "Unexpected extra register write"
                            severity failure;
                end case;
                writes := writes + 1;
            end if;

            tick;
            exit when halted = '1';
        end loop;

        assert halted = '1'
            report "CPU should halt within 20 cycles" severity failure;
        assert writes = 2
            report "CPU should issue exactly two register writes" severity failure;
        assert pc_debug = x"04"
            report "CPU should halt at byte address 4" severity failure;

        tick;
        assert halted = '1' and pc_debug = x"04" and reg_w_debug = '0'
            report "CPU should hold the PC and disable writes after HALT"
            severity failure;

        report "Pass: CPU arithmetic integration" severity note;
        wait;
    end process;
end sim;