library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_board_wrapper is
end tb_board_wrapper;

architecture sim of tb_board_wrapper is

    signal clk: std_logic := '0';

    signal btn: std_logic_vector(3 downto 0) :=
        (others => '0');

    signal sw: std_logic_vector(3 downto 0) :=
        (others => '0');

    signal b: std_logic_vector(3 downto 0) :=
        (others => '0');

    signal led: std_logic_vector(3 downto 0);
    signal seg_out: std_logic_vector(6 downto 0);
    signal cathode: std_logic;

begin

    board_test: entity work.board_wrapper
        generic map(
            run_period_cycles => 4,
            debounce_cycles => 3,
            display_digit_cycles => 2
        )
        port map(
            CLK => clk,
            BTN => btn,
            SW => sw,
            B => b,
            LED => led,
            SEG_OUT => seg_out,
            CATHODE => cathode
        );

    process

        procedure tick(number_of_cycles: positive := 1) is
        begin
            for i in 1 to number_of_cycles loop
                wait for 5 ns;
                clk <= not clk;
                wait for 5 ns;
                clk <= not clk;
            end loop;
        end procedure;

        procedure press_button(button_number: natural) is
        begin
            btn(button_number) <= '1';
            tick(12);

            btn(button_number) <= '0';
            tick(12);
        end procedure;

        procedure check_display(
            low_digit: std_logic_vector(6 downto 0);
            high_digit: std_logic_vector(6 downto 0)
        ) is
            variable seen_low: boolean := false;
            variable seen_high: boolean := false;
        begin
            for i in 1 to 6 loop
                tick;

                if cathode = '0' then
                    assert seg_out = low_digit
                        report "Wrong lower display digit"
                        severity failure;

                    seen_low := true;

                elsif cathode = '1' then
                    assert seg_out = high_digit
                        report "Wrong upper display digit"
                        severity failure;

                    seen_high := true;
                end if;
            end loop;

            assert seen_low and seen_high
                report "Display should alternate both digits"
                severity failure;
        end procedure;

        procedure wait_until_halted is
        begin
            for i in 1 to 2500 loop
                tick;
                exit when led(0) = '1';
            end loop;

            assert led(0) = '1'
                report "Program did not halt"
                severity failure;
        end procedure;

    begin

        -- Select Program 1 in single-step mode
        b <= "0001";
        sw <= "0111";
        tick(5);

        press_button(3);

        assert led(3 downto 2) = "01"
            and led(0) = '0'
            report "Program 1 should be selected and running"
            severity failure;

        -- First seven cycles:
        -- ADDI completes, then SW reaches S3
        for i in 1 to 7 loop
            press_button(1);
        end loop;

        -- No memory write yet: display 00
        check_display("0111111", "0111111");

        -- Eighth cycle commits SW
        press_button(1);

        -- Latest memory write should display 05
        check_display("1101101", "0111111");

        -- Switch to continuous run
        b(2) <= '1';
        tick(5);

        wait_until_halted;

        -- SW = 7 selects byte address 14, containing 7
        -- Display 07
        check_display("0000111", "0111111");

        -- BTN0 displays selected byte address: 0E
        btn(0) <= '1';
        tick(12);

        check_display("1111001", "0111111");

        btn(0) <= '0';
        tick(12);

        -- Select and start Program 2
        b <= "0110";
        sw <= "1001";
        tick(5);

        press_button(3);
        wait_until_halted;

        assert led(3 downto 2) = "10"
            report "Program 2 should be selected"
            severity failure;

        -- SW = 9 selects byte address 18
        -- Final result 143 = 8F
        check_display("1110001", "1111111");

        -- Select and start Program 3
        b <= "0111";
        sw <= "0101";
        tick(5);

        press_button(3);
        wait_until_halted;

        assert led(3 downto 2) = "11"
            report "Program 3 should be selected"
            severity failure;

        -- SW = 5 selects byte address 10
        -- Last sorted value is 14 = 0E
        check_display("1111001", "0111111");

        -- Reset should stop execution and clear display
        press_button(2);

        assert led(0) = '0'
            report "Reset should clear HALT"
            severity failure;

        check_display("0111111", "0111111");

        report "PASS: board wrapper" severity note;
        wait;

    end process;

end sim;