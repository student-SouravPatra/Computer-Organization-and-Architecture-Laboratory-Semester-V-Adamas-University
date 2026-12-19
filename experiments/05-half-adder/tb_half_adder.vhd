library ieee;
use ieee.std_logic_1164.all;

entity tb_half_adder is
end entity tb_half_adder;

architecture testbench of tb_half_adder is
    signal A, B, Sum, Carry : std_logic := '0';
begin
    dut : entity work.half_adder
        port map (A => A, B => B, Sum => Sum, Carry => Carry);

    stimulus : process
        procedure check_case (
            constant a_in : in std_logic;
            constant b_in : in std_logic;
            constant s_in : in std_logic;
            constant c_in : in std_logic
        ) is
        begin
            A <= a_in; B <= b_in; wait for 10 ns;
            assert (Sum = s_in and Carry = c_in)
                report "FAIL: half-adder input " & std_logic'image(a_in) & std_logic'image(b_in)
                severity error;
        end procedure check_case;
    begin
        check_case('0','0','0','0');
        check_case('0','1','1','0');
        check_case('1','0','1','0');
        check_case('1','1','0','1');
        report "PASS: half-adder test completed";
        wait;
    end process stimulus;
end architecture testbench;

