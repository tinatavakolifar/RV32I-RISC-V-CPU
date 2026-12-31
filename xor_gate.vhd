library IEEE;

entity xor_gate is port (
    x, y:   in  bit;
    f:      out bit
);
end entity xor_gate;

architecture xor_gate_arch of xor_gate is

component not_gate is port(
    x: in    bit;
    f: out   bit
);
end component not_gate;
component and_gate is port (
    x, y: in  bit;
    f   : out bit
);
end component;
component or_gate is port (
    x, y:   in  bit;
    f:      out bit
);
end component or_gate;

type input2array is array (0 to 1) of bit;
signal x_not, y_not, p_1, p_2: bit;

begin
    xNot:   not_gate port map (
        x => x,
        f => x_not
    );
    yNot:   not_gate port map (
        x => y,
        f => y_not
    );
    p1:     and_gate port map (
        x => x_not,
        y => y,
        f => p_1
    );
    p2:     and_gate port map (
        x => x,
        y => y_not,
        f => p_2
    );
    xor_label: or_gate port map (
        x => p_1,
        y => p_2,
        f => f
    );
end architecture xor_gate_arch;