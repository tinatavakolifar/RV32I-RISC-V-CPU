library IEEE;
use IEEE.std_logic_1164.all;

entity nand_gate is port (
    x, y:   in  std_logic;
    f:      out std_logic
);
end entity nand_gate;

architecture nand_gate_arch of nand_gate is
begin
    f <= x nand y;
end architecture nand_gate_arch;
