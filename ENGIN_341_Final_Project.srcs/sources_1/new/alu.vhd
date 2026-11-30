library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    port(
        a: in std_logic_vector(15 downto 0);
        b: in std_logic_vector(15 downto 0);
        alu_op: in std_logic_vector(2 downto 0);
        alu_out: out std_logic_vector(15 downto 0);
        zero: out std_logic
    );
end alu;

architecture rtl of alu is
    signal result: std_logic_vector(15 downto 0);
begin
    process(a, b, alu_op)
    begin
        case alu_op is
            when "000" => -- Add
                result <= std_logic_vector(unsigned(a) + unsigned(b));
            when "001" => -- Sub
                result <= std_logic_vector(unsigned(a) - unsigned(b));
            when "010" => -- AND
                result <= a and b;
            when "011" => -- OR
                result <= a or b;
            when "100" => -- XOR
                result <= a xor b;
            when "101" => -- SLT
                if signed(a) < signed(b) then
                    result <= (0 => '1', others => '0');
                else
                    result <= (others => '0');
                end if;
            when "110" => -- SLL
                result <= a(14 downto 0) & '0';
            when "111" => -- SRL
                result <= '0' & a(15 downto 1);
            when others =>
                result <= (others => '0');
        end case;
    end process;
    alu_out <= result;
    zero <= '1' when result = (15 downto 0 => '0') else '0';
end rtl;
