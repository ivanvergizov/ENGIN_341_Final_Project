library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity instruction_decoder is
    port(
    ir: in std_logic_vector(15 downto 0);
    sr1: out std_logic_vector(2 downto 0);
    sr2: out std_logic_vector(2 downto 0);
    dr: out std_logic_vector(2 downto 0);
    imm6: out std_logic_vector(5 downto 0);
    off8: out std_logic_vector(7 downto 0);
    opcode: out std_logic_vector(3 downto 0);
    imm16: out std_logic_vector(15 downto 0);
    dr_select: in std_logic;
    ext_select: in std_logic
    );
end instruction_decoder;

architecture rtl of instruction_decoder is

begin
sr1 <= ir(11 downto 9);
sr2 <= ir(8 downto 6);
dr <= ir(5 downto 3) when dr_select = '1'
    else ir(8 downto 6);
imm6 <= ir(5 downto 0);
off8 <= ir(11 downto 4);
opcode <= ir(15 downto 12);
imm16 <= std_logic_vector(resize(signed(ir(5 downto 0)),16)) when ext_select = '1'
    else std_logic_vector(resize(unsigned(ir(5 downto 0)),16));
end rtl;
