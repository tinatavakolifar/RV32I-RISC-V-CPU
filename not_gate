library IEEE;

entity not_gate is port(
    x: in    bit;
    f: out   bit
);
end entity not_gate;

architecture not_gate_arch of not_gate is
component nand_gate is port (
    x, y:   in  bit;
    f:      out bit
);
end component nand_gate;
begin
    not_label: nand_gate port map(
        x => x,
        y => x, 
        f => f);
end architecture not_gate_arch;
