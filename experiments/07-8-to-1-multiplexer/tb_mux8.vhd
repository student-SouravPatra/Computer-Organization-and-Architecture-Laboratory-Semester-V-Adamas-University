library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_mux8 is
end entity tb_mux8;

architecture testbench of tb_mux8 is
    signal D : std_logic_vector(7 downto 0) := "10110100";
    signal S : std_logic_vector(2 downto 0) := "000";
    signal Y : std_logic;
begin
    dut : entity work.mux8
        port map (D => D, S => S, Y => Y);

    stimulus : process
    begin
        for i in 0 to 7 loop
            S <= std_logic_vector(to_unsigned(i, 3));
            wait for 10 ns;
            assert (Y = D(i))
                report "FAIL: mux select " & integer'image(i)
                severity error;
        end loop;

        D <= "00000000";
        S <= "111"; wait for 10 ns;
        assert Y = '0' report "FAIL: mux alternate data pattern" severity error;

        D <= "11111111";
        S <= "000"; wait for 10 ns;
        assert Y = '1' report "FAIL: mux alternate data pattern" severity error;

        report "PASS: 8-to-1 multiplexer test completed";
        wait;
    end process stimulus;
end architecture testbench;
