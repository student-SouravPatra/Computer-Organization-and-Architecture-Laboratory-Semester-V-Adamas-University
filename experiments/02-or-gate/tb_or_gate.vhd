library ieee;
use ieee.std_logic_1164.all;

entity tb_or_gate is
end entity tb_or_gate;

architecture testbench of tb_or_gate is
    signal A : std_logic := '0';
    signal B : std_logic := '0';
    signal Y : std_logic;
begin
    dut : entity work.or_gate
        port map (A => A, B => B, Y => Y);

    stimulus : process
    begin
        A <= '0'; B <= '0'; wait for 10 ns;
        assert (Y = '0') report "FAIL: 00 OR" severity error;
        A <= '0'; B <= '1'; wait for 10 ns;
        assert (Y = '1') report "FAIL: 01 OR" severity error;
        A <= '1'; B <= '0'; wait for 10 ns;
        assert (Y = '1') report "FAIL: 10 OR" severity error;
        A <= '1'; B <= '1'; wait for 10 ns;
        assert (Y = '1') report "FAIL: 11 OR" severity error;
        report "PASS: OR gate test completed";
        wait;
    end process stimulus;
end architecture testbench;

