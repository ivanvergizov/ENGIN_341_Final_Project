library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_instruction_decoder is

end tb_instruction_decoder;

architecture sim of tb_instruction_decoder is

signal ir: std_logic_vector(15 downto 0) := "0000" & o"1" & o"2" & o"3" & o"1"; 
-- SUB R3, R1, R2
signal sr1, sr2, dr: std_logic_vector(2 downto 0);
signal imm6: std_logic_vector(5 downto 0);
signal off8: std_logic_vector(7 downto 0);
signal opcode: std_logic_vector(3 downto 0);
signal imm16: std_logic_vector(15 downto 0);
signal dr_select: std_logic := '1';
signal ext_select: std_logic := '0';

begin
instruction_decoder_test: entity work.instruction_decoder
        port map(
            ir => ir,
            sr1 => sr1,
            sr2 => sr2,
            dr => dr,
            imm6 => imm6,
            off8 => off8,
            opcode => opcode,
            imm16 => imm16,
            dr_select => dr_select,
            ext_select => ext_select
        );

    process
    begin
        wait for 1 ns;
        assert opcode = "0000" and sr1 = o"1" and sr2 = o"2" and dr = o"3"
            report "sub should decode to R3, R1, R2" severity failure;

        ir <= "0100" & o"1" & o"4" & "111110"; -- ADDI R4, R1, -2
        dr_select <= '0';
        ext_select <= '1';
        wait for 1 ns;
        assert opcode = "0100" and sr1 = o"1" and dr = o"4"
            and imm6 = "111110" and imm16 = x"FFFE"
            report "ADDI should select R4 and sign-extend the immediate" severity failure;

        ir <= "0101" & o"1" & o"4" & "111110"; -- ANDI R4, R1, 62
        ext_select <= '0';
        wait for 1 ns;
        assert opcode = x"5" and dr = o"4" and imm16 = x"003E"
            report "ANDI should zero-extend the immediate to 62" severity failure;

        ir <= "1001" & "11111110" & "0000"; -- J with offset -2
        wait for 1 ns;
        assert opcode = x"9" and off8 = "11111110"
            report "J should take off8 from ir(11 downto 4)" severity failure;

        report "Pass: instruction decoder" severity note;
        wait;
    end process;

end sim;
