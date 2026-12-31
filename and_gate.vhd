library IEEE;

entity and_gate is port (
    x, y: in  bit;
    f   : out bit
);
end and_gate;

architecture and_gate_arch of and_gate is
component nand_gate is port (
    x, y:   in  bit;
    f:      out bit
);
end component nand_gate;

component not_gate is port(
    x: in    bit;
    f: out   bit
);
end component not_gate;

signal f_not : bit;
begin
    and_label_part1: nand_gate port map (
        x => x,
        y => y,
        f => f_not
    );
    fNot: not_gate port map (
        x => f_not,
        f => f
    );
end architecture and_gate_arch;