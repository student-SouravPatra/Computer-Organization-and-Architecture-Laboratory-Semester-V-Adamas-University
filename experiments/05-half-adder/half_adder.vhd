library ieee;
use ieee.std_logic_1164.all;

entity half_adder is
    port (
        A     : in  std_logic;
        B     : in  std_logic;
        Sum   : out std_logic;
        Carry : out std_logic
    );
end entity half_adder;

architecture rtl of half_adder is
begin
    Sum   <= A xor B;
    Carry <= A and B;
end architecture rtl;

