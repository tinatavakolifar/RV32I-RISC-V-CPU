library IEEE;
use IEEE.std_logic_1164.all;

entity or_gate is port (
    x, y:   in  std_logic;
    f:      out std_logic
);
end entity or_gate;

architecture or_gate_arch of or_gate is
component nand_gate is port (
    x, y:   in  std_logic;
    f:      out std_logic
);
end component nand_gate;

component not_gate is port(
    x: in    std_logic;
    f: out   std_logic
);
end component not_gate;

signal x_not, y_not : std_logic;
begin
    xNot : not_gate port map (
        x => x,
        f => x_not
    );
    yNot : not_gate port map (
        x => y,
        f => y_not
    );
    or_label: nand_gate port map (
        x => x_not,
        y => y_not,
        f => f
    );
end architecture or_gate_arch;
