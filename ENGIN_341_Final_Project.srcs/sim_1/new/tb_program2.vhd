entity tb_program2 is
end tb_program2;

architecture sim of tb_program2 is
begin
    test: entity work.tb_programs
        generic map(program_select => 2);
end sim;