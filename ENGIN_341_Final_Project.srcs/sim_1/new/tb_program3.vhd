entity tb_program3 is
end tb_program3;

architecture sim of tb_program3 is
begin
    test: entity work.tb_programs
        generic map(program_select => 3);
end sim;