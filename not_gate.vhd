library IEEE;
use IEEE.std_logic_1164.all;

entity not_gate is port(
    x: in    std_logic;
    f: out   std_logic
);
end entity not_gate;

architecture not_gate_arch of not_gate is
component nand_gate is port (
    x, y:   in  std_logic;
    f:      out std_logic
);
end component nand_gate;
begin
    not_label: nand_gate port map(
        x => x,
        y => x, 
        f => f);
end architecture not_gate_arch;
