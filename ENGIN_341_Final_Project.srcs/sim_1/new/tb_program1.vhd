entity tb_program1 is
end tb_program1;

architecture sim of tb_program1 is
begin
    test: entity work.tb_programs
        generic map(program_select => 1);
end sim;