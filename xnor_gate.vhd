library IEEE;

entity xnor_gate is port (
    x, y: in  bit;
    f   : out bit
);
end entity xnor_gate;

architecture xnor_gate_arch of xnor_gate is
component not_gate is port(
    x: in    bit;
    f: out   bit
);
end component not_gate;
component xor_gate is port (
    x, y:   in  bit;
    f:      out bit
);
end component xor_gate;

signal f_not : bit;
begin
    fNot:       xor_gate port map (
        x => x,
        y => y,
        f => f_not
    );
    xnor_label: not_gate port map (
        x => f_not,
        f => f
    );
end architecture xnor_gate_arch;