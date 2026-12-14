library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity board_wrapper is
    generic(
        run_period_cycles: positive := 12500000;
        debounce_cycles: positive := 1250000;
        display_digit_cycles: positive := 125000
    );
    port(
        CLK: in std_logic;
        BTN: in std_logic_vector(3 downto 0);
        SW: in std_logic_vector(3 downto 0);
        B: in std_logic_vector(3 downto 0);

        LED: out std_logic_vector(3 downto 0);
        SEG_OUT: out std_logic_vector(6 downto 0);
        CATHODE: out std_logic
    );
end board_wrapper;

architecture rtl of board_wrapper is

    signal address_button, step_pulse: std_logic;
    signal reset_pulse, start_pulse: std_logic;

    signal sw_meta, sw_sync: std_logic_vector(3 downto 0)
        := (others => '0');

    signal b_meta, b_sync: std_logic_vector(3 downto 0)
        := (others => '0');

    attribute ASYNC_REG: string;
    attribute ASYNC_REG of sw_meta, sw_sync: signal is "TRUE";
    attribute ASYNC_REG of b_meta, b_sync: signal is "TRUE";

    signal started: std_logic := '0';

    signal selected_program: natural range 0 to 3 := 0;

    signal cpu_reset, cpu_enable: std_logic;
    signal halted, run_tick: std_logic;

    signal run_count: natural range 0 to run_period_cycles - 1 := 0;

    signal view_address, last_write_address:
        std_logic_vector(7 downto 0);

    signal view_data, last_write_data:
        std_logic_vector(15 downto 0);

    signal display_value: std_logic_vector(7 downto 0);

begin

    -- Synchronize the switches
    process(CLK)
    begin
        if rising_edge(CLK) then
            sw_meta <= SW;
            sw_sync <= sw_meta;

            b_meta <= B;
            b_sync <= b_meta;
        end if;
    end process;

    -- BTN0: display address while held
    address_btn: entity work.button_debounce
        generic map(debounce_cycles => debounce_cycles)
        port map(
            clk => CLK,
            button_in => BTN(0),
            button_level => address_button,
            pressed => open
        );

    -- BTN1: single-step
    step_btn: entity work.button_debounce
        generic map(debounce_cycles => debounce_cycles)
        port map(
            clk => CLK,
            button_in => BTN(1),
            button_level => open,
            pressed => step_pulse
        );

    -- BTN2: reset
    reset_btn: entity work.button_debounce
        generic map(debounce_cycles => debounce_cycles)
        port map(
            clk => CLK,
            button_in => BTN(2),
            button_level => open,
            pressed => reset_pulse
        );

    -- BTN3: start selected program
    start_btn: entity work.button_debounce
        generic map(debounce_cycles => debounce_cycles)
        port map(
            clk => CLK,
            button_in => BTN(3),
            button_level => open,
            pressed => start_pulse
        );

    -- Capture program selection and control startup
    process(CLK)
    begin
        if rising_edge(CLK) then
            if reset_pulse = '1' then
                started <= '0';

            elsif start_pulse = '1' then
                selected_program <=
                    to_integer(unsigned(b_sync(1 downto 0)));

                started <= '1';
            end if;
        end if;
    end process;

    -- Reset CPU before execution begins
    cpu_reset <= '1' when started = '0'
        or reset_pulse = '1'
        or start_pulse = '1'
        else '0';

    -- Slow continuous-run timing
    process(CLK)
    begin
        if rising_edge(CLK) then
            if cpu_reset = '1'
                or halted = '1'
                or b_sync(2) = '0' then

                run_count <= 0;

            elsif run_count = run_period_cycles - 1 then
                run_count <= 0;

            else
                run_count <= run_count + 1;
            end if;
        end if;
    end process;

    run_tick <= '1' when run_count = run_period_cycles - 1
        else '0';

    -- Choose continuous run or single-step
    cpu_enable <= '1' when started = '1'
        and cpu_reset = '0'
        and halted = '0'
        and (
            (b_sync(2) = '1' and (b_sync(3) = '1' or run_tick = '1'))
            or
            (b_sync(2) = '0' and step_pulse = '1')
        )
        else '0';

    -- Convert a word index into an even byte address
    view_address <= "000" & sw_sync & '0';

    -- Display latest memory write while running.
    -- Display selected memory once halted.
    display_value <= x"00" when started = '0' else

        view_address when halted = '1'
            and address_button = '1' else

        last_write_address when halted = '0'
            and address_button = '1' else

        view_data(7 downto 0) when halted = '1' else

        last_write_data(7 downto 0);

    -- Status LEDs
    LED(0) <= halted;
    LED(1) <= b_sync(2);
    LED(3 downto 2) <=
        std_logic_vector(to_unsigned(selected_program, 2));

    -- Processor
    processor: entity work.cpu
        port map(
            clk => CLK,
            reset => cpu_reset,
            cpu_enable => cpu_enable,
            program_number => selected_program,
            halted => halted,

            pc_debug => open,
            reg_w_debug => open,
            dr_debug => open,
            write_data_debug => open,

            view_address => view_address,
            view_data => view_data,

            last_write_address => last_write_address,
            last_write_data => last_write_data
        );

    -- Two-digit hexadecimal display
    display: entity work.hex_display
        generic map(
            display_digit_cycles => display_digit_cycles
        )
        port map(
            clk => CLK,
            value => display_value,
            seg_out => SEG_OUT,
            cathode => CATHODE
        );

end rtl;