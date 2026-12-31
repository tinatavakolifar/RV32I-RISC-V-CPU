library IEEE;
use IEEE.std_logic_1164.all;

entity xnor_gate is port (
    x, y: in  std_logic;
    f   : out std_logic
);
end entity xnor_gate;

architecture xnor_gate_arch of xnor_gate is
component not_gate is port(
    x: in    std_logic;
    f: out   std_logic
);
end component not_gate;
component xor_gate is port (
    x, y:   in  std_logic;
    f:      out std_logic
);
end component xor_gate;

signal f_not : std_logic;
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
