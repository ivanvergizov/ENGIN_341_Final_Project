library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_programs is
    generic(
        program_select: natural range 1 to 3 := 1
    );
end tb_programs;

architecture sim of tb_programs is

    signal clk: std_logic := '0';
    signal reset: std_logic := '1';
    signal halted: std_logic;

    signal view_address: std_logic_vector(7 downto 0) :=
        (others => '0');

    signal view_data: std_logic_vector(15 downto 0);

    type expected_array is array(natural range <>) of natural;

    constant expected1: expected_array(0 to 7) :=
        (5, 12, 17, 13, 4, 9, 16, 7);

    constant expected2: expected_array(0 to 9) :=
        (8, 0, 1, 1, 2, 3, 5, 8, 13, 143);

    constant expected3: expected_array(0 to 5) :=
        (1, 3, 5, 7, 9, 14);

    constant expected_cycles: expected_array(1 to 3) :=
        (85, 341, 543);

begin

    cpu_test: entity work.cpu
        generic map(
            program_select => program_select
        )
        port map(
            clk => clk,
            reset => reset,
            halted => halted,
            pc_debug => open,
            reg_w_debug => open,
            dr_debug => open,
            write_data_debug => open,
            view_address => view_address,
            view_data => view_data,
            last_write_address => open,
            last_write_data => open
        );

    process

        variable cycles: natural := 0;

        procedure tick is
        begin
            wait for 5 ns;
            clk <= not clk;
            wait for 5 ns;
            clk <= not clk;
        end procedure;

        function to_word(value: natural)
            return std_logic_vector is
        begin
            return std_logic_vector(to_unsigned(value, 16));
        end function;

        procedure check_mem(
            word_index: in natural;
            expected: in natural
        ) is
        begin
            view_address <=
                std_logic_vector(to_unsigned(word_index * 2, 8));

            wait for 1 ns;

            assert view_data = to_word(expected)
                report "Wrong memory value at byte address "
                    & integer'image(word_index * 2)
                    & ". Expected "
                    & integer'image(expected)
                severity failure;
        end procedure;

    begin

        tick;
        reset <= '0';
        wait for 1 ns;

        -- Run processor until HALT
        for cycle in 1 to 1000 loop
            tick;
            cycles := cycle;
            exit when halted = '1';
        end loop;

        assert halted = '1'
            report "Program did not halt"
            severity failure;

        -- Check the selected program's final memory
        case program_select is
            when 1 =>
                for i in expected1'range loop
                    check_mem(i, expected1(i));
                end loop;

            when 2 =>
                for i in expected2'range loop
                    check_mem(i, expected2(i));
                end loop;

            when 3 =>
                for i in expected3'range loop
                    check_mem(i, expected3(i));
                end loop;

        end case;

        assert cycles = expected_cycles(program_select)
            report "Unexpected cycle count"
            severity failure;

        report "PASS: Program "
            & integer'image(program_select)
            severity note;

        report "Clock cycles: "
            & integer'image(cycles)
            severity note;

        wait;

    end process;

end sim;