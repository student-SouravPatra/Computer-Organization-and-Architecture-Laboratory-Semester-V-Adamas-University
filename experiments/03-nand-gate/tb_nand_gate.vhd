library ieee;
use ieee.std_logic_1164.all;

entity tb_nand_gate is
end entity tb_nand_gate;

architecture testbench of tb_nand_gate is
    signal A : std_logic := '0';
    signal B : std_logic := '0';
    signal Y : std_logic;
begin
    dut : entity work.nand_gate port map (A => A, B => B, Y => Y);
    stimulus : process
    begin
        A <= '0'; B <= '0'; wait for 10 ns;
        assert Y = '1' report "FAIL: 00 NAND" severity error;
        A <= '0'; B <= '1'; wait for 10 ns;
        assert Y = '1' report "FAIL: 01 NAND" severity error;
        A <= '1'; B <= '0'; wait for 10 ns;
        assert Y = '1' report "FAIL: 10 NAND" severity error;
        A <= '1'; B <= '1'; wait for 10 ns;
        assert Y = '0' report "FAIL: 11 NAND" severity error;
        report "PASS: NAND gate test completed";
        wait;
    end process stimulus;
end architecture testbench;

